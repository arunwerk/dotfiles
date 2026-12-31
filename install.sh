#!/usr/bin/env bash

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "================================"
echo "      Dotfiles Installation"
echo "================================"

# Check dependencies
if ! command -v stow &>/dev/null; then
    echo "Error: GNU Stow is not installed!"
    exit 1
fi

# Initialize Git submodules
echo "[1/4] Initializing submodules..."
git -C "$DOTFILES_DIR" submodule update --init --recursive

# Stow dotfiles packages
echo "[2/4] Stowing dotfiles..."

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

# Optional battery service installation
echo "[3/4] Battery charging limit service"
read -rp "Do you want to install the 80% battery limit service? [y/N]: " install_battery

if [[ "$install_battery" =~ ^[Yy]$ ]]; then
    echo " -> Installing battery service..."

    sudo stow -d "$DOTFILES_DIR" -t / system

    sudo systemctl daemon-reload
    sudo systemctl enable --now battery-limit.service

    echo " -> Battery limit service installed successfully!"
else
    echo " -> Skipping battery service."
fi

# Installation complete
echo "[4/4] Installation complete!"
echo "Your dotfiles are ready."
