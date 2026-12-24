#!/bin/bash -eu

usage() {
  echo "usage: $0 <destination>" >&2
  exit 2
}

[[ $# -eq 1 ]] || usage

DEST=$1

if [[ -d "$DEST/quadlets/.git" ]]; then
  ln -s "$DEST/quadlets/"* ~/.config/containers/systemd/

  mkdir -p "$DEST/quadlets/mitra"
else
  echo "$DEST/quadlets does not exist."
fi

systemctl --user daemon-reload
