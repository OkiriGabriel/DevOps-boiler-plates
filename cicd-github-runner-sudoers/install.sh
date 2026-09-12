#!/usr/bin/env bash
# Boilerplate: passwordless sudo for CI user (docker + nginx) — adjust username
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with sudo, not as root."; exit 1; }

CI_USER="${SUDO_USER:-$USER}"
FILE="/etc/sudoers.d/github-runner-${CI_USER}"

sudo tee "${FILE}" >/dev/null <<EOF
# GitHub Actions / deploy user — tighten host-specific rules in production
${CI_USER} ALL=(ALL) NOPASSWD: /usr/bin/docker, /usr/bin/docker-compose, /usr/local/bin/docker-compose
${CI_USER} ALL=(ALL) NOPASSWD: /bin/systemctl reload nginx, /bin/systemctl restart nginx, /bin/systemctl start nginx, /bin/systemctl stop nginx, /bin/systemctl status nginx
EOF
sudo chmod 0440 "${FILE}"
sudo visudo -cf "${FILE}"
