#!/bin/sh
#
# Usage: run_test.sh <expected> <exe> [<arg>...]
#
# Runs test executable <exe> with <arg>s in a scratch directory. The test fails unless <exe> exits with
# 0 and, unless <expected> is `-`, its standard output matches file <expected>. This is how dune ran
# tests, and some tests create files in their working directory.

set -u

abspath() {
    case "$1" in
        /*) printf '%s\n' "$1" ;;
        *) printf '%s/%s\n' "$(pwd)" "$1" ;;
    esac
}

expected="$1"
exe="$(abspath "$2")"
shift 2

scratch="$(mktemp -d)"
trap 'rm -r -f "${scratch}"' EXIT
mkdir "${scratch}/cwd"

(cd "${scratch}/cwd" && exec "${exe}" "$@") > "${scratch}/stdout"
status=$?

case "${expected}" in
    -)
        cat "${scratch}/stdout"
        exit "${status}"
        ;;
esac

if [ "${status}" -ne 0 ]; then
    cat "${scratch}/stdout"
    echo "run_test.sh: Test exited with ${status}" >&2
    exit "${status}"
fi

diff -u --label "${expected}" --label "stdout" "${expected}" "${scratch}/stdout"
