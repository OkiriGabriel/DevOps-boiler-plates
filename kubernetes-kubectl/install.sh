#!/usr/bin/env bash
# Boilerplate: kubectl (Ubuntu/Debian)
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with sudo, not as root."; exit 1; }

KUBECTL_VERSION="${KUBECTL_VERSION:-stable}"
ARCH="$(uname -m)"
case "${ARCH}" in
  x86_64)  KUBE_ARCH=amd64 ;;
  aarch64) KUBE_ARCH=arm64 ;;
  *) echo "Unsupported arch: ${ARCH}"; exit 1 ;;
esac
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/${KUBECTL_VERSION}.txt)/bin/linux/${KUBE_ARCH}/kubectl"
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
rm -f kubectl
kubectl version --client
