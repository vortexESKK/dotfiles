#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
WALLPAPER="${1:-}"
CONFIG="$SCRIPT_DIR/config.json"

[[ -f "$WALLPAPER" ]] || {
    echo "Wallpaper inválido: $WALLPAPER"
    exit 1
}

WALLPAPER_DIR="$(jq -r '.wallpaper_path' "$CONFIG" | envsubst)"
CACHE_DIR="$(jq -r '.cache_path' "$CONFIG" | envsubst)"
WALLPAPER_DIR="${WALLPAPER_DIR%/}"
CACHE_DIR="${CACHE_DIR%/}"

case "$WALLPAPER" in
    "$WALLPAPER_DIR"/*) RELATIVE="${WALLPAPER#"$WALLPAPER_DIR"/}" ;;
    *) echo "Wallpaper fora da pasta configurada."; exit 1 ;;
esac

CURRENT="$CACHE_DIR/.current"
PREVIEW="$CACHE_DIR/$RELATIVE.jpg"
EXTENSION="${WALLPAPER##*.}"
EXTENSION="${EXTENSION,,}"

mkdir -p "$CACHE_DIR"
printf '%s\n' "$WALLPAPER" > "$CURRENT"

case "$EXTENSION" in
    gif|mp4|webm|mkv|mov|avi)
        if [[ ! -s "$PREVIEW" ]]; then
            mkdir -p "$(dirname "$PREVIEW")"
            ffmpeg -y -hide_banner -loglevel error \
                -i "$WALLPAPER" -frames:v 1 \
                -vf "scale=1000:1000:force_original_aspect_ratio=decrease" \
                -q:v 3 "$PREVIEW"
        fi

        systemctl --user restart mpvpaper.service
        PREVIEW="$PREVIEW"
        ;;
    *)
        systemctl --user stop mpvpaper.service 2>/dev/null || true
        systemctl --user start awww.service
        awww img "$WALLPAPER" -t grow --transition-duration 1
        PREVIEW="$WALLPAPER"
        ;;
esac

matugen image "$PREVIEW" -m dark
python3 "$HOME/.local/bin/saturate-fastfetch.py"
echo "Wallpaper aplicado: $WALLPAPER"
