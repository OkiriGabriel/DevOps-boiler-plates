#!/usr/bin/env bash
# Boilerplate: SSH hardening hints — DO NOT blind-copy; test with second session open
set -euo pipefail

cat <<'TXT'
Typical /etc/ssh/sshd_config.d/99-hardening.conf (edit manually, then: sudo sshd -t && sudo systemctl reload ssh):

  PermitRootLogin no
  PasswordAuthentication no
  PubkeyAuthentication yes
  AllowUsers yourdeployuser

Keep a second terminal logged in before reloading sshd.
TXT
