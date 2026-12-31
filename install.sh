#!/usr/bin/env bash

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "================================"
echo "      Dotfiles Installation"
echo "================================"

# Check dependencies
if ! command -v stow &>/dev/null; then
    echo "GNU Stow is not installed!"
    exit 1
fi

# Initialize Git submodules
echo "[1/3] Initializing submodules..."
git -C "$DOTFILES_DIR" submodule update --init --recursive

# Stow all packages
echo "[2/3] Stowing dotfiles..."

packages=(
  bash
  ghostty
  hyprland
  nvim
  scripts
  starship
  tmux
  wallpapers
  waybar
)

for package in "${packages[@]}"; do
    if [[ -d "$DOTFILES_DIR/$package" ]]; then
        echo " -> Stowing $package"
        stow -d "$DOTFILES_DIR" -t "$HOME" "$package"
    else
        echo " -> Skipping $package (not found)"
    fi
done

echo "[3/3] Installation complete!"
echo "Your dotfiles are ready."
