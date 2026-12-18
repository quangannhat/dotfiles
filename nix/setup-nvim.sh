#!/usr/bin/env bash
set -euo pipefail

target="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
mkdir -p "$(dirname "$target")"
if [[ -e "$target" || -L "$target" ]]; then
  echo "Neovim configuration already exists at $target; refusing to overwrite." >&2
  exit 1
fi
git clone --branch april_2026 --single-branch https://github.com/quangannhat/nvim.git "$target"
git -C "$target" checkout 362680eacff1e86faf73598fd19ba506b8fc90f7
