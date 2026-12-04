#!/usr/bin/env bash
if ! pgrep -u "$UID" -f '[i]nfinite_desktop_core.py' >/dev/null; then
    nohup python3 "$HOME/scripts/infinite_desktop_core.py" 1.6 \
        >> /tmp/infinite-desktop.log 2>&1 &
fi
