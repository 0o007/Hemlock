FROM ubuntu:26.04 AS latest
ARG HEMLOCK_BOOTSTRAP_OPAMSWITCH=4.14.2
ENV OPAMROOTISOK=1
# ocp-indent is pinned because `script/ocp_indent.sh` fails on any file that a new release would
# indent differently.
RUN --mount=type=bind,source=/Hemlock.opam,target=/Hemlock.opam apt-get update \
    && apt-get install -y liburing-dev opam \
    && apt-get clean \
    && opam init -a -y --disable-sandboxing --switch="${HEMLOCK_BOOTSTRAP_OPAMSWITCH}" \
    && opam install -y ocp-indent.1.10.0 \
    && opam install -y --deps-only .
# Put the opam switch first on `PATH`, as `opam exec` would. Otherwise `buck2` finds no OCaml, or
# one that apt installed alongside `opam`. `opam init` names its switch `default` (`--switch`
# above only selects the current switch).
ENV PATH="/root/.opam/default/bin:${PATH}"
# `libzstd-dev` because Buck2's OCaml toolchain links executables with `-lzstd`.
RUN --mount=type=bind,source=/script/install_buck2.sh,target=/install_buck2.sh apt-get update \
    && apt-get install -y ca-certificates curl libzstd-dev zstd \
    && apt-get clean \
    && sh /install_buck2.sh

