#!/usr/bin/env bash
set -euo pipefail

src="$HOME/org/config/orgstar"
dest="$HOME/.dotfiles/orgstar"

mkdir -p "$dest"
cp -R "$src/." "$dest/"
