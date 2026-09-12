#!/usr/bin/env bash
# Boilerplate: Ruby via rbenv (per-user; run as deploy user)
set -euo pipefail

[[ "${EUID}" -eq 0 ]] && { echo "Run as a normal user, not root."; exit 1; }

sudo apt-get update -y
sudo apt-get install -y git curl libssl-dev libreadline-dev zlib1g-dev \
  build-essential libyaml-dev libreadline-dev libncurses5-dev libffi-dev libgdbm-dev

git clone https://github.com/rbenv/rbenv.git ~/.rbenv
cd ~/.rbenv && src/configure && make -C src
echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc
echo 'eval "$(rbenv init - bash)"' >> ~/.bashrc
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init - bash)"

git clone https://github.com/rbenv/ruby-build.git ~/.rbenv/plugins/ruby-build
# rbenv install 3.3.0 && rbenv global 3.3.0
echo "Edit this script to pick a Ruby version, then: rbenv install <ver> && rbenv global <ver>"
