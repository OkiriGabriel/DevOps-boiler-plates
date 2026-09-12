#!/usr/bin/env bash
# Boilerplate: s3cmd (S3-compatible CLI)
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with sudo, not as root."; exit 1; }

sudo apt-get update -y
sudo apt-get install -y s3cmd
s3cmd --version
# s3cmd --configure
