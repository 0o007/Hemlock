"""
OCaml rules for the Hemlock bootstrap.

These rules replace the project's former dune build, and reproduce the parts of dune's behavior that
the bootstrap relies on:

- Libraries are wrapped: module `M` of library `Lib` is compiled as `Lib__M` and is reachable as
  `Lib.M` through a generated alias module, so that libraries can have modules with the same name
  (e.g. `Hmc.Scan` and `Mlc.Scan`). `private_modules` are hidden from dependent targets.
- Executables are wrapped the same way, so that their modules cannot collide with library modules
  (e.g. `bin/hmc/hmc.ml` opens library `Hmc`).
- C stubs are compiled with OCaml's headers on the include path, and linked into executables.
- Tests run in a scratch directory, and when an expected-output file is given, the test's standard
  output must match it (dune's `<test>.expected` convention).

Buck2's prelude has its own `ocaml_*` rules, but they do not wrap libraries, so the rules here are
deliberately named differently: `ocaml_lib`, `ocaml_exe`, `ocaml_test` (and macro `ocaml_tests`,
like a dune `tests` stanza), and `ocaml_c_stubs`.

Run Buck2 with the OCaml toolchain on `PATH`, e.g. `opam exec -- buck2 build //...`.
"""

load(":ocaml_toolchain.bzl", "OCamlToolsInfo")

OCamlLibInfo = provider(
    doc = "An OCaml library and its transitive OCaml library dependencies.",
    fields = {
        # Transitive libraries in link order (dependencies first), ending with this one.
        "libs": provider_field(list[typing.Any]),
    },
)

OCamlCStubsInfo = provider(
    doc = "C stubs for OCaml code.",
    fields = {
        # Static library containing the compiled stubs.
        "archive": provider_field(Artifact),
    },
)

# Name of the module that wraps the modules of executables.
_EXE_WRAPPER = "Buck__exe"

_TOOLCHAIN_ATTR = attrs.default_only(attrs.toolchain_dep(default = "toolchains//:ocaml", providers = [OCamlToolsInfo]))

def _declare(ctx: AnalysisContext, path: str) -> Artifact:
    # Compilers find `.cmi` and `.cmx` files by searching directories, and find a `.cmxa` file's `.a`
    # file next to it, so these outputs need conventional, rather than content-based, paths.
    return ctx.actions.declare_output(path, has_content_based_path = False)

def _capitalize(s: str) -> str:
    return s[:1].upper() + s[1:]

def _uncapitalize(s: str) -> str:
    return s[:1].lower() + s[1:]

def _merge_libs(deps: list[Dependency]) -> list:
    """Concatenates the transitive library lists of `deps`, keeping the first occurrence of each."""
    libs = []
    seen = {}
    for dep in deps:
        for lib in dep[OCamlLibInfo].libs:
            if lib.label not in seen:
                seen[lib.label] = True
                libs.append(lib)
    return libs

def _group_sources(srcs: list[Artifact]) -> dict[str, dict[str, Artifact]]:
    """Groups `.ml` and `.mli` sources by module name."""
    modules = {}
    for src in srcs:
        ext = src.extension
        if ext != ".ml" and ext != ".mli":
            fail("{}: Expected an `.ml` or `.mli` file".format(src.short_path))
        name = _capitalize(src.basename[:-len(ext)])
        entry = modules.setdefault(name, {})
        if ext in entry:
            fail("Module {} has multiple {} files".format(name, ext))
        entry[ext] = src
    return modules

def _colocate(ctx: AnalysisContext, name: str, ml: [Artifact, None], mli: [Artifact, None]) -> (Artifact | None, Artifact | None):
    """
    Returns `ml` and `mli`, which are module `name`'s sources, as files that are in the same directory.

    `ocamlopt` only checks an implementation against its interface if it finds the `.mli` file next to
    the `.ml` file. Otherwise it infers an interface that exposes everything, and overwrites the
    `.cmi` file that was compiled from the `.mli` file.
    """
    if ml == None or mli == None or (ml.is_source and mli.is_source and ml.short_path + "i" == mli.short_path):
        return ml, mli
    pair = ctx.actions.symlinked_dir("srcs/" + name, {ml.basename: ml, ml.basename + "i": mli})
    return pair.project(ml.basename), pair.project(ml.basename + "i")

def _ocamldep(ctx: AnalysisContext, tc, src: Artifact, kind: str) -> Artifact:
    """Declares an action that writes the names of the modules that `src` references."""
    out = _declare(ctx, "ocamldep/{}.d".format(src.basename))
    ctx.actions.run(
        cmd_args(
            "/bin/sh",
            "-c",
            'out="$1"; shift; exec "$@" > "$out"',
            "sh",
            out.as_output(),
            tc.ocamldep,
            "-modules",
            kind,
            src,
        ),
        category = "ocamldep",
        identifier = src.short_path,
    )
    return out

def _read_deps(artifacts, depfile: [Artifact, None], name: str, modules: dict) -> list[str]:
    """Returns the modules among `modules` (other than `name`) that `depfile` lists."""
    if depfile == None:
        return []
    content = artifacts[depfile].read_string().strip()

    # The format is `<path>: <Module>...`.
    return [m for m in content[content.rfind(":") + 1:].split() if m != name and m in modules]

def _toposort(names: list[str], deps: dict[str, list[str]]) -> list[str]:
    """Orders `names` so that each name follows its `deps`."""
    order = []
    placed = {}

    # Starlark has neither `while` nor recursion. Each pass places at least one name unless there is a
    # cycle, so `len(names)` passes suffice.
    for _ in range(len(names)):
        progressed = False
        for name in names:
            if name in placed:
                continue
            ready = True
            for dep in deps[name]:
                if dep not in placed:
                    ready = False
                    break
            if ready:
                placed[name] = True
                order.append(name)
                progressed = True
        if not progressed:
            break
    if len(order) != len(names):
        fail("Dependency cycle among modules: {}".format(", ".join([n for n in names if n not in placed])))
    return order

def _compile(ctx: AnalysisContext, wrapper: [str, None], libs: list, private_modules: list[str] = [], main: [str, None] = None) -> struct:
    """
    Declares the actions that compile `ctx.attrs.srcs`, and that then either archive them as a
    library (`main == None`) or link them with `libs` as an executable whose entry point is module
    `main`.

    Unless `wrapper` is `None`, module `M` is compiled as `<wrapper>__M`, and an alias module named
    `wrapper` exposes it as `<wrapper>.M`. If a module is itself named `wrapper`, it is the library's
    interface, and the alias module is named `<wrapper>__` instead, as with dune. Executables with a
    single module need no alias module.
    """
    tc = ctx.attrs._ocaml_toolchain[OCamlToolsInfo]
    sources = _group_sources(ctx.attrs.srcs)
    if not sources:
        fail("No sources")
    for name in private_modules:
        if name not in sources:
            fail("Private module {} has no source".format(name))
    if main != None and main not in sources:
        fail("No source for main module {}".format(main))

    alias_unit = None
    if wrapper != None and (main == None or len(sources) > 1):
        alias_unit = wrapper + "__" if wrapper in sources else wrapper

    def unit_name(name):
        return name if wrapper == None or name == wrapper else wrapper + "__" + name

    modules = {}
    for name in sorted(sources.keys()):
        ml, mli = _colocate(ctx, name, sources[name].get(".ml"), sources[name].get(".mli"))
        base = "objs/" + _uncapitalize(unit_name(name))
        modules[name] = struct(
            name = name,
            ml = ml,
            mli = mli,
            cmi = _declare(ctx, base + ".cmi"),
            cmti = _declare(ctx, base + ".cmti") if mli != None else None,
            cmx = _declare(ctx, base + ".cmx") if ml != None else None,
            o = _declare(ctx, base + ".o") if ml != None else None,
            cmt = _declare(ctx, base + ".cmt") if ml != None else None,
            ml_deps = _ocamldep(ctx, tc, ml, "-impl") if ml != None else None,
            mli_deps = _ocamldep(ctx, tc, mli, "-intf") if mli != None else None,
        )

    alias = None
    if alias_unit != None:
        alias = _compile_alias(ctx, tc, wrapper, alias_unit, [unit_name(n) for n in modules.keys() if n != wrapper])

    def compile_cmd(local_inputs):
        """A compilation command that uses `local_inputs`, which are outputs of this target."""
        cmd = cmd_args(tc.ocamlopt, tc.ocaml_flags, tc.ocamlopt_flags, "-bin-annot")
        if tc.opaque:
            cmd.add("-opaque")

        # The target's own compiled modules are all in the same directory.
        anchor = alias.cmi if alias != None else (local_inputs[0] if local_inputs else None)
        if anchor != None:
            cmd.add("-I", cmd_args(anchor, parent = 1))
        for lib in libs:
            cmd.add("-I", lib.cmi_dir)
            if not tc.opaque:
                cmd.add("-I", lib.cmx_dir)
        if alias != None:
            cmd.add("-no-alias-deps", "-open", alias_unit)
        return cmd

    if main == None:
        archive_name = _uncapitalize(wrapper) if wrapper != None else ctx.label.name
        cmxa = _declare(ctx, "objs/{}.cmxa".format(archive_name))
        archive = _declare(ctx, "objs/{}.a".format(archive_name))
        finals = [cmxa, archive]
        exe = None
    else:
        exe = _declare(ctx, ctx.label.name)
        finals = [exe]
        cmxa = None
        archive = None

    module_outputs = []
    for m in modules.values():
        module_outputs.extend([x for x in [m.cmi, m.cmti, m.cmx, m.o, m.cmt] if x != None])
    depfiles = []
    for m in modules.values():
        depfiles.extend([x for x in [m.ml_deps, m.mli_deps] if x != None])

    def build(ctx, artifacts, outputs):
        deps = {}
        intf_deps = {}
        for m in modules.values():
            intf_deps[m.name] = _read_deps(artifacts, m.mli_deps, m.name, modules)
            deps[m.name] = {d: True for d in intf_deps[m.name] + _read_deps(artifacts, m.ml_deps, m.name, modules)}.keys()
        order = _toposort(sorted(modules.keys()), deps)

        # The transitive dependencies of each module.
        closure = {}
        for name in order:
            reachable = {}
            for dep in deps[name]:
                reachable[dep] = True
                reachable.update(closure[dep])
            closure[name] = reachable

        def inputs(names):
            """Compilation inputs for code that references the modules `names`."""
            result = {}
            for name in names:
                for dep in [name] + closure[name].keys():
                    result[modules[dep].cmi] = True
                    if not tc.opaque and modules[dep].cmx != None:
                        result[modules[dep].cmx] = True
            return result.keys()

        for name in order:
            m = modules[name]
            if m.mli != None:
                local_inputs = inputs(intf_deps[name])
                ctx.actions.run(
                    cmd_args(
                        compile_cmd(local_inputs),
                        "-o",
                        outputs[m.cmi].as_output(),
                        "-c",
                        "-intf",
                        m.mli,
                        hidden = [outputs[m.cmti].as_output()] + local_inputs,
                    ),
                    category = "ocaml_compile_intf",
                    identifier = m.mli.short_path,
                )
            if m.ml != None:
                # With an `.mli` next to the `.ml` (see `_colocate`), `ocamlopt` finds the compiled
                # interface through the search path. (OCaml 5's `-cmi-file` is not available in OCaml
                # 4.14.)
                local_inputs = ([m.cmi] if m.mli != None else []) + inputs(deps[name])
                outs = [outputs[x].as_output() for x in [m.o, m.cmt] + ([] if m.mli != None else [m.cmi])]
                cmd = compile_cmd(local_inputs)
                if m.mli != None:
                    cmd.add(cmd_args(hidden = m.mli))
                else:
                    # Ignore any `.mli` that is next to the `.ml`, but not in `srcs`.
                    cmd.add("-intf-suffix", ",nomli,")
                cmd.add("-o", outputs[m.cmx].as_output(), "-c", "-impl", m.ml, cmd_args(hidden = local_inputs + outs))
                ctx.actions.run(cmd, category = "ocaml_compile_impl", identifier = m.ml.short_path)

        units = [alias] if alias != None else []
        if main == None:
            units.extend([modules[n] for n in order if modules[n].cmx != None])
            ctx.actions.run(
                cmd_args(
                    tc.ocamlopt,
                    tc.ocaml_flags,
                    tc.ocamlopt_flags,
                    "-a",
                    "-o",
                    outputs[cmxa].as_output(),
                    [u.cmx for u in units],
                    hidden = [outputs[archive].as_output()] + [u.o for u in units],
                ),
                category = "ocaml_archive",
            )
        else:
            linked = {main: True}
            linked.update(closure[main])
            units.extend([modules[n] for n in order if n in linked and modules[n].cmx != None])
            ctx.actions.run(
                cmd_args(
                    tc.ocamlopt,
                    tc.ocaml_flags,
                    tc.ocamlopt_flags,
                    "-o",
                    outputs[exe].as_output(),
                    [lib.cmxa for lib in libs],
                    [u.cmx for u in units],
                    [stub for lib in libs for stub in lib.stubs],
                    hidden = [lib.archive for lib in libs] + [u.o for u in units],
                ),
                category = "ocaml_link",
            )

    ctx.actions.dynamic_output(
        dynamic = depfiles,
        inputs = [],
        outputs = [o.as_output() for o in module_outputs + finals],
        f = build,
    )

    # Views of the compiled modules for dependent targets: interfaces of the non-private modules, and
    # the cross-module optimization information of every module.
    cmi_view = {}
    cmx_view = {}
    if alias != None:
        cmi_view[alias.cmi.basename] = alias.cmi
        cmx_view[alias.cmx.basename] = alias.cmx
    for m in modules.values():
        if m.name not in private_modules:
            cmi_view[m.cmi.basename] = m.cmi
        if m.cmx != None:
            cmx_view[m.cmx.basename] = m.cmx

    return struct(
        archive = archive,
        cmi_dir = ctx.actions.symlinked_dir("public_cmi", cmi_view),
        cmx_dir = ctx.actions.symlinked_dir("public_cmx", cmx_view),
        cmxa = cmxa,
        exe = exe,
        module_outputs = module_outputs,
    )

def _compile_alias(ctx: AnalysisContext, tc, wrapper: str, alias_unit: str, units: list[str]) -> struct:
    """Declares the actions that generate and compile the alias module of a wrapped target."""
    lines = ["(* Generated by //build_defs:ocaml.bzl. *)"]
    for unit in units:
        name = unit[len(wrapper) + 2:]
        lines.extend(["", "(** @canonical {}.{} *)".format(wrapper, name), "module {} = {}".format(name, unit)])
    base = _uncapitalize(alias_unit)
    src = ctx.actions.write("gen/{}.ml-gen".format(base), lines)
    cmi = _declare(ctx, "objs/{}.cmi".format(base))
    cmx = _declare(ctx, "objs/{}.cmx".format(base))
    o = _declare(ctx, "objs/{}.o".format(base))
    ctx.actions.run(
        cmd_args(
            tc.ocamlopt,
            tc.ocaml_flags,
            tc.ocamlopt_flags,
            ["-opaque"] if tc.opaque else [],
            "-w",
            "-49-53",
            "-nopervasives",
            "-nostdlib",
            "-no-alias-deps",
            "-o",
            cmx.as_output(),
            "-c",
            "-impl",
            src,
            hidden = [cmi.as_output(), o.as_output()],
        ),
        category = "ocaml_compile_alias",
    )
    return struct(cmi = cmi, cmx = cmx, o = o)

def _ocaml_lib_impl(ctx: AnalysisContext) -> list[Provider]:
    wrapper = (ctx.attrs.module_name or _capitalize(ctx.label.name)) if ctx.attrs.wrapped else None
    deps = _merge_libs(ctx.attrs.deps)
    built = _compile(ctx, wrapper, deps, private_modules = [_capitalize(m) for m in ctx.attrs.private_modules])
    lib = struct(
        archive = built.archive,
        cmi_dir = built.cmi_dir,
        cmx_dir = built.cmx_dir,
        cmxa = built.cmxa,
        label = str(ctx.label.raw_target()),
        stubs = [s[OCamlCStubsInfo].archive for s in ctx.attrs.stubs],
    )
    return [
        DefaultInfo(default_outputs = [built.cmxa, built.archive], other_outputs = built.module_outputs + lib.stubs),
        OCamlLibInfo(libs = deps + [lib]),
    ]

def _exe(ctx: AnalysisContext):
    main = ctx.attrs.main or _capitalize(ctx.label.name)
    built = _compile(ctx, _EXE_WRAPPER, _merge_libs(ctx.attrs.deps), main = main)
    return built.exe, built.module_outputs

def _ocaml_exe_impl(ctx: AnalysisContext) -> list[Provider]:
    exe, module_outputs = _exe(ctx)
    return [
        DefaultInfo(default_output = exe, other_outputs = module_outputs),
        RunInfo(args = cmd_args(exe)),
    ]

def _ocaml_test_impl(ctx: AnalysisContext) -> list[Provider]:
    exe, module_outputs = _exe(ctx)
    command = [
        cmd_args("/bin/sh", ctx.attrs._run_test),
        ctx.attrs.expected if ctx.attrs.expected != None else "-",
        exe,
    ] + ctx.attrs.args
    return [
        DefaultInfo(default_output = exe, other_outputs = module_outputs),
        RunInfo(args = cmd_args(exe, ctx.attrs.args)),
        ExternalRunnerTestInfo(
            type = "custom",
            command = command,
            env = ctx.attrs.env,
            labels = ctx.attrs.labels,
            run_from_project_root = True,
            use_project_relative_paths = True,
        ),
    ]

def _ocaml_c_stubs_impl(ctx: AnalysisContext) -> list[Provider]:
    tc = ctx.attrs._ocaml_toolchain[OCamlToolsInfo]
    flags = []
    for flag in ctx.attrs.flags:
        if flag == ":standard":
            flags.extend(tc.c_flags)
        else:
            flags.append(flag)
    objs = []
    for src in ctx.attrs.srcs:
        obj = _declare(ctx, "objs/{}.o".format(src.basename[:-len(src.extension)]))
        ctx.actions.run(
            cmd_args(
                "/bin/sh",
                ctx.attrs._cc,
                tc.ocamlc,
                tc.cc,
                flags,
                # dune adds `-g` regardless of the configured flags.
                "-g",
                "-o",
                obj.as_output(),
                "-c",
                src,
                hidden = ctx.attrs.headers,
            ),
            category = "cc",
            identifier = src.short_path,
        )
        objs.append(obj)
    archive = _declare(ctx, "lib{}.a".format(ctx.label.name))
    ctx.actions.run(cmd_args(tc.ar, "rcs", archive.as_output(), objs), category = "ar")
    return [DefaultInfo(default_output = archive), OCamlCStubsInfo(archive = archive)]

_SRCS_DOC = "`.ml` and `.mli` files. Each module's name is its capitalized file name."

_DEPS_ATTR = attrs.list(attrs.dep(providers = [OCamlLibInfo]), default = [], doc = "`ocaml_lib` targets.")

ocaml_lib = rule(
    impl = _ocaml_lib_impl,
    doc = "A wrapped OCaml library, like a dune `library`.",
    attrs = {
        "deps": _DEPS_ATTR,
        "module_name": attrs.option(attrs.string(), default = None, doc = "Library (wrapper module) name. Defaults to the capitalized target name."),
        "private_modules": attrs.list(attrs.string(), default = [], doc = "Modules that dependent targets cannot reference."),
        "srcs": attrs.list(attrs.source(), doc = _SRCS_DOC),
        "stubs": attrs.list(attrs.dep(providers = [OCamlCStubsInfo]), default = [], doc = "`ocaml_c_stubs` targets."),
        "wrapped": attrs.bool(default = True, doc = "Whether to wrap the modules (see above), like dune's `wrapped` field."),
        "_ocaml_toolchain": _TOOLCHAIN_ATTR,
    },
)

ocaml_exe = rule(
    impl = _ocaml_exe_impl,
    doc = "A native-code OCaml executable, like a dune `executable`.",
    attrs = {
        "deps": _DEPS_ATTR,
        "main": attrs.option(attrs.string(), default = None, doc = "Entry point module. Defaults to the capitalized target name."),
        "srcs": attrs.list(attrs.source(), doc = _SRCS_DOC),
        "_ocaml_toolchain": _TOOLCHAIN_ATTR,
    },
)

ocaml_test = rule(
    impl = _ocaml_test_impl,
    doc = """
    An OCaml test executable, like a dune `test`. `buck2 test` runs it in a scratch directory, and it
    passes if it exits with 0 and, if `expected` is set, its standard output matches `expected`.
    """,
    attrs = {
        "args": attrs.list(attrs.arg(), default = [], doc = "Command-line arguments for the test."),
        "deps": _DEPS_ATTR,
        "env": attrs.dict(attrs.string(), attrs.arg(), default = {}, doc = "Environment variables for the test."),
        "expected": attrs.option(attrs.source(), default = None, doc = "Expected standard output."),
        "labels": attrs.list(attrs.string(), default = []),
        "main": attrs.option(attrs.string(), default = None, doc = "Entry point module. Defaults to the capitalized target name."),
        "srcs": attrs.list(attrs.source(), doc = _SRCS_DOC),
        "_ocaml_toolchain": _TOOLCHAIN_ATTR,
        "_run_test": attrs.default_only(attrs.source(default = "root//build_defs:run_test.sh")),
    },
)

ocaml_c_stubs = rule(
    impl = _ocaml_c_stubs_impl,
    doc = "C stubs for an `ocaml_lib`, like a dune `foreign_stubs` field.",
    attrs = {
        "flags": attrs.list(attrs.string(), default = [":standard"], doc = "C compiler flags. `:standard` expands to the toolchain's `c_flags`."),
        "headers": attrs.list(attrs.source(), default = []),
        "srcs": attrs.list(attrs.source()),
        "_cc": attrs.default_only(attrs.source(default = "root//build_defs:cc.sh")),
        "_ocaml_toolchain": _TOOLCHAIN_ATTR,
    },
)

def ocaml_tests(names: list[str], deps: list[str], **kwargs):
    """
    Declares an `ocaml_test` for each of `names`, like a dune `tests` stanza. Test `<name>` is built
    from `<name>.ml` (and `<name>.mli`, if any), and its output must match `<name>.expected`, if any.
    The package's other modules are shared by the tests, as unwrapped library `:test_helpers`.
    """
    test_srcs = [name + ext for name in names for ext in [".ml", ".mli"]]
    helpers = glob(["*.ml", "*.mli"], exclude = test_srcs)
    if helpers:
        ocaml_lib(
            name = "test_helpers",
            srcs = helpers,
            wrapped = False,
            deps = deps,
        )
        deps = deps + [":test_helpers"]
    for name in names:
        expected = glob([name + ".expected"])
        ocaml_test(
            name = name,
            srcs = glob([name + ".ml", name + ".mli"]),
            expected = expected[0] if expected else None,
            deps = deps,
            **kwargs
        )
