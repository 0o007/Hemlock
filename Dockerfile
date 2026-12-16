FROM ubuntu:26.04 AS dev
ARG HEMLOCK_EXTRA_APT_PACKAGES
ARG HEMLOCK_EXTRA_OPAM_PACKAGES
ARG HEMLOCK_GID
ARG HEMLOCK_UID
ARG HEMLOCK_OPAMSWITCH=4.14.2
# `opam init` adds its shell setup to the system-wide bashrc, which bash reads in both login and
# non-login interactive shells; `docker compose run dev` starts a non-login one. `opam init` runs as
# `hemlock`, so `hemlock` owns that file until `opam init` is done. ocp-indent is pinned to the
# version that `bootstrap/Dockerfile` installs, which `bootstrap/script/ocp_indent.sh` checks.
# `libzstd-dev` is for Buck2's OCaml toolchain, which links executables with `-lzstd`.
RUN --mount=type=bind,source=/bootstrap/Hemlock.opam,target=/Hemlock.opam \
    --mount=type=bind,source=/bootstrap/script/install_buck2.sh,target=/install_buck2.sh \
    userdel -r ubuntu \
    && groupadd -g "${HEMLOCK_GID}" hemlock \
    && useradd -d /home/hemlock -g "${HEMLOCK_GID}" -G sudo -m -u "${HEMLOCK_UID}" hemlock \
    && apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y ca-certificates curl liburing-dev \
        libzstd-dev opam sudo zstd ${HEMLOCK_EXTRA_APT_PACKAGES} \
    && apt-get clean \
    && echo "hemlock ALL=(ALL:ALL) NOPASSWD: ALL" >> /etc/sudoers \
    && chown hemlock /etc/bash.bashrc \
    && sudo -u hemlock opam init -a -y --disable-sandboxing --dot-profile=/etc/bash.bashrc \
        --compiler="${HEMLOCK_OPAMSWITCH}" \
    && test "$(sudo -u hemlock opam exec -- ocamlopt -version)" = "${HEMLOCK_OPAMSWITCH}" \
    && chown root /etc/bash.bashrc \
    && sudo -u hemlock opam install -y ocp-indent.1.10.0 ${HEMLOCK_EXTRA_OPAM_PACKAGES} \
    && sudo -u hemlock opam install -y --deps-only . \
    && sudo -u hemlock mkdir -p /home/hemlock/Hemlock \
    && sh /install_buck2.sh
USER hemlock
WORKDIR /home/hemlock/Hemlock
# Run commands in the opam environment, e.g. `docker compose run dev buck2 build //...`. Otherwise
# they would find the OCaml that apt installs alongside `opam`.
ENTRYPOINT ["opam", "exec", "--"]
CMD ["bash"]

