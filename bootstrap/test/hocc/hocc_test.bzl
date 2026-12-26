def hocc_test(
        name: str,
        args: list[str],
        src: [str, None] = None,
        exit_code: int = 0,
        compare: dict[str, str] = {}):
    """
    Runs `hocc`, and tests that the files it generates match expected files.

    If `src` is set, the command is `./hocc_test <hocc> <src> <args>...`, which runs in a
    directory containing `hocc_test` and `<src>.hmh*`; otherwise the command is
    `<hocc> <args>...`. The command must exit with `exit_code`, and its standard output and
    standard error go to `<name>.out`.

    Declares genrule `:<name>.gen`, which runs the command and exposes the files it generates as
    named outputs (e.g. `:<name>.gen[<name>.out]`), and test `:<name>`, which compares the
    generated files with expected files according to `compare`, a dict from each expected file to
    a generated file.
    """
    out = name + ".out"
    hocc = ["./hocc_test", '"$hocc"', src] if src != None else ['"$hocc"']
    command = hocc + ["'{}'".format(arg) for arg in args]
    native.genrule(
        name = name + ".gen",
        srcs = native.glob([src + ".hmh*"]) + ["hocc_test"] if src != None else [],
        outs = {generated: [generated] for generated in [out] + compare.values()},
        # The command runs in a copy of `srcs`, in the output directory. (A `$` followed by `(`
        # would be a Buck2 macro, hence the backticks.)
        cmd = "\n".join([
            "hocc=`realpath $(exe //bin/hocc:hocc)` || exit 1",
            "out=`realpath \"$OUT\"` || exit 1",
            "cp -R -L ./. \"$out\"/ || exit 1",
            "cd \"$out\" || exit 1",
            # `genrule` runs the script with `bash -e`, so the command's status must be caught.
            "status=0",
            "{} > {} 2>&1 || status=$?".format(" ".join(command), out),
            "if [ \"$status\" -ne {} ]; then".format(exit_code),
            "    cat {} >&2".format(out),
            "    echo \"Exited with $status rather than {}.\" >&2".format(exit_code),
            "    exit 1",
            "fi",
        ]),
    )
    native.sh_test(
        name = name,
        test = "//build_defs:diff_test.sh",
        args = [
            arg
            for expected, generated in compare.items()
            for arg in [
                native.package_name() + "/" + expected,
                "$(location :{}.gen[{}])".format(name, generated),
            ]
        ],
        labels = ["buck2_run_from_project_root"],
        resources = compare.keys(),
    )
