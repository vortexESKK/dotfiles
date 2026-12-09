#!/usr/bin/env bash
set -Eeuo pipefail

MODE=dry-run
PACKAGES=(
    linux-cachyos
    linux-cachyos-headers
    linux-cachyos-lts
    linux-cachyos-lts-headers
)

for arg in "$@"; do
    case "$arg" in
        --dry-run) MODE=dry-run ;;
        --apply) MODE=apply ;;
        --help|-h)
            echo "Uso: ./install-cachyos.sh [--dry-run|--apply]"
            exit 0
            ;;
        *)
            echo "Argumento inválido: $arg"
            exit 2
            ;;
    esac
done

fail() {
    echo "[ERRO] $*" >&2
    exit 1
}

[[ "$EUID" -ne 0 ]] || fail "Execute como usuário normal, sem sudo."
[[ -f /etc/arch-release ]] || fail "Este script requer Arch Linux ou derivado."
[[ "$(uname -m)" == x86_64 ]] || fail "Somente sistemas x86_64 são suportados."

for cmd in pacman sudo curl tar find mkinitcpio; do
    command -v "$cmd" >/dev/null || fail "Comando ausente: $cmd"
done

echo "========== CACHYOS KERNEL SETUP =========="
echo "Modo: $MODE"
echo "Arquitetura: $(uname -m)"
echo "O GRUB será configurado pelo setup.sh após a instalação dos kernels."
echo "Este script não altera o GRUB nem entradas da NVRAM UEFI."
echo

if [[ "$MODE" == dry-run ]]; then
    if pacman -Si linux-cachyos >/dev/null 2>&1; then
        echo "[OK] Repositório CachyOS já disponível."
    else
        echo "[AÇÃO] Será necessário configurar o repositório oficial CachyOS."
    fi
    echo "[SIMULAÇÃO] Nenhuma alteração realizada."
    echo "Para aplicar: ./install-cachyos.sh --apply"
    exit 0
fi

if ! pacman -Si linux-cachyos >/dev/null 2>&1; then
    echo "O repositório CachyOS ainda não está configurado."
    echo "Será baixado o instalador oficial de:"
    echo "https://mirror.cachyos.org/cachyos-repo.tar.xz"
    echo
    read -r -p "Continuar e inspecionar o instalador oficial? [s/N] " answer
    [[ "$answer" =~ ^[sS]$ ]] || fail "Operação cancelada."

    WORK="$(mktemp -d)"
    trap 'rm -rf "$WORK"' EXIT

    curl -fL https://mirror.cachyos.org/cachyos-repo.tar.xz \
        -o "$WORK/cachyos-repo.tar.xz"
    tar -xf "$WORK/cachyos-repo.tar.xz" -C "$WORK"

    REPO_SCRIPT="$(find "$WORK" -type f -name cachyos-repo.sh -print -quit)"
    [[ -n "$REPO_SCRIPT" ]] || fail "Instalador oficial não encontrado no arquivo."

    echo
    echo "========== INSPEÇÃO DO INSTALADOR OFICIAL =========="
    sed -n '1,260p' "$REPO_SCRIPT"
    echo
    echo "A documentação oficial informa que este instalador configura"
    echo "os repositórios, chaves e mirrors, e pode instalar o Pacman CachyOS."
    read -r -p "Você revisou o conteúdo e autoriza executá-lo? [s/N] " answer
    [[ "$answer" =~ ^[sS]$ ]] || fail "Instalação do repositório cancelada."

    (
        cd "$(dirname "$REPO_SCRIPT")"
        sudo bash ./cachyos-repo.sh
    )
fi

echo
echo "========== INSTALANDO KERNELS =========="
sudo pacman -Syu --needed "${PACKAGES[@]}"

echo
echo "========== VERIFICANDO IMAGENS =========="
sudo test -s /boot/vmlinuz-linux-cachyos ||
    fail "Imagem /boot/vmlinuz-linux-cachyos não encontrada."
sudo test -s /boot/vmlinuz-linux-cachyos-lts ||
    fail "Imagem /boot/vmlinuz-linux-cachyos-lts não encontrada."

echo
echo "========== GERANDO INITRAMFS =========="
sudo mkinitcpio -P

echo
echo
echo "[INFO] Kernels instalados. Configuração do GRUB não foi alterada."
echo "[INFO] Configure o menu de inicialização separadamente."

echo "========== RESULTADO =========="
echo "[OK] Kernels CachyOS normal e LTS instalados."
echo "[OK] Headers dos dois kernels instalados."
echo "[OK] Initramfs regenerado."
echo "[INFO] GRUB não foi modificado."
echo "[INFO] Nenhuma entrada NVRAM foi alterada."
echo
echo "Reinicie e confira o menu de inicialização."
