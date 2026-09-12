#!/usr/bin/env bash
# Boilerplate: Grafana via Docker
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with docker access, not as root."; exit 1; }

DATA_DIR="${HOME}/grafana-data"
mkdir -p "${DATA_DIR}"

docker rm -f grafana 2>/dev/null || true
docker pull grafana/grafana:latest
docker run -d \
  --name grafana \
  --restart unless-stopped \
  -p 3000:3000 \
  -e GF_SECURITY_ADMIN_PASSWORD=change_me_admin \
  -v "${DATA_DIR}:/var/lib/grafana" \
  grafana/grafana:latest
echo "Open http://localhost:3000 (admin / change_me_admin) — change password immediately."
