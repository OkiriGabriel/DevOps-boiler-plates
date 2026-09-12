#!/usr/bin/env bash
# Boilerplate: MongoDB in Docker
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with docker access, not as root."; exit 1; }

MONGO_USER="${MONGO_USER:-app_user}"
MONGO_PASSWORD="${MONGO_PASSWORD:-change_me_password}"
DATA_DIR="/opt/mongo/data"
CONTAINER_NAME="mongo"

sudo mkdir -p "${DATA_DIR}"
sudo chown -R "${USER}:${USER}" "${DATA_DIR}" 2>/dev/null || true

docker rm -f "${CONTAINER_NAME}" 2>/dev/null || true
docker pull mongo:7
docker run -d \
  --name "${CONTAINER_NAME}" \
  --restart unless-stopped \
  -e MONGO_INITDB_ROOT_USERNAME="${MONGO_USER}" \
  -e MONGO_INITDB_ROOT_PASSWORD="${MONGO_PASSWORD}" \
  -v "${DATA_DIR}:/data/db" \
  -p 27017:27017 \
  mongo:7
