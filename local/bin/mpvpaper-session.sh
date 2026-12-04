#!/usr/bin/env bash
set -euo pipefail

RUNTIME="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
ENV_FILE="$RUNTIME/awww-session.env"
CURRENT="$HOME/.cache/quickshell/hyprquickpaper/.current"
IPC="$RUNTIME/mpvpaper-ipc.sock"

for i in $(seq 1 120); do
    if [[ -s "$ENV_FILE" ]]; then
        source "$ENV_FILE"
        export WAYLAND_DISPLAY
        break
    fi
    sleep 0.5
done

[[ -n "${WAYLAND_DISPLAY:-}" ]] || exit 1
[[ -s "$CURRENT" ]] || exit 0

WALLPAPER="$(cat "$CURRENT")"
[[ -f "$WALLPAPER" ]] || exit 0

EXT="${WALLPAPER##*.}"
EXT="${EXT,,}"

case "$EXT" in
    gif|mp4|webm|mkv|mov|avi) ;;
    *) exit 0 ;;
esac

for i in $(seq 1 60); do
    MONITOR="$(awww query 2>/dev/null | sed -n '1s/^: \([^:]*\):.*/\1/p')"
    [[ -n "$MONITOR" ]] && break
    sleep 0.5
done

[[ -n "${MONITOR:-}" ]] || exit 1

rm -f "$IPC"

exec mpvpaper \
    -o "no-audio loop-file=inf input-ipc-server=$IPC" \
    "$MONITOR" "$WALLPAPER"
