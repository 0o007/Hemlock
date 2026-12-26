"""
Compiler flags for the OCaml targets, macros that wrap libraries and executables the way dune does,
and macros for tests.

The targets use Buck2's prelude rules (`ocaml_library`, `ocaml_binary`, `genrule` and `sh_test`).
The prelude's OCaml rules don't wrap libraries, and they name each module after its source file's
name. So `ocaml_wrapped_library` and `ocaml_wrapped_binary` give the prelude's rules renamed
copies of the sources: module `M` (`m.ml`) of library `Lib` is copied to `lib__M.ml`, so it
compiles as `Lib__M`, and a generated alias module `Lib` exposes it as `Lib.M`, as in Buck2's
`examples/with_prelude/ocaml/wrap`.
"""

_FLAGS = [
    "-strict-sequence",
    "-strict-formats",
    "-short-paths",
    "-keep-locs",
    "-g",
]

# Flags for every OCaml target, from the former dune build's profiles: `-opaque` in the default
# `dev` profile, for faster incremental builds, and optimization in the `release` profile
# (`-c hemlock.profile=release`).
OCAML_FLAGS = _FLAGS + select({
    "DEFAULT": ["-opaque"],
    "root//:release": [
        "-O3",
        "-noassert",
    ],
})

# The warnings of the former dune build's `dev` profile, for `warnings_flags`.
OCAML_WARNINGS = "@1..3@5..28@30..39@43@46..47@49..57@61..62@67@69-40"

# Warnings for modules that only alias other modules. They are compiled with `-no-alias-deps`,
# before the modules they alias, so warning 49 (no cmi file for a module alias) does not apply.
OCAML_ALIAS_WARNINGS = OCAML_WARNINGS + "-49"

def _capitalize(s: str) -> str:
    # Unlike `str.capitalize`, keeps the case of the rest of `s`: `convertIntf` -> `ConvertIntf`.
    return s[:1].upper() + s[1:]

def _split(src: str) -> (str, str):
    """`dir/m.mli` -> `("m", "mli")`."""
    base, _, ext = src.rpartition("/")[2].partition(".")
    return (base, ext)

def _is_ocaml(src: str) -> bool:
    return src.endswith(".ml") or src.endswith(".mli")

def _modules(srcs: list[str]) -> list[str]:
    """The names of the modules in OCaml sources `srcs`, sorted."""
    return sorted({_capitalize(_split(src)[0]): None for src in srcs}.keys())

def _renamed_sources(name: str, prefix: str, srcs: list[str]) -> list[str]:
    """
    Declares genrule `:<name>`, which copies each OCaml source `m.ml` (or `m.mli`) in `srcs` to
    `<prefix>__M.ml`, so that the prelude's rules compile it as module `<Prefix>__M`. Each copy
    starts with line directive `# 1 "<package>/m.ml"`, so that compiler messages and `__FILE__` name
    the original file. Returns the copies, for the `srcs` of a prelude rule.

    The copies are outputs of one genrule, rather than one target each, so that they are in one
    directory: ocamldep pairs an `.ml` with its `.mli` only if they are in the same directory.
    """
    outs = {}
    cmds = []
    for src in srcs:
        base, ext = _split(src)
        out = "{}__{}.{}".format(prefix, _capitalize(base), ext)
        outs[out] = [out]
        cmds.append("{{ printf '# 1 \"%s\"\\n' {path}; cat $SRCDIR/{src}; }} > $OUT/{out}".format(
            path = native.package_name() + "/" + src,
            src = src,
            out = out,
        ))
    native.genrule(
        name = name,
        srcs = srcs,
        outs = outs,
        cmd = " && ".join(cmds),
    )
    return [":{}[{}]".format(name, out) for out in outs]

def _alias_module(name: str, module: str, prefix: str, modules: list[str]):
    """
    Declares genrule `:<name>`, which generates alias module `module`: `module M = <Prefix>__M` for
    each module `M` in `modules`.
    """
    lines = ["module {} = {}__{}".format(m, _capitalize(prefix), m) for m in modules]
    native.genrule(
        name = name,
        out = module[:1].lower() + module[1:] + ".ml",
        cmd = "printf '%s\\n' {} > $OUT".format(" ".join(["'{}'".format(line) for line in lines])),
    )

def ocaml_wrapped_library(
        name: str,
        srcs: list[str],
        deps: list[str] = [],
        private_modules: list[str] = [],
        visibility: list[str] = ["PUBLIC"]):
    """
    Declares library `:<name>` (`Lib`, for `name` `lib`), wrapped the way dune wraps libraries:
    module `M` (`m.ml`) compiles as `Lib__M`, and generated alias module `Lib` exposes it as
    `Lib.M`. `srcs` are the library's OCaml sources and C stubs. The library's modules can refer to
    each other as `M`, since they are compiled with `-open Lib`.

    `private_modules` names modules (e.g. `ConvertIntf`) that `Lib` doesn't expose. If there are
    any, the library's modules are compiled with `-open Lib__` instead, where generated alias module
    `Lib__` exposes every module, and `:<name>` holds only `Lib`; the modules are in
    `:<name>__imp`. Nothing stops other libraries from referring to `Lib__M` directly.

    Targets `:<name>__srcs` (the renamed sources), `:<name>__alias` (the alias module's source) and
    `:<name>__` (the alias module the library's modules open) are internal.
    """
    ml_srcs = [src for src in srcs if _is_ocaml(src)]
    c_srcs = [src for src in srcs if not _is_ocaml(src)]
    modules = _modules(ml_srcs)
    for m in private_modules:
        if m not in modules:
            fail("private module {} is not a module of library {}".format(m, name))
    lib = _capitalize(name)

    # The alias module that the library's modules open, and the target that holds the modules.
    inner = lib + "__" if private_modules else lib
    imp = name + "__imp" if private_modules else name

    _alias_module(name + "__alias", inner, name, modules)
    native.ocaml_library(
        name = name + "__",
        srcs = [":" + name + "__alias"],
        compiler_flags = OCAML_FLAGS + ["-no-alias-deps"],
        visibility = [":" + imp],
        warnings_flags = OCAML_ALIAS_WARNINGS,
    )
    native.ocaml_library(
        name = imp,
        srcs = _renamed_sources(name + "__srcs", name, ml_srcs) + c_srcs,
        compiler_flags = OCAML_FLAGS + [
            "-no-alias-deps",
            "-open",
            inner,
        ],
        ocamldep_flags = [
            "-open",
            inner,
            "-map",
            "$(location :{}__alias)".format(name),
        ],
        visibility = [":" + name] if private_modules else visibility,
        warnings_flags = OCAML_WARNINGS,
        deps = [":" + name + "__"] + deps,
    )
    if private_modules:
        _alias_module(name + "__public_alias", lib, name, [m for m in modules if m not in private_modules])
        native.ocaml_library(
            name = name,
            srcs = [":" + name + "__public_alias"],
            compiler_flags = OCAML_FLAGS + ["-no-alias-deps"],
            visibility = visibility,
            warnings_flags = OCAML_ALIAS_WARNINGS,
            deps = [":" + imp],
        )

def ocaml_wrapped_binary(
        name: str,
        srcs: list[str],
        deps: list[str] = [],
        visibility: list[str] = ["PUBLIC"]):
    """
    Declares executable `:<name>` from a single module, `M` (`m.ml`, and optionally `m.mli`), which
    compiles as `Exe__M`, as dune compiles a single-module executable's module as `Dune__exe__M`. So
    `M` doesn't collide with a library of the same name, e.g. `Hmc` (`bin/hmc/hmc.ml`) with the
    alias module of library `Hmc`, which `M` uses.
    """
    if len(_modules(srcs)) != 1:
        fail("ocaml_wrapped_binary supports only single-module executables, not {}".format(srcs))
    native.ocaml_binary(
        name = name,
        srcs = _renamed_sources(name + "__srcs", "exe", srcs),
        compiler_flags = OCAML_FLAGS,
        visibility = visibility,
        warnings_flags = OCAML_WARNINGS,
        deps = deps,
    )

def ocaml_test(
        name: str,
        srcs: list[str],
        deps: list[str],
        expected: [str, None] = None,
        args: list[str] = [],
        env: dict[str, str] = {}):
    """
    Declares executable `:<name>.bin` and test `:<name>`, which runs it in a scratch directory with
    `args` and `env`. The test passes if the executable exits with 0 and, if `expected` is set, its
    standard output matches file `expected`, as with dune's `tests` stanza.
    """
    native.ocaml_binary(
        name = name + ".bin",
        srcs = srcs,
        compiler_flags = OCAML_FLAGS,
        warnings_flags = OCAML_WARNINGS,
        deps = deps,
    )
    native.sh_test(
        name = name,
        test = "//build_defs:run_test.sh",
        args = [
            native.package_name() + "/" + expected if expected != None else "-",
            "$(exe :{}.bin)".format(name),
        ] + args,
        env = env,
        labels = ["buck2_run_from_project_root"],
        resources = [expected] if expected != None else [],
    )

def ocaml_tests(names: list[str], deps: list[str]):
    """
    Declares `ocaml_test`s `names`, like dune's `tests` stanza: test `<name>` is built from
    `<name>.ml` and compares its output with `<name>.expected`, if that file exists. The package's
    other modules, if any, are shared by the tests as library `:test_helpers`.
    """
    tests = [name + ext for name in names for ext in [".ml", ".mli"]]
    helpers = native.glob(["*.ml", "*.mli"], exclude = tests)
    if helpers:
        native.ocaml_library(
            name = "test_helpers",
            srcs = helpers,
            compiler_flags = OCAML_FLAGS,
            warnings_flags = OCAML_WARNINGS,
            deps = deps,
        )
        deps = deps + [":test_helpers"]
    expected = native.glob(["*.expected"])
    for name in names:
        ocaml_test(
            name = name,
            srcs = native.glob([name + ".ml", name + ".mli"]),
            deps = deps,
            expected = name + ".expected" if name + ".expected" in expected else None,
        )
