#!/usr/bin/env bash
# Boilerplate: Certbot with Nginx plugin (Ubuntu/Debian)
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with sudo, not as root."; exit 1; }

sudo apt-get update -y
sudo apt-get install -y certbot python3-certbot-nginx
certbot --version
# sudo certbot --nginx -d example.com -d www.example.com
