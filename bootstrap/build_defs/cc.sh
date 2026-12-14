#!/bin/sh
#
# Usage: cc.sh <ocamlc> <cc> [<arg>...]
#
# Runs C compiler <cc> with <arg>s for OCaml C stubs, the way dune does: OCaml's standard library
# directory, which contains the `caml/*.h` headers, is on the include path, and any `:standard` <arg>
# expands to the C flags that OCaml was configured with.

set -eu

ocamlc="$1"
cc="$2"
shift 2

for arg in "$@"; do
    shift
    case "${arg}" in
        :standard)
            # Word splitting is intentional.
            # shellcheck disable=SC2046
            set -- "$@" $("${ocamlc}" -config-var ocamlc_cflags) $("${ocamlc}" -config-var ocamlc_cppflags)
            ;;
        *)
            set -- "$@" "${arg}"
            ;;
    esac
done

exec "${cc}" -I "$("${ocamlc}" -where)" "$@"
