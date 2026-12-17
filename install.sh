#!/usr/bin/env bash
# Personal dev container setup. VS Code runs this automatically when it creates or rebuilds a dev container
# (dotfiles.installCommand = "install.sh"). Safe to run repeatedly.
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SUDO=""; [ "$(id -u)" -ne 0 ] && SUDO="sudo"

# 1. Install fish, unless the container image already has it.
if ! command -v fish >/dev/null 2>&1; then
  $SUDO apt-get update -qq
  $SUDO env DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends fish
fi

# 2. Link the fish config from this repo.
mkdir -p "$HOME/.config/fish"
ln -sf "$DIR/.config/fish/config.fish" "$HOME/.config/fish/config.fish"

echo "dotfiles: fish $(fish --version | awk '{print $NF}') ready"
