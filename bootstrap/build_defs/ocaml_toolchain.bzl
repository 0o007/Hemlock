"""Toolchain for the OCaml rules in `ocaml.bzl`."""

OCamlToolsInfo = provider(
    doc = "OCaml and C tools and flags, as configured by `toolchains//:ocaml`.",
    fields = {
        # Archiver used to build static libraries of C stubs.
        "ar": provider_field(str),
        # C compiler flags for C stubs. `:standard` expands to the flags OCaml was configured with.
        "c_flags": provider_field(list[str]),
        # C compiler.
        "cc": provider_field(str),
        # Flags for every `ocamlopt` invocation.
        "ocaml_flags": provider_field(list[str]),
        # Bytecode compiler, only used to locate the OCaml standard library (`ocamlc -where`).
        "ocamlc": provider_field(str),
        # Dependency analyzer.
        "ocamldep": provider_field(str),
        # Native-code compiler.
        "ocamlopt": provider_field(str),
        # Additional `ocamlopt` flags.
        "ocamlopt_flags": provider_field(list[str]),
        # Whether to compile with `-opaque`, which trades cross-module optimization for faster
        # incremental builds.
        "opaque": provider_field(bool),
    },
)

def _ocaml_toolchain_impl(ctx: AnalysisContext) -> list[Provider]:
    return [
        DefaultInfo(),
        OCamlToolsInfo(
            ar = ctx.attrs.ar,
            c_flags = ctx.attrs.c_flags,
            cc = ctx.attrs.cc,
            ocaml_flags = ctx.attrs.ocaml_flags,
            ocamlc = ctx.attrs.ocamlc,
            ocamldep = ctx.attrs.ocamldep,
            ocamlopt = ctx.attrs.ocamlopt,
            ocamlopt_flags = ctx.attrs.ocamlopt_flags,
            opaque = ctx.attrs.opaque,
        ),
    ]

# Tools default to whatever is on `PATH`; run Buck2 via `opam exec -- buck2 ...` so that `PATH` includes
# the opam switch.
ocaml_toolchain = rule(
    impl = _ocaml_toolchain_impl,
    attrs = {
        "ar": attrs.string(default = "ar"),
        "c_flags": attrs.list(attrs.string(), default = []),
        "cc": attrs.string(default = "cc"),
        "ocaml_flags": attrs.list(attrs.string(), default = []),
        "ocamlc": attrs.string(default = "ocamlc.opt"),
        "ocamldep": attrs.string(default = "ocamldep.opt"),
        "ocamlopt": attrs.string(default = "ocamlopt.opt"),
        "ocamlopt_flags": attrs.list(attrs.string(), default = []),
        "opaque": attrs.bool(default = False),
    },
    is_toolchain_rule = True,
)
