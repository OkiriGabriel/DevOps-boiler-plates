#!/usr/bin/env bash
# Boilerplate: Node Exporter (host metrics) via Docker with host pid/net
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with docker access, not as root."; exit 1; }

docker rm -f node-exporter 2>/dev/null || true
docker pull prom/node-exporter:latest
docker run -d \
  --name node-exporter \
  --restart unless-stopped \
  --net host \
  --pid host \
  -v /:/host:ro,rslave \
  prom/node-exporter:latest \
  --path.rootfs=/host
