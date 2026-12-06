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
[[ -d /sys/firmware/efi ]] || fail "Inicialização UEFI não detectada."

for cmd in pacman sudo curl tar findmnt grub-mkconfig mkinitcpio; do
    command -v "$cmd" >/dev/null || fail "Comando ausente: $cmd"
done

[[ -f /etc/default/grub ]] || fail "/etc/default/grub não encontrado."
[[ -x /etc/grub.d/10_linux ]] || fail "Gerador GRUB 10_linux ausente."
[[ -x /etc/grub.d/31_efi_bootnext ]] || fail "Gerador 31_efi_bootnext ausente."
sudo test -d /boot/grub || fail "/boot/grub não existe ou não pode ser acessado."
grep -q 'GRUB_TOP_LEVEL' /etc/grub.d/10_linux ||
    fail "Este GRUB não oferece suporte a GRUB_TOP_LEVEL."
grep -q 'GRUB_DISABLE_BOOTNEXT' /etc/grub.d/31_efi_bootnext ||
    fail "Este GRUB não oferece suporte a GRUB_DISABLE_BOOTNEXT."

ESP=""
for mountpoint in /boot /efi /boot/efi; do
    fstype="$(findmnt -rn -o FSTYPE --mountpoint "$mountpoint" 2>/dev/null || true)"
    if [[ "$fstype" == vfat ]]; then
        ESP="$mountpoint"
        break
    fi
done
[[ -n "$ESP" ]] || fail "Nenhuma partição EFI FAT montada em /boot, /efi ou /boot/efi."

echo "========== CACHYOS KERNEL SETUP =========="
echo "Modo: $MODE"
echo "Arquitetura: $(uname -m)"
echo "Partição EFI: $ESP"
echo "Pacotes:"
printf '  - %s\n' "${PACKAGES[@]}"
echo
echo "Configuração GRUB planejada:"
echo '  GRUB_DEFAULT=0'
echo '  GRUB_SAVEDEFAULT=false'
echo '  GRUB_TOP_LEVEL="/boot/vmlinuz-linux-cachyos"'
echo '  GRUB_DISABLE_BOOTNEXT=true'
echo
echo "Não será executado grub-install."
echo "Não serão apagadas entradas da NVRAM UEFI."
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
echo "========== BACKUP DO GRUB =========="
STAMP="$(date +%Y%m%d-%H%M%S)"
GRUB_BACKUP="/etc/default/grub.dotfiles-backup-$STAMP"
CFG_BACKUP="/boot/grub/grub.cfg.dotfiles-backup-$STAMP"

sudo cp -a /etc/default/grub "$GRUB_BACKUP"
if [[ -f /boot/grub/grub.cfg ]]; then
    sudo cp -a /boot/grub/grub.cfg "$CFG_BACKUP"
fi

echo "Configuração anterior: $GRUB_BACKUP"
[[ ! -f "$CFG_BACKUP" ]] || echo "Menu anterior: $CFG_BACKUP"

echo
echo "========== CONFIGURANDO GRUB =========="
if ! sudo python3 - <<'PY'
from pathlib import Path
import re

path = Path("/etc/default/grub")
keys = {
    "GRUB_DEFAULT": "GRUB_DEFAULT=0",
    "GRUB_SAVEDEFAULT": "GRUB_SAVEDEFAULT=false",
    "GRUB_TOP_LEVEL": 'GRUB_TOP_LEVEL="/boot/vmlinuz-linux-cachyos"',
    "GRUB_DISABLE_BOOTNEXT": "GRUB_DISABLE_BOOTNEXT=true",
}

lines = path.read_text().splitlines()
pattern = re.compile(r"^\s*#?\s*(" + "|".join(keys) + r")\s*=")
lines = [line for line in lines if not pattern.match(line)]
lines.extend(keys.values())
path.write_text("\n".join(lines) + "\n")
PY
then
    sudo cp -a "$GRUB_BACKUP" /etc/default/grub
    fail "Não foi possível atualizar /etc/default/grub. Backup restaurado."
fi

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

if ! sudo grub-mkconfig -o "$WORK/grub.cfg"; then
    sudo cp -a "$GRUB_BACKUP" /etc/default/grub
    fail "grub-mkconfig falhou. Configuração anterior restaurada."
fi

if ! grep -q 'vmlinuz-linux-cachyos' "$WORK/grub.cfg" ||
   ! grep -q 'Arch Linux' "$WORK/grub.cfg"; then
    sudo cp -a "$GRUB_BACKUP" /etc/default/grub
    fail "Menu gerado não contém a entrada esperada. Configuração anterior restaurada."
fi

if [[ -x /etc/grub.d/30_uefi-firmware ]] &&
   ! grep -q 'UEFI Firmware Settings' "$WORK/grub.cfg"; then
    sudo cp -a "$GRUB_BACKUP" /etc/default/grub
    fail "A entrada UEFI Firmware Settings não foi preservada. Configuração anterior restaurada."
fi

sudo install -o root -g root -m 600 "$WORK/grub.cfg" /boot/grub/grub.cfg

echo
echo "========== RESULTADO =========="
echo "[OK] Kernels CachyOS normal e LTS instalados."
echo "[OK] Headers dos dois kernels instalados."
echo "[OK] Initramfs regenerado."
echo "[OK] GRUB atualizado."
echo "[OK] CachyOS normal definido como entrada principal."
echo "[OK] BootNext desativado no menu GRUB."
echo "[OK] Nenhuma entrada NVRAM foi apagada."
echo
echo "Backups:"
echo "  $GRUB_BACKUP"
[[ ! -f "$CFG_BACKUP" ]] || echo "  $CFG_BACKUP"
echo
echo "Reinicie e confira o menu antes de remover qualquer kernel antigo."
