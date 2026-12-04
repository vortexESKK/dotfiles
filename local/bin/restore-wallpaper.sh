#!/usr/bin/env bash
set -euo pipefail

Q="$HOME/.config/quickshell/hyprquickpaper"
CACHE="$HOME/.cache/quickshell/hyprquickpaper"
CURRENT="$CACHE/.current"
SET="$Q/set-wallpaper.sh"
LOG="$HOME/.cache/wallpaper-restore.log"

mkdir -p "$CACHE" "$(dirname "$LOG")"

exec >> "$LOG" 2>&1

echo "===== Restauração: $(date) ====="
sleep 4

if [[ ! -s "$CURRENT" ]]; then
    echo "Arquivo .current inexistente ou vazio."
    exit 1
fi

WALLPAPER="$(cat "$CURRENT")"
WALLPAPER="${WALLPAPER%$'\n'}"

if [[ ! -f "$WALLPAPER" ]]; then
    echo "Wallpaper salvo não encontrado: $WALLPAPER"
    exit 1
fi

case "${WALLPAPER##*.}" in
    jpg|jpeg|png|webp|bmp|JPG|JPEG|PNG|WEBP|BMP)
        if ! pgrep -x awww-daemon >/dev/null; then
            awww-daemon &
            for i in {1..30}; do
                awww query >/dev/null 2>&1 && break
                sleep 0.3
            done
        fi
        ;;
esac

"$SET" "$WALLPAPER"
echo "Wallpaper restaurado: $WALLPAPER"
