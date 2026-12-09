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

if [[ ! -s "$CURRENT" ]]; then
    echo "Arquivo .current inexistente ou vazio."
    exit 0
fi

IFS= read -r WALLPAPER < "$CURRENT" || true

if [[ ! -f "$WALLPAPER" ]]; then
    echo "Wallpaper salvo não encontrado: $WALLPAPER"
    exit 1
fi

case "${WALLPAPER##*.}" in
    jpg|jpeg|png|webp|bmp|JPG|JPEG|PNG|WEBP|BMP)
        READY=0
        for i in {1..50}; do
            if awww query >/dev/null 2>&1; then
                READY=1
                break
            fi
            sleep 0.1
        done
        if (( ! READY )); then
            echo "awww.service não ficou pronto; restauração cancelada."
            exit 1
        fi
        ;;
esac

"$SET" "$WALLPAPER"
echo "Wallpaper restaurado: $WALLPAPER"
