#!/bin/sh
#
# Installs a pinned release of the Buck2 build system (https://buck2.build/) as
# `/usr/local/bin/buck2`. Both `Dockerfile`s run this script.
#
# Requires `curl`, `sha256sum`, and `zstd`.
#
# Buck2 publishes dated prebuilt releases at https://github.com/meta/buck2/releases. To upgrade,
# change `BUCK2_VERSION` and update each checksum to match the new release's
# `buck2-<triple>.zst` asset. The release's bundled prelude is what `bootstrap/.buckconfig` uses, so
# upgrading Buck2 upgrades the prelude too.

set -eu

BUCK2_VERSION="2026-12-01"

case "$(uname -m)" in
    x86_64|amd64)
        BUCK2_TRIPLE="x86_64-unknown-linux-gnu"
        BUCK2_SHA256="bee8117b790b6bf39f6c94ae2c4e3a1105db940c2fd4ede2e8624b34acb0d8e8"
        ;;
    aarch64|arm64)
        BUCK2_TRIPLE="aarch64-unknown-linux-gnu"
        BUCK2_SHA256="65aca6adfae6d56642eab59eef1f5cd69f148e8f8bef2eb601a0963674782a1f"
        ;;
    *)
        echo "install_buck2.sh: Unsupported architecture: $(uname -m)" >&2
        exit 1
        ;;
esac

BUCK2_URL="https://github.com/meta/buck2/releases/download/${BUCK2_VERSION}/buck2-${BUCK2_TRIPLE}.zst"
BUCK2_ZST="$(mktemp)"
trap 'rm -f "${BUCK2_ZST}"' EXIT

curl --fail --location --silent --show-error --retry 3 --output "${BUCK2_ZST}" "${BUCK2_URL}"
echo "${BUCK2_SHA256}  ${BUCK2_ZST}" | sha256sum --check --quiet -
zstd --decompress --force --quiet "${BUCK2_ZST}" -o /usr/local/bin/buck2
chmod 0755 /usr/local/bin/buck2

buck2 --version
