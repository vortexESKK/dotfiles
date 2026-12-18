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
    xdg-desktop-portal-hyprland imagemagick ffmpeg gettext gcc make
    base-devel tk hyfetch macchina pfetch-rs obs-studio unrar zip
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
echo "========== PREPARANDO INSTALAÇÃO =========="

echo
echo "========== INSTALANDO DEPENDÊNCIAS OFICIAIS =========="

for package in "${OFFICIAL[@]}"; do
    if ! pacman -Si "$package" >/dev/null 2>&1; then
        echo "[NÃO ENCONTRADO] $package"
        MISSING+=("$package")
    fi
done

if ((${#MISSING[@]} == 0)); then
    echo
    echo "========== INSTALANDO PACOTES EM UMA TRANSAÇÃO =========="
    if sudo pacman -Syu --needed "${OFFICIAL[@]}"; then
        INSTALLED=("${OFFICIAL[@]}")
        echo "[OK] Dependências instaladas."
    else
        echo "[FALHA] A transação de instalação falhou."
        FAILED=("${OFFICIAL[@]}")
    fi
fi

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

echo
echo "========== OH MY POSH =========="
mkdir -p "$HOME/.local/bin"
OMP_INSTALLER="$(mktemp)"
if ! curl -fsSL https://ohmyposh.dev/install.sh -o "$OMP_INSTALLER"; then
    rm -f "$OMP_INSTALLER"
    echo "[ERRO] Falha ao baixar Oh My Posh."
    exit 1
fi
if ! bash "$OMP_INSTALLER" -d "$HOME/.local/bin" ||
   [[ ! -x "$HOME/.local/bin/oh-my-posh" ]]; then
    rm -f "$OMP_INSTALLER"
    echo "[ERRO] Falha ao instalar Oh My Posh."
    exit 1
fi
rm -f "$OMP_INSTALLER"
echo "[OK] Oh My Posh instalado."

echo "Instalador finalizado."
