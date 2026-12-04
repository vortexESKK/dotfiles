#!/usr/bin/env bash
set -euo pipefail

DIR="$HOME/Pictures/Screenshots"
mkdir -p "$DIR"

GEOMETRY="$(slurp)" || exit 0
[ -n "$GEOMETRY" ] || exit 0

FILE="$DIR/screenshot_$(date +%Y-%m-%d_%H-%M-%S).png"

grim -g "$GEOMETRY" - | tee "$FILE" | wl-copy --type image/png

notify-send "Screenshot salva" "$FILE"
