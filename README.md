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

The repository includes a backup-aware restoration script for Arch Linux.

### Restore the desktop

```bash
./setup.sh --dry-run
./setup.sh --apply
```

The default mode is a simulation. Applying the setup restores tracked
configuration files, creates backups before replacing existing files,
installs desktop dependencies and prepares the wallpaper environment.

### CachyOS kernels and GRUB

The setup also calls `install-cachyos.sh` in apply mode. This script:

- Configures the official CachyOS repository when it is not already available.
- Installs `linux-cachyos` and `linux-cachyos-lts`.
- Installs the matching headers for both kernels.
- Regenerates initramfs.
- Sets the normal CachyOS kernel as the top-level GRUB entry.
- Disables generated EFI BootNext menu entries while preserving
  **UEFI Firmware Settings**.

The CachyOS repository installer is displayed for inspection and requires
explicit confirmation. GRUB configuration is backed up before modification.
The script does not run `grub-install` and does not delete UEFI NVRAM entries.

To preview only the kernel and GRUB stage:

```bash
./install-cachyos.sh --dry-run
```

To apply it separately:

```bash
./install-cachyos.sh --apply
```

This bootloader configuration requires an existing UEFI installation with
GRUB and a mounted EFI System Partition. It intentionally aborts rather than
guessing a disk, mount point or bootloader installation procedure.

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
