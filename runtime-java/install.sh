#!/usr/bin/env bash
# Boilerplate: OpenJDK 17 (Ubuntu/Debian)
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with sudo, not as root."; exit 1; }

sudo apt-get update -y
sudo apt-get install -y openjdk-17-jdk
java -version
