#!/usr/bin/env bash
# Boilerplate: GitLab Runner on Ubuntu (official repo)
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user with sudo, not as root."; exit 1; }

curl -L "https://packages.gitlab.com/install/repositories/runner/gitlab-runner/script.deb.sh" | sudo bash
sudo apt-get install -y gitlab-runner
gitlab-runner --version
# sudo gitlab-runner register
