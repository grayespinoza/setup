#!/bin/bash -eu

usage() {
  echo "usage: $0 <destination>" >&2
  exit 2
}

[[ $# -eq 1 ]] || usage

DEST=$1

if [[ -d "$DEST/.dotfiles/.git" ]]; then
  ln -s "$DEST/.dotfiles/.bashrc" ~/
  ln -s "$DEST/.dotfiles/.gitconfig" ~/

  ln -s "$DEST/.dotfiles/.config/"* ~/.config/

  mkdir -p "$DEST/.dotfiles/.config/mpd/playlists"
  mkdir -p "$DEST/.dotfiles/.config/rmpc/cache"
  mkdir -p "$DEST/.dotfiles/.config/rmpc/lyrics"
else
  echo "$DEST/.dotfiles does not exist."
fi
