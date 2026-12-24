"""
Rules for golden-file tests: `run_in_dir` generates files by running a command, and `diff_test`
compares generated files with expected ones. Together, they cover what this project used dune
`rule`s with `with-outputs-to` and `diff` actions for.
"""

def _run_in_dir_impl(ctx: AnalysisContext) -> list[Provider]:
    srcs = ctx.actions.symlinked_dir("srcs", {src.basename: src for src in ctx.attrs.srcs})
    out = ctx.actions.declare_output("out", dir = True)
    ctx.actions.run(
        cmd_args(
            "/bin/sh",
            ctx.attrs._run_in_dir,
            srcs,
            out.as_output(),
            ctx.attrs.stdout or "-",
            ctx.attrs.outputs or "-",
            ",".join([str(code) for code in ctx.attrs.exit_codes]),
            "--",
            # The command runs in `out`.
            cmd_args(ctx.attrs.cmd, relative_to = out),
        ),
        category = "run_in_dir",
        env = ctx.attrs.env,
        local_only = ctx.attrs.local_only,
    )
    names = ctx.attrs.outs + [x for x in [ctx.attrs.stdout, ctx.attrs.outputs] if x != None]
    return [DefaultInfo(
        default_output = out,
        sub_targets = {name: [DefaultInfo(default_output = out.project(name))] for name in names},
    )]

run_in_dir = rule(
    impl = _run_in_dir_impl,
    doc = """
    Copies `srcs` into a new directory, and runs `cmd` there. The directory is the default output,
    and each file named by `outs`, `stdout`, or `outputs` is also available as a subtarget, e.g.
    `:foo[foo.out]`.
    """,
    attrs = {
        "cmd": attrs.list(attrs.arg(), doc = "Command to run; supports `$(exe ...)`, `$(exe_target ...)`, and `$(location ...)`."),
        "env": attrs.dict(attrs.string(), attrs.arg(), default = {}, doc = "Environment variables for the command."),
        "exit_codes": attrs.list(attrs.int(), default = [0], doc = "Exit codes that indicate success."),
        "local_only": attrs.bool(default = False, doc = "Whether the command must run locally, e.g. because it uses Git."),
        "outputs": attrs.option(attrs.string(), default = None, doc = "File to redirect both standard output and standard error to."),
        "outs": attrs.list(attrs.string(), default = [], doc = "Other files that the command creates."),
        "srcs": attrs.list(attrs.source(), default = [], doc = "Files to copy into the directory, by base name."),
        "stdout": attrs.option(attrs.string(), default = None, doc = "File to redirect standard output to."),
        "_run_in_dir": attrs.default_only(attrs.source(default = "root//build_defs:run_in_dir.sh")),
    },
)

def _diff_test_impl(ctx: AnalysisContext) -> list[Provider]:
    command = [cmd_args("/bin/sh", ctx.attrs._diff_test, hidden = [dep[DefaultInfo].default_outputs for dep in ctx.attrs.deps])]
    for expected, actual in ctx.attrs.pairs:
        command.extend([expected, actual])
    return [
        DefaultInfo(),
        ExternalRunnerTestInfo(
            type = "custom",
            command = command,
            labels = ctx.attrs.labels,
            run_from_project_root = True,
            use_project_relative_paths = True,
        ),
    ]

diff_test = rule(
    impl = _diff_test_impl,
    doc = "A test that passes if the files of each `(expected, actual)` pair in `pairs` match.",
    attrs = {
        "deps": attrs.list(attrs.dep(), default = [], doc = "Targets to build before testing, e.g. to check that they build."),
        "labels": attrs.list(attrs.string(), default = []),
        "pairs": attrs.list(attrs.tuple(attrs.source(), attrs.source()), default = []),
        "_diff_test": attrs.default_only(attrs.source(default = "root//build_defs:diff_test.sh")),
    },
)
