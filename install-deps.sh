#!/usr/bin/env bash
set -Eeuo pipefail

APPLY=0
INSTALL_AUR=0

for arg in "$@"; do
    case "$arg" in
        --apply) APPLY=1 ;;
        --aur) INSTALL_AUR=1 ;;
        --help)
            echo "Uso: ./install-deps.sh [--apply] [--aur]"
            echo "  padrão: simulação"
            echo "  --apply: instala dependências oficiais"
            echo "  --aur: inclui mpvpaper via makepkg"
            exit 0
            ;;
        *) echo "Opção desconhecida: $arg"; exit 1 ;;
    esac
done

if [[ ! -f /etc/arch-release ]]; then
    echo "ERRO: este instalador requer Arch Linux ou derivado."
    exit 1
fi

if [[ "$EUID" -eq 0 ]]; then
    echo "Execute como usuário normal, sem sudo."
    exit 1
fi

OFFICIAL=(
    hyprland
    hyprlock
    quickshell
    waybar
    rofi
    dunst
    kitty
    zsh
    fastfetch
    matugen
    awww
    brightnessctl
    playerctl
    grim
    slurp
    wl-clipboard
    libnotify
    jq
    python
    socat
    procps-ng
    findutils
    git
    curl
    unzip
    btop
    cava
    ttf-jetbrains-mono-nerd
    ttf-roboto
    pipewire
    pipewire-audio
    pipewire-pulse
    wireplumber
    polkit
    polkit-kde-agent
    dolphin
    firefox
    xdg-desktop-portal
    xdg-desktop-portal-gtk
    xdg-desktop-portal-hyprland
)
AUR_PACKAGES=(mpvpaper)

AVAILABLE=()
MISSING=()

echo "===== DEPENDÊNCIAS OFICIAIS ====="

for package in "${OFFICIAL[@]}"; do
    if pacman -Si "$package" &>/dev/null; then
        AVAILABLE+=("$package")
        printf ' [OK] %s\n' "$package"
    else
        MISSING+=("$package")
        printf ' [NÃO ENCONTRADO] %s\n' "$package"
    fi
done

echo
echo "===== AUR ====="
printf ' %s\n' "${AUR_PACKAGES[@]}"

if ((${#MISSING[@]})); then
    echo
    echo "ATENÇÃO: alguns pacotes não foram encontrados nos repositórios."
    echo "Revise os nomes antes de prosseguir."
    exit 1
fi

echo
echo "Pacotes oficiais: ${#AVAILABLE[@]}"

if ((INSTALL_AUR)); then
    echo "Pacotes AUR: ${#AUR_PACKAGES[@]}"
else
    echo "AUR: não será instalado."
fi

if ((!APPLY)); then
    echo
    echo "SIMULAÇÃO concluída. Use --apply para instalar."
    exit 0
fi

sudo pacman -S --needed "${AVAILABLE[@]}"

if ((INSTALL_AUR)); then
    sudo pacman -S --needed base-devel git

    BUILD_DIR="$(mktemp -d)"
    trap 'rm -rf "$BUILD_DIR"' EXIT

    for package in "${AUR_PACKAGES[@]}"; do
        echo
        echo "===== AUR: $package ====="

        git clone "https://aur.archlinux.org/${package}.git" \
            "$BUILD_DIR/$package"

        (
            cd "$BUILD_DIR/$package"
            makepkg -si --needed
        )
    done
fi

echo
echo "Instalação concluída."
echo "Nenhum serviço de wallpaper foi ativado."
