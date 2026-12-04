#!/usr/bin/env python3
import json
import os
from pathlib import Path

home = Path.home()
cache = home / ".cache/matugen"
palette_file = cache / "ohmyposh.palette"
theme_file = home / ".config/oh-my-posh/theme.omp.json"

palette = {}
for line in palette_file.read_text().splitlines():
    if "=" in line:
        key, value = line.split("=", 1)
        palette[key.strip()] = value.strip()

theme = json.loads(theme_file.read_text())
theme["palette"] = palette

tmp = theme_file.with_suffix(".tmp")
tmp.write_text(json.dumps(theme, indent=2, ensure_ascii=False) + "\n")
os.replace(tmp, theme_file)

# Notificar cada sessão Zsh aberta
sent = 0
for fifo in cache.glob("omp-refresh-*"):
    if not fifo.is_fifo():
        continue
    try:
        fd = os.open(fifo, os.O_WRONLY | os.O_NONBLOCK)
        try:
            os.write(fd, b"refresh\n")
            sent += 1
        finally:
            os.close(fd)
    except OSError:
        pass

print(f"Paleta atualizada. Terminais notificados: {sent}")
