FROM ubuntu:26.04 AS latest
ARG HEMLOCK_BOOTSTRAP_OPAMSWITCH=4.14.2
ENV OPAMROOTISOK=1
# `libzstd-dev` is for Buck2's OCaml toolchain, which links executables with `-lzstd`.
RUN --mount=type=bind,source=/Hemlock.opam,target=/Hemlock.opam \
    --mount=type=bind,source=/script/install_buck2.sh,target=/install_buck2.sh \
    apt-get update \
    && apt-get install -y ca-certificates curl liburing-dev libzstd-dev opam zstd \
    && apt-get clean \
    && opam init -a -y --disable-sandboxing --compiler="${HEMLOCK_BOOTSTRAP_OPAMSWITCH}" \
    && test "$(opam exec -- ocamlopt -version)" = "${HEMLOCK_BOOTSTRAP_OPAMSWITCH}" \
    && opam install -y ocp-indent.1.10.0 \
    && opam install -y --deps-only . \
    && sh /install_buck2.sh

