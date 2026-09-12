#!/usr/bin/env bash
# Boilerplate: RabbitMQ in Docker (management UI on 15672)
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with docker access, not as root."; exit 1; }

RABBIT_USER="${RABBIT_USER:-admin}"
RABBIT_PASS="${RABBIT_PASS:-change_me_password}"
DATA_DIR="/opt/rabbitmq/data"
CONTAINER_NAME="rabbitmq"

sudo mkdir -p "${DATA_DIR}"
sudo chown -R "${USER}:${USER}" "${DATA_DIR}" 2>/dev/null || true

docker rm -f "${CONTAINER_NAME}" 2>/dev/null || true
docker pull rabbitmq:3-management
docker run -d \
  --name "${CONTAINER_NAME}" \
  --restart unless-stopped \
  -e RABBITMQ_DEFAULT_USER="${RABBIT_USER}" \
  -e RABBITMQ_DEFAULT_PASS="${RABBIT_PASS}" \
  -v "${DATA_DIR}:/var/lib/rabbitmq" \
  -p 5672:5672 \
  -p 15672:15672 \
  rabbitmq:3-management
