#!/bin/bash -eu

usage() {
  echo "usage: $0 <destination>" >&2
  exit 2
}

[[ $# -eq 1 ]] || usage

DEST=$1

sudo pacman -Syu --noconfirm

sudo pacman -S --noconfirm mpd wildmidi timidity++ rmpc python-mutagen yt-dlp

mkdir -p ~/Music

if [[ -d "$DEST/.dotfiles/.git" ]]; then
  mkdir -p "$DEST/.dotfiles/.config/mpd/playlists"
  mkdir -p "$DEST/.dotfiles/.config/rmpc/cache"
  mkdir -p "$DEST/.dotfiles/.config/rmpc/lyrics"
else
  echo "$DEST/.dotfiles does not exist."
fi

if [[ -d "$DEST/lyricsfiles/.git" ]]; then
  ln -s "$DEST/lyricsfiles/"* ~/.config/rmpc/lyrics/
else
  echo "$DEST/lyricsfiles does not exist."
fi
