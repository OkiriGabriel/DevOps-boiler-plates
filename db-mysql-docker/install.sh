#!/usr/bin/env bash
# Boilerplate: MySQL 8 in Docker with persistent volume
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with sudo (docker group), not as root."; exit 1; }

# --- edit these ---
MYSQL_ROOT_PASSWORD="change_me_root"
MYSQL_DATABASE="app_db"
MYSQL_USER="app_user"
MYSQL_PASSWORD="change_me_password"
DATA_DIR="/opt/mysql/data"
CONTAINER_NAME="mysql"

sudo mkdir -p "${DATA_DIR}"
sudo chown -R "${USER}:${USER}" "${DATA_DIR}" 2>/dev/null || sudo chown -R 999:999 "${DATA_DIR}"

docker rm -f "${CONTAINER_NAME}" 2>/dev/null || true
docker pull mysql:8.0
docker run -d \
  --name "${CONTAINER_NAME}" \
  --restart unless-stopped \
  -e MYSQL_ROOT_PASSWORD="${MYSQL_ROOT_PASSWORD}" \
  -e MYSQL_DATABASE="${MYSQL_DATABASE}" \
  -e MYSQL_USER="${MYSQL_USER}" \
  -e MYSQL_PASSWORD="${MYSQL_PASSWORD}" \
  -v "${DATA_DIR}:/var/lib/mysql" \
  -p 3306:3306 \
  mysql:8.0 \
  --character-set-server=utf8mb4 \
  --collation-server=utf8mb4_unicode_ci

echo "Waiting for MySQL..."
for _ in {1..60}; do
  docker exec "${CONTAINER_NAME}" mysqladmin ping -h localhost -u root -p"${MYSQL_ROOT_PASSWORD}" --silent && break
  sleep 2
done
