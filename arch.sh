#!/bin/bash -eu

sudo pacman -Syu --noconfirm

sudo pacman -S --noconfirm ufw

sudo ufw default deny incoming
sudo ufw default allow outgoing

sudo ufw enable
sudo systemctl enable ufw.service

sudo pacman -S --noconfirm git less base-devel

sudo pacman -S --noconfirm podman podman-compose

sudo pacman -S --noconfirm flatpak

sudo pacman -S --noconfirm neovim foot foot-terminfo yazi

sudo pacman -S --noconfirm keepassxc

flatpak install -y flathub com.github.tchx84.Flatseal io.gitlab.librewolf-community

sudo pacman -S --noconfirm ly

sudo systemctl enable ly@tty1.service
sudo systemctl disable getty@tty1.service
