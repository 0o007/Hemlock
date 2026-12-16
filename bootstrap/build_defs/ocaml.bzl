"""
Compiler flags for the OCaml targets, and macros for tests.

The targets use Buck2's prelude rules (`ocaml_library`, `ocaml_binary`, `genrule` and `sh_test`).
Libraries are wrapped the way dune wraps them, by naming: module `M` of library `Lib` is in file
`lib__M.ml`, so it compiles as `Lib__M`, and a hand-written alias module `Lib` exposes it as
`Lib.M`. See `src/hmc/BUCK`, and Buck2's `examples/with_prelude/ocaml/wrap`.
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
