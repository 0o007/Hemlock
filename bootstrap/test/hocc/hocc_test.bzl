load("//build_defs:run_in_dir.bzl", "diff_test", "run_in_dir")

def hocc_test(name: str, args: list[str], src: [str, None] = None, exit_code: int = 0, compare: dict[str, str] = {}):
    """
    Runs `hocc`, and tests that the files it generates match expected files.

    If `src` is set, the command is `./hocc_test <hocc> <src> <args>...`, which runs in a directory
    containing `hocc_test` and `<src>.hmh*`; otherwise the command is `<hocc> <args>...`. The command
    must exit with `exit_code`, and its standard output and standard error go to `<name>.out`.

    Declares `:<name>.gen`, which runs the command and exposes the files it generates as subtargets
    (e.g. `:<name>.gen[<name>.out]`), and test `:<name>`, which compares the generated files with
    expected files according to `compare`, a dict from each expected file to a generated file name.
    """
    # `exe_target` rather than `exe`, so that this tests the same `hocc` that `buck2 build` builds,
    # instead of building another one for the execution platform.
    hocc = "$(exe_target //bin/hocc:hocc)"
    out = name + ".out"
    run_in_dir(
        name = name + ".gen",
        srcs = glob([src + ".hmh*"]) + ["hocc_test"] if src != None else [],
        cmd = (["./hocc_test", hocc, src] if src != None else [hocc]) + args,
        exit_codes = [exit_code],
        outputs = out,
        outs = [generated for generated in compare.values() if generated != out],
    )
    diff_test(
        name = name,
        pairs = [(expected, ":{}.gen[{}]".format(name, generated)) for expected, generated in compare.items()],
        deps = [":{}.gen".format(name)],
    )
