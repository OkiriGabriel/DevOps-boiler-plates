#!/usr/bin/env bash
# Boilerplate: restic (install latest release binary)
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with sudo, not as root."; exit 1; }

ARCH="$(uname -m)"
case "${ARCH}" in
  x86_64)  RESTIC_ARCH=amd64 ;;
  aarch64) RESTIC_ARCH=arm64 ;;
  *) echo "Unsupported arch"; exit 1 ;;
esac
VER="${RESTIC_VERSION:-0.16.4}"
curl -fsSL "https://github.com/restic/restic/releases/download/v${VER}/restic_${VER}_linux_${RESTIC_ARCH}.bz2" -o /tmp/restic.bz2
bunzip2 -f /tmp/restic.bz2
sudo mv /tmp/restic /usr/local/bin/restic
sudo chmod 755 /usr/local/bin/restic
restic version
