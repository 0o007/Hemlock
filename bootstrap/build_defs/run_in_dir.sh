#!/bin/sh
#
# Usage: run_in_dir.sh <srcs> <dir> <stdout> <outputs> <exit-codes> -- <cmd> [<arg>...]
#
# Implements the `run_in_dir` rule (see `run_in_dir.bzl`). Copies the contents of directory <srcs>
# into new directory <dir>, and runs <cmd> with <arg>s there. The command's standard output is
# redirected to file <stdout> in <dir>, or its standard output and standard error are both redirected
# to file <outputs> in <dir>; `-` means no redirection. Fails unless the command's exit code is one of
# the comma-separated <exit-codes>.

set -u

if [ "$#" -lt 7 ] || [ "$6" != "--" ]; then
    echo "run_in_dir.sh: Invalid arguments" >&2
    exit 2
fi

srcs="$1"
dir="$2"
stdout="$3"
outputs="$4"
exit_codes="$5"
shift 6

mkdir -p "${dir}"
cp -R -L "${srcs}/." "${dir}/" || exit 2
cd "${dir}" || exit 2

if [ "${outputs}" != "-" ]; then
    "$@" > "${outputs}" 2>&1
elif [ "${stdout}" != "-" ]; then
    "$@" > "${stdout}"
else
    "$@"
fi
status=$?

case ",${exit_codes}," in
    *",${status},"*)
        exit 0
        ;;
esac

echo "run_in_dir.sh: \`$*\` exited with ${status} (expected ${exit_codes}) in ${dir}" >&2
if [ "${outputs}" != "-" ]; then
    cat "${outputs}" >&2
fi
exit 1
