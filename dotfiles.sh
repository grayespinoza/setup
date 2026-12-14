#!/bin/bash -eu

usage() {
  echo "usage: $0 <destination>" >&2
  exit 2
}

[[ $# -eq 1 ]] || usage

DEST=$1

sudo pacman -Syu --noconfirm

sudo pacman -S --noconfirm ttf-jetbrains-mono ttf-jetbrains-mono-nerd

if [[ -d "$DEST/.dotfiles/.git" ]]; then
  ln -s "$DEST/.dotfiles/.bashrc" ~/
  ln -s "$DEST/.dotfiles/.gitconfig" ~/

  ln -s "$DEST/.dotfiles/.config/"* ~/.config/
else
  echo "$DEST/.dotfiles does not exist."
fi
