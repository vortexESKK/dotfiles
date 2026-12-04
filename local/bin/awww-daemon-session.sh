#!/usr/bin/env bash
set -euo pipefail

RUNTIME="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
DISPLAY_NAME="${WAYLAND_DISPLAY:-}"

for i in $(seq 1 120); do
    if [[ -n "$DISPLAY_NAME" && -S "$RUNTIME/$DISPLAY_NAME" ]]; then
        break
    fi

    DISPLAY_NAME="$(find "$RUNTIME" -maxdepth 1 -type s -name 'wayland-*' -printf '%f\n' 2>/dev/null | head -n 1)"

    if [[ -n "$DISPLAY_NAME" ]]; then
        break
    fi

    sleep 0.5
done

if [[ -z "$DISPLAY_NAME" || ! -S "$RUNTIME/$DISPLAY_NAME" ]]; then
    echo "Não encontrei o socket Wayland."
    exit 1
fi

printf 'WAYLAND_DISPLAY=%s\n' "$DISPLAY_NAME" > "$RUNTIME/awww-session.env"
export WAYLAND_DISPLAY="$DISPLAY_NAME"
export XDG_RUNTIME_DIR="$RUNTIME"

exec /usr/bin/awww-daemon
