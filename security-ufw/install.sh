#!/usr/bin/env bash
# Boilerplate: UFW — SSH + HTTP/S (review rules before enabling)
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with sudo, not as root."; exit 1; }

sudo apt-get update -y
sudo apt-get install -y ufw
sudo ufw allow OpenSSH
sudo ufw allow 'Nginx Full'
# sudo ufw --force enable
echo "Uncomment 'ufw --force enable' after verifying SSH access in another session."
