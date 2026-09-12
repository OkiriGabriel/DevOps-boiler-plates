#!/usr/bin/env bash
# Boilerplate: Loki + Promtail via Docker Compose — minimal starter
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with docker access, not as root."; exit 1; }

STACK_DIR="${HOME}/loki-stack"
mkdir -p "${STACK_DIR}"
cd "${STACK_DIR}"

cat > docker-compose.yml <<'YAML'
services:
  loki:
    image: grafana/loki:2.9.0
    ports:
      - "3100:3100"
    command: -config.file=/etc/loki/local-config.yaml
  promtail:
    image: grafana/promtail:2.9.0
    volumes:
      - /var/log:/var/log:ro
      - ./promtail-config.yml:/etc/promtail/config.yml:ro
    command: -config.file=/etc/promtail/config.yml
    depends_on:
      - loki
YAML

cat > promtail-config.yml <<'YAML'
server:
  http_listen_port: 9080
clients:
  - url: http://loki:3100/loki/api/v1/push
positions:
  filename: /tmp/positions.yaml
scrape_configs:
  - job_name: syslog
    static_configs:
      - targets: [localhost]
        labels:
          job: varlogs
          __path__: /var/log/*.log
YAML

docker compose up -d
echo "Loki on :3100 — wire Grafana datasource to http://loki:3100 (same Docker network)."
