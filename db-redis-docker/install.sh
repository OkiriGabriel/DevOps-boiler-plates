#!/usr/bin/env bash
# Boilerplate: Redis in Docker
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with docker access, not as root."; exit 1; }

DATA_DIR="/opt/redis/data"
CONTAINER_NAME="redis"

sudo mkdir -p "${DATA_DIR}"
sudo chown -R "${USER}:${USER}" "${DATA_DIR}" 2>/dev/null || true

docker rm -f "${CONTAINER_NAME}" 2>/dev/null || true
docker pull redis:7-alpine
docker run -d \
  --name "${CONTAINER_NAME}" \
  --restart unless-stopped \
  -v "${DATA_DIR}:/data" \
  -p 6379:6379 \
  redis:7-alpine redis-server --appendonly yes
