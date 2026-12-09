#!/usr/bin/env bash
set -u

APPLY=0

for arg in "$@"; do
    case "$arg" in
        --apply) APPLY=1 ;;
        --dry-run) APPLY=0 ;;
        *)
            echo "[ERRO] Opção desconhecida: $arg"
            exit 1
            ;;
    esac
done

if [[ ! -f /etc/arch-release ]]; then
    echo "[ERRO] Este instalador requer Arch Linux ou derivado."
    exit 1
fi

if [[ "$EUID" -eq 0 ]]; then
    echo "[ERRO] Execute como usuário normal, sem sudo."
    exit 1
fi

for cmd in pacman sudo; do
    command -v "$cmd" >/dev/null || {
        echo "[ERRO] Comando ausente: $cmd"
        exit 1
    }
done

OFFICIAL=(
    hyprland hyprlock quickshell waybar rofi kitty zsh fastfetch
    matugen brightnessctl playerctl grim slurp wl-clipboard libnotify
    jq python socat procps-ng findutils git curl unzip btop cava
    ttf-jetbrains-mono-nerd ttf-roboto pipewire pipewire-audio
    pipewire-pulse wireplumber polkit polkit-kde-agent dolphin firefox
    xdg-desktop-portal xdg-desktop-portal-gtk
    xdg-desktop-portal-hyprland imagemagick ffmpeg gettext pamixer
)

MISSING=()
FAILED=()
INSTALLED=()

echo "========== DEPENDÊNCIAS OFICIAIS =========="
printf '  - %s\n' "${OFFICIAL[@]}"
echo "NetworkManager e wpa_supplicant serão tratados separadamente."
echo "AUR: desativado; nenhum pacote será compilado."

if (( ! APPLY )); then
    echo
    echo "[SIMULAÇÃO] Nenhuma alteração realizada."
    echo "Para instalar: ./install-deps.sh --apply"
    exit 0
fi

echo
echo "========== ATUALIZANDO SISTEMA E INSTALANDO REDE =========="
if ! sudo pacman -Syu --needed networkmanager wpa_supplicant; then
    echo "[ERRO] Falha ao atualizar o sistema ou instalar os pacotes de rede."
    exit 1
fi

echo
echo "========== INSTALANDO DEPENDÊNCIAS OFICIAIS =========="

for package in "${OFFICIAL[@]}"; do
    if ! pacman -Si "$package" >/dev/null 2>&1; then
        echo "[NÃO ENCONTRADO] $package"
        MISSING+=("$package")
        continue
    fi

    echo
    echo "===== $package ====="
    if sudo pacman -S --needed "$package"; then
        INSTALLED+=("$package")
        echo "[OK] $package"
    else
        echo "[FALHA] $package — continuando."
        FAILED+=("$package")
    fi
done

echo
echo "========== RESUMO =========="
echo "Instalados: ${#INSTALLED[@]}"
echo "Não encontrados: ${#MISSING[@]}"
echo "Falharam: ${#FAILED[@]}"
echo "AUR: não utilizado."

if ((${#MISSING[@]})); then
    printf '[NÃO ENCONTRADO] %s\n' "${MISSING[@]}"
fi

if ((${#FAILED[@]})); then
    printf '[FALHOU] %s\n' "${FAILED[@]}"
fi

echo
if ((${#MISSING[@]} || ${#FAILED[@]})); then
    echo "[ERRO] Dependências incompletas; interrompendo o setup."
    exit 1
fi

echo "Instalador finalizado."
