#!/usr/bin/env bash
# Boilerplate: Prometheus via Docker (single host)
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with docker access, not as root."; exit 1; }

CONFIG_DIR="${HOME}/prometheus-config"
mkdir -p "${CONFIG_DIR}"
[[ -f "${CONFIG_DIR}/prometheus.yml" ]] || cat > "${CONFIG_DIR}/prometheus.yml" <<'YAML'
global:
  scrape_interval: 15s
scrape_configs:
  - job_name: prometheus
    static_configs:
      - targets: ["localhost:9090"]
YAML

docker rm -f prometheus 2>/dev/null || true
docker pull prom/prometheus:latest
docker run -d \
  --name prometheus \
  --restart unless-stopped \
  -p 9090:9090 \
  -v "${CONFIG_DIR}/prometheus.yml:/etc/prometheus/prometheus.yml:ro" \
  prom/prometheus:latest
