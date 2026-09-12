#!/usr/bin/env bash
# Boilerplate: Apache Kafka (KRaft) via Docker Compose — see docker-compose.yml
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with docker access, not as root."; exit 1; }

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "${DIR}"
docker compose up -d
echo "Broker at localhost:9092 — set KAFKA_ADVERTISED_LISTENERS for external clients."
