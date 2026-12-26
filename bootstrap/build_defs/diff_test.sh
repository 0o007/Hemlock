#!/bin/sh
#
# Usage: diff_test.sh [<expected> <actual>]...
#
# Fails, showing the differences, unless each file <actual> matches the corresponding file <expected>.

status=0
while [ "$#" -ge 2 ]; do
    diff -u "$1" "$2" || status=1
    shift 2
done
exit "${status}"
