# Linux Dotfiles

Personal Linux desktop configuration focused on Hyprland, customization, automation and reproducibility.

Repository: https://github.com/vortexESKK/dotfiles

## Overview

This repository stores my personal Linux desktop configuration, scripts and user services. It is intended to help restore my environment after reinstalling Linux.

Primarily designed for Arch Linux and Arch-based distributions.

## What's included

- **Hyprland:** compositor configuration, keybindings, window rules and helper scripts.
- **Quickshell:** desktop shell configuration and widgets.
- **HyprQuickPaper:** wallpaper integration.
- **Waybar:** status bar configuration.
- **Rofi:** application launcher and menus.
- **Kitty:** terminal configuration.
- **Zsh:** shell configuration (`.zshrc` and `.zshenv`).
- **Oh My Posh:** shell prompt and theme.
- **Matugen:** dynamic color generation and theme hooks.
- **Fastfetch / HyFetch:** system information configuration.
- **Cava / btop:** terminal utilities.
- **GTK:** application appearance configuration.
- **Systemd user services:** user-level automation.
- **Scripts:** wallpaper tools and Hyprland helpers.

## Dependencies

Not every component is mandatory. Install only what is needed for the features you intend to use.

### Core
- Hyprland
- Quickshell
- Zsh
- Git
- Kitty

### Desktop and appearance
- Waybar
- Rofi
- Dunst (if using its configuration)
- Matugen
- Oh My Posh
- GTK
- Fastfetch

### Utilities
- jq
- Python 3
- hyprpicker
- cliphist
- cava
- btop
- brightnessctl
- playerctl
- awww
- mpvpaper

Some tools may require additional dependencies. Package names and availability vary by distribution. On Arch-based systems, check official repositories and the AUR where appropriate.

## Repository structure

- `config/`: application and desktop configurations.
- `home/`: shell configuration files.
- `local/bin/`: user executable scripts.
- `scripts/`: standalone scripts and automation.

The repository contents are the source of truth. Inspect the actual files because components may change over time.

## Installation and restoration

There is no universal installation script. Restore the configuration carefully:

1. Identify the Linux distribution, package manager, GPU and driver.
2. Inspect this repository and determine which components are needed.
3. Check which dependencies are already installed.
4. Install only missing dependencies.
5. Back up existing configuration files.
6. Restore the required files from `config/` into `~/.config/`.
7. Restore files from `home/` into the home directory, preserving hidden filenames.
8. Copy scripts from `local/bin/` into `~/.local/bin/` and preserve executable permissions.
9. Inspect scripts and systemd user services before running or enabling them.
10. Start a new Hyprland session and test each component.
11. Check logs and fix problems individually.

Do not blindly overwrite existing files or enable every service. Some configurations depend on specific applications, paths, plugins or hardware.

## AI-assisted restoration instructions

If an AI assistant is used to restore this setup on a new installation:

1. Read this README and inspect the repository before suggesting commands.
2. Identify the target distribution and package manager.
3. Inspect the current system and check installed dependencies.
4. Explain commands before asking the user to execute them.
5. Install only missing dependencies.
6. Back up existing files before modifying them.
7. Inspect scripts and service files before executing or enabling them.
8. Preserve the original configuration behavior whenever possible.
9. Adapt paths and package names to the target system.
10. Restore and test components in stages.
11. Do not assume optional applications are installed or required.
12. Do not run blind bulk installations or overwrite the user's existing setup.

The goal is to reproduce the desktop environment as closely as possible while adapting it safely to the new system.

## Disclaimer

These are personal dotfiles, not a universal Linux setup. Compatibility may vary depending on distribution, hardware, drivers and software versions.

Always review scripts and configuration files before using them.

## Detailed restoration map

For the exhaustive file-by-file mapping, expected installation destinations,
known path issues, symlink warnings and AI restoration procedure, read
[docs/AI_RESTORE_MAP.md](docs/AI_RESTORE_MAP.md).

## AI restoration map

See [docs/AI_RESTORE_MAP.md](docs/AI_RESTORE_MAP.md) for the mandatory `vortex` user identity and the exhaustive file-by-file absolute installation paths.
