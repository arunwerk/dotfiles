#!/usr/bin/env bash

# Makes sure to not continue the script when a command fails or any typos present.
set -euo pipefail

core_pkgs=(hyprland ghostty waybar mako wofi thunar firefox neovim tree-sitter-cli hyprpaper nvidia-open tmux otf-font-awesome ttf-jetbrains-mono-nerd stow starship ly bluez bluez-utils openssh brightnessctl nodejs npm)
audio_pkgs=(pipewire pipewire-jack pipewire-pulse wireplumber pavucontrol)
sys_pkgs=(hyprpolkitagent xdg-desktop-portal-hyprland xdg-desktop-portal-gtk wl-clipboard)
tkits_pkgs=(qt5-wayland qt6-wayland noto-fonts)
base_pkgs=(base base-devel linux linux-firmware vim git networkmanager man-db grub efibootmgr)

# Install paru
if ! command -v paru &>/dev/null; then
	git clone https://aur.archlinux.org/paru.git /tmp/paru
	(cd /tmp/paru && makepkg -si --noconfirm)
	rm -rf /tmp/paru
	cd -
fi

aur_pkgs=(helium-browser-bin)

sudo pacman -Syu --needed "${core_pkgs[@]}" "${audio_pkgs[@]}" "${sys_pkgs[@]}" "${tkits_pkgs[@]}" "${base_pkgs[@]}"
paru -S --needed --noconfirm "${aur_pkgs[@]}"
