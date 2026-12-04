#!/usr/bin/env bash

LOG="$HOME/.cache/awww-startup.log"
mkdir -p "$(dirname "$LOG")"
exec >> "$LOG" 2>&1

echo "===== awww startup: $(date) ====="

if ! awww query >/dev/null 2>&1; then
    echo "Iniciando awww-daemon..."
    nohup awww-daemon >/dev/null 2>&1 &
fi

for i in $(seq 1 40); do
    if awww query >/dev/null 2>&1; then
        echo "awww-daemon está respondendo."
        sleep 1
        if [[ -x "$HOME/.local/bin/restore-wallpaper.sh" ]]; then
            "$HOME/.local/bin/restore-wallpaper.sh"
        fi
        exit 0
    fi
    sleep 0.5
done

echo "ERRO: awww-daemon não respondeu."
exit 1
