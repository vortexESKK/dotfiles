#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
HOME_DIR="${HOME:?HOME não definido}"
MODE="dry-run"

usage() {
    cat <<'EOF'
DOTFILES RESTORE

Uso:
  ./setup.sh             Simular restauração
  ./setup.sh --dry-run   Simular restauração
  ./setup.sh --apply     Aplicar restauração
  ./setup.sh --help      Mostrar ajuda

Arquivos substituídos são preservados em backup.
Links de ativação do systemd ficam em uma pasta separada.
NetworkManager e wpa_supplicant são instalados e ativados somente no fim; iwd é desativado após a validação do Wi-Fi.
EOF
}

for arg in "$@"; do
    case "$arg" in
        --dry-run) MODE="dry-run" ;;
        --apply) MODE="apply" ;;
        --help|-h) usage; exit 0 ;;
        *) echo "[ERRO] Argumento inválido: $arg"; usage; exit 2 ;;
    esac
done

if [[ ! -f "$SCRIPT_DIR/install-deps.sh" || ! -d "$SCRIPT_DIR/config" ]]; then
    echo "[INFO] Baixando o repositório completo..."
    TMP_DIR="$(mktemp -d)"
    ARCHIVE="$TMP_DIR/dotfiles.tar.gz"

    if ! curl -fL "https://github.com/vortexESKK/dotfiles/archive/refs/heads/main.tar.gz" -o "$ARCHIVE"; then
        rm -rf "$TMP_DIR"
        echo "[ERRO] Não foi possível baixar o repositório."
        exit 1
    fi

    if ! tar -xzf "$ARCHIVE" -C "$TMP_DIR"; then
        rm -rf "$TMP_DIR"
        echo "[ERRO] Não foi possível extrair o repositório."
        exit 1
    fi

    SOURCE_DIR="$(find "$TMP_DIR" -mindepth 1 -maxdepth 1 -type d -name 'dotfiles-*' -print -quit)"

    if [[ -z "$SOURCE_DIR" || ! -f "$SOURCE_DIR/setup.sh" || ! -f "$SOURCE_DIR/install-deps.sh" ]]; then
        rm -rf "$TMP_DIR"
        echo "[ERRO] Arquivos do repositório não encontrados."
        exit 1
    fi

    if bash "$SOURCE_DIR/setup.sh" "$@"; then
        STATUS=0
    else
        STATUS=$?
    fi

    rm -rf "$TMP_DIR"
    exit "$STATUS"
fi

if [[ "$EUID" -eq 0 ]]; then
    echo "[ERRO] Execute como usuário normal, sem sudo."
    exit 1
fi

if [[ ! -d "$HOME_DIR" || ! -w "$HOME_DIR" ]]; then
    echo "[ERRO] Diretório HOME inválido ou sem permissão: $HOME_DIR"
    exit 1
fi

if git -C "$SCRIPT_DIR" rev-parse --show-toplevel >/dev/null 2>&1; then
    REPO="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel)"
    mapfile -d '' -t FILES < <(git -C "$REPO" ls-files -z)
else
    REPO="$SCRIPT_DIR"
    mapfile -d '' -t FILES < <(
        find "$REPO" -mindepth 1 \
            \( -path "$REPO/.git" -o -path "$REPO/.git/*" \) -prune -o \
            \( -type f -o -type l \) -print0
    )
    for i in "${!FILES[@]}"; do
        FILES[$i]="${FILES[$i]#"$REPO"/}"
    done
fi

TIMESTAMP="$(date +%Y%m%d-%H%M%S)-$$"
BACKUP="$HOME_DIR/.local/state/dotfiles-backups/$TIMESTAMP"
BACKUP_CREATED=0
PLANNED=0
IDENTICAL=0
IGNORED=0
RESTORED=0
FAILED=0

destination() {
    case "$1" in
        config/systemd/user/default.target.wants/*)
            printf '%s\n' \
                "$HOME_DIR/.local/share/dotfiles/deferred-systemd/default.target.wants/${1##*/}"
            ;;
        config/*)
            printf '%s\n' "$HOME_DIR/.config/${1#config/}"
            ;;
        home/*)
            printf '%s\n' "$HOME_DIR/${1#home/}"
            ;;
        local/bin/*)
            printf '%s\n' "$HOME_DIR/.local/bin/${1#local/bin/}"
            ;;
        assets/*)
            printf '%s\n' "$HOME_DIR/.local/share/dotfiles/assets/${1#assets/}"
            ;;
        docs/*)
            printf '%s\n' "$HOME_DIR/.local/share/doc/dotfiles/${1#docs/}"
            ;;
        README.md|.gitignore)
            printf '%s\n' "$HOME_DIR/.local/share/doc/dotfiles/$1"
            ;;
        setup.sh|install-deps.sh)
            printf '%s\n' "$HOME_DIR/.local/share/dotfiles/$1"
            ;;
        .git/*)
            return 1
            ;;
        *)
            printf '%s\n' "$HOME_DIR/.local/share/doc/dotfiles/repository/$1"
            ;;
    esac
}

same_content() {
    local src="$1" dst="$2"

    if [[ -L "$src" ]]; then
        [[ -L "$dst" ]] && [[ "$(readlink "$src")" == "$(readlink "$dst")" ]]
    elif [[ -f "$src" && ! -L "$src" ]]; then
        [[ -f "$dst" && ! -L "$dst" ]] && cmp -s "$src" "$dst"
    else
        return 1
    fi
}

echo "======================================"
echo "       ARCH LINUX - DOTFILES RESTORE"
echo "======================================"
echo "Origem: $REPO"
echo "Destino: $HOME_DIR"
echo "Arquivos: ${#FILES[@]}"
echo "Modo: $MODE"
echo

for source in "${FILES[@]}"; do
    [[ -n "$source" ]] || continue
    SRC="$REPO/$source"

    if [[ ! -f "$SRC" && ! -L "$SRC" ]]; then
        echo "[ERRO] Origem inválida: $SRC"
        exit 1
    fi

    if ! DEST="$(destination "$source")"; then
        IGNORED=$((IGNORED + 1))
        continue
    fi

    if [[ -e "$DEST" || -L "$DEST" ]] && same_content "$SRC" "$DEST"; then
        echo "[IGUAL] $source"
        IDENTICAL=$((IDENTICAL + 1))
        continue
    fi

    echo "[RESTAURAR] $source -> $DEST"
    PLANNED=$((PLANNED + 1))

    [[ "$MODE" == "dry-run" ]] && continue

    mkdir -p "$(dirname "$DEST")"

    BACKUP_DEST=""

    if [[ -e "$DEST" || -L "$DEST" ]]; then
        RELATIVE="${DEST#"$HOME_DIR"/}"
        BACKUP_DEST="$BACKUP/$RELATIVE"

        if (( BACKUP_CREATED == 0 )); then
            mkdir -p "$BACKUP"
            BACKUP_CREATED=1
        fi

        mkdir -p "$(dirname "$BACKUP_DEST")"
        mv -- "$DEST" "$BACKUP_DEST"
        echo "  [BACKUP] $BACKUP_DEST"
    fi

    if cp -a -- "$SRC" "$DEST"; then
        RESTORED=$((RESTORED + 1))
    else
        echo "[ERRO] Falha ao copiar: $source"
        FAILED=$((FAILED + 1))

        rm -rf -- "$DEST"
        if [[ -n "$BACKUP_DEST" && ( -e "$BACKUP_DEST" || -L "$BACKUP_DEST" ) ]]; then
            mv -- "$BACKUP_DEST" "$DEST"
        fi
    fi
done

if [[ "$MODE" == "apply" ]] && (( FAILED == 0 )); then
    echo
    echo "========== INSTALANDO DEPENDÊNCIAS =========="

    if [[ ! -f "$REPO/install-deps.sh" ]]; then
        echo "[ERRO] install-deps.sh não encontrado."
        exit 1
    fi

    if ! bash "$REPO/install-deps.sh" --apply; then
        echo "[ERRO] Falha na instalação das dependências."
        exit 1
    fi

    echo
    echo "========== KERNELS CACHYOS E GRUB =========="
    if ! bash "$REPO/install-cachyos.sh" --apply; then
        echo "[ERRO] Falha na instalação dos kernels CachyOS."
        exit 1
    fi

    echo
    echo "========== GRUB =========="
    echo "[INFO] Configurando kernels e entradas do GRUB..."

    if ! command -v grub-mkconfig >/dev/null 2>&1 || [[ ! -f /etc/default/grub ]]; then
        echo "[ERRO] GRUB ou /etc/default/grub não encontrado."
        exit 1
    fi

    if ! sudo test -f /boot/vmlinuz-linux-cachyos; then
        echo "[ERRO] Kernel linux-cachyos não encontrado em /boot."
        exit 1
    fi

    if [[ ! -x /etc/grub.d/30_uefi-firmware ]]; then
        echo "[ERRO] Gerador UEFI Firmware Settings não está disponível."
        exit 1
    fi

    if [[ ! -e /etc/default/grub.dotfiles-backup ]]; then
        sudo cp -a /etc/default/grub /etc/default/grub.dotfiles-backup
    fi

    sudo sed -i -E '/^[[:space:]]*#?[[:space:]]*GRUB_DEFAULT=/d; /^[[:space:]]*#?[[:space:]]*GRUB_DISABLE_SUBMENU=/d; /^[[:space:]]*#?[[:space:]]*GRUB_TOP_LEVEL=/d; /^[[:space:]]*#?[[:space:]]*GRUB_DISABLE_OS_PROBER=/d; /^[[:space:]]*#?[[:space:]]*GRUB_DISABLE_BOOTNEXT=/d' /etc/default/grub

    printf '%s\n' \
        'GRUB_DEFAULT=0' \
        'GRUB_DISABLE_SUBMENU=false' \
        'GRUB_TOP_LEVEL="/boot/vmlinuz-linux-cachyos"' \
        'GRUB_DISABLE_OS_PROBER=true' \
        'GRUB_DISABLE_BOOTNEXT=true' |
        sudo tee -a /etc/default/grub >/dev/null

    sudo grub-mkconfig -o /boot/grub/grub.cfg

    if ! sudo grep -Eq "^[[:space:]]*submenu .*Advanced options" /boot/grub/grub.cfg; then
        echo "[ERRO] Advanced options for Arch Linux não foi gerado."
        exit 1
    fi

    if ! sudo grep -q "UEFI Firmware Settings" /boot/grub/grub.cfg; then
        echo "[ERRO] UEFI Firmware Settings não foi gerado."
        exit 1
    fi

    if sudo grep -q "EFI BootNext" /boot/grub/grub.cfg; then
        echo "[ERRO] Ainda existem entradas EFI BootNext no GRUB."
        exit 1
    fi

    FIRST_KERNEL=$(sudo awk '/^menuentry / && !entry {entry=1; next} entry && /^[[:space:]]*linux[[:space:]]/ {print $2; exit}' /boot/grub/grub.cfg)

    if [[ "$FIRST_KERNEL" != "/vmlinuz-linux-cachyos" ]]; then
        echo "[ERRO] linux-cachyos não ficou como primeira entrada do GRUB."
        exit 1
    fi

    echo "[OK] GRUB configurado com linux-cachyos padrão, submenu preservado e sem entradas EFI extras."

    echo
    echo "========== INSTALANDO AWWW =========="
    if ! pacman -Si awww >/dev/null 2>&1; then
        echo "[ERRO] Pacote awww não encontrado nos repositórios oficiais."
        exit 1
    fi

    if ! sudo pacman -S --needed awww; then
        echo "[ERRO] Falha ao instalar awww."
        exit 1
    fi


    echo
    echo "========== PAMIXER E NEMO =========="
    sudo pacman -S --needed pamixer nemo xdg-utils
    xdg-mime default org.kde.nemo.desktop inode/directory
    xdg-mime default org.kde.nemo.desktop application/x-directory

    echo
    echo
    echo "========== PASTAS PESSOAIS =========="
    mkdir -p "$HOME_DIR/Pictures" "$HOME_DIR/Videos" "$HOME_DIR/Documents" "$HOME_DIR/Pictures/wallpapers"
    echo "[OK] Pictures, Videos, Documents e Pictures/wallpapers criadas."

    echo
    echo "========== MPPVPAPER =========="
    if ! pacman -Si mpvpaper >/dev/null 2>&1; then
        echo "[ERRO] mpvpaper não encontrado nos repositórios configurados."
        exit 1
    fi
    if ! sudo pacman -S --needed mpvpaper; then
        echo "[ERRO] Falha ao instalar mpvpaper."
        exit 1
    fi
    echo "[OK] mpvpaper instalado."

    echo

    echo "========== PREPARANDO WALLPAPER E MATUGEN =========="

    systemctl --user daemon-reload

    echo "[INFO] Ativando serviços de wallpaper no login..."
    if ! systemctl --user enable awww.service wallpaper-cache.service restore-wallpaper.service; then
        echo "[ERRO] Não foi possível ativar os serviços de wallpaper."
        exit 1
    fi
    systemctl --user daemon-reload
    echo "[OK] Restauração automática de wallpaper ativada."


    WALLPAPER_DIR="$HOME_DIR/Pictures/wallpapers"
    CURRENT="$HOME_DIR/.cache/quickshell/hyprquickpaper/.current"
    DEFAULT_SOURCE="$HOME_DIR/.config/hypr/assets/wallpaper.jpg"
    DEFAULT_WALLPAPER="$WALLPAPER_DIR/dotfiles-default.jpg"
    SET_WALLPAPER="$HOME_DIR/.config/quickshell/hyprquickpaper/set-wallpaper.sh"

    mkdir -p "$WALLPAPER_DIR" "$HOME_DIR/.cache/matugen"

    WALLPAPER=""
    if [[ -s "$CURRENT" ]]; then
        IFS= read -r WALLPAPER < "$CURRENT" || true
    fi

    case "$WALLPAPER" in
        "$WALLPAPER_DIR"/*)
            [[ -f "$WALLPAPER" ]] || WALLPAPER=""
            ;;
        *)
            WALLPAPER=""
            ;;
    esac

    if [[ -z "$WALLPAPER" ]]; then
        if [[ ! -f "$DEFAULT_SOURCE" ]]; then
            echo "[ERRO] Wallpaper padrão não encontrado: $DEFAULT_SOURCE"
            exit 1
        fi
        if [[ ! -f "$DEFAULT_WALLPAPER" ]]; then
            install -Dm644 "$DEFAULT_SOURCE" "$DEFAULT_WALLPAPER"
        fi
        WALLPAPER="$DEFAULT_WALLPAPER"
    fi

    if [[ ! -f "$SET_WALLPAPER" ]]; then
        echo "[ERRO] set-wallpaper.sh não encontrado."
        exit 1
    fi

    bash "$SET_WALLPAPER" "$WALLPAPER"

    BUILD_ROOT="$HOME_DIR/.local/src/dotfiles-extras"
    mkdir -p "$BUILD_ROOT" "$HOME_DIR/.local/bin"

    echo
    echo
    echo "========== STEAM HOUR FARM =========="

    echo "[INFO] Instalando dependências de compilação..."
    sudo pacman -S --needed base-devel git python tk

    if [[ ! -d "$BUILD_ROOT/bdk-steam-hour-farm/.git" ]]; then
        git clone https://github.com/vortexESKK/bdk-steam-hour-farm.git "$BUILD_ROOT/bdk-steam-hour-farm"
    else
        git -C "$BUILD_ROOT/bdk-steam-hour-farm" pull --ff-only
    fi

    (
        cd "$BUILD_ROOT/bdk-steam-hour-farm/packaging"
        makepkg -si
    )

    echo
    echo "========== KONATA DANCER LINUX =========="

    if [[ ! -d "$BUILD_ROOT/konata-dancer-linux/.git" ]]; then
        git clone https://github.com/vortexESKK/konata-dancer-linux.git "$BUILD_ROOT/konata-dancer-linux"
    else
        git -C "$BUILD_ROOT/konata-dancer-linux" pull --ff-only
    fi

    (
        cd "$BUILD_ROOT/konata-dancer-linux"
        makepkg -si
    )

    echo "========== LAVAT =========="

    if [[ ! -d "$BUILD_ROOT/lavat/.git" ]]; then
        git clone https://github.com/AngelJumbo/lavat.git "$BUILD_ROOT/lavat"
    else
        git -C "$BUILD_ROOT/lavat" pull --ff-only
    fi

    make -C "$BUILD_ROOT/lavat" PREFIX="$HOME_DIR/.local" install

    echo
    echo "========== POKÉMON COLORSCRIPTS =========="

    if [[ ! -d "$BUILD_ROOT/pokemon-colorscripts/.git" ]]; then
        git clone https://gitlab.com/phoneybadger/pokemon-colorscripts.git \
            "$BUILD_ROOT/pokemon-colorscripts"
    else
        git -C "$BUILD_ROOT/pokemon-colorscripts" pull --ff-only
    fi

    (
        cd "$BUILD_ROOT/pokemon-colorscripts"
        sudo ./install.sh
    )

    echo
    echo "========== CONFIGURANDO OH MY POSH =========="

    "$HOME_DIR/.local/bin/oh-my-posh" enable reload
    ZSHRC="$HOME_DIR/.zshrc"
    if [[ -f "$ZSHRC" ]] &&
       ! grep -Fqx 'oh-my-posh enable reload' "$ZSHRC"; then
        TMP_ZSHRC="$(mktemp)"
        if awk '
            !inserted && /oh-my-posh init zsh/ {
                print "oh-my-posh enable reload"
                inserted=1
            }
            { print }
            END { if (!inserted) exit 3 }
        ' "$ZSHRC" > "$TMP_ZSHRC"; then
            cat "$TMP_ZSHRC" > "$ZSHRC"
            echo "[OK] Reload automático do Oh My Posh configurado."
        else
            echo "[AVISO] Não encontrei a inicialização do Oh My Posh no .zshrc."
        fi
        rm -f "$TMP_ZSHRC"
    fi

    if [[ ! -f "$HOME_DIR/.config/oh-my-posh/theme.omp.json" ]]; then
        echo "[ERRO] Tema Oh My Posh não encontrado após restauração."
        exit 1
    fi

    echo
    echo "========== APLICANDO PALETAS DINÂMICAS =========="

    OMP_PALETTE="$HOME_DIR/.local/bin/update-omp-palette.py"

    if [[ ! -f "$OMP_PALETTE" ]]; then
        echo "[ERRO] Script de atualização do Oh My Posh não encontrado."
        exit 1
    fi

    echo "[INFO] Atualizando paleta do Oh My Posh..."
    python3 "$OMP_PALETTE"

    echo "[INFO] Recarregando cores do Kitty..."
    pkill -SIGUSR1 -x kitty || true

    echo "[INFO] Testando Fastfetch com a paleta atual..."
    if command -v fastfetch >/dev/null 2>&1; then
        fastfetch
    else
        echo "[AVISO] Fastfetch não encontrado."
    fi


    echo
    echo "Extras instalados."

    echo
    echo "[INFO] Configurando GTK para tema escuro..."
    mkdir -p "$HOME_DIR/.config/gtk-3.0"
    cat > "$HOME_DIR/.config/gtk-3.0/settings.ini" <<'GTK_EOF'
[Settings]
gtk-theme-name=Adwaita-dark
gtk-application-prefer-dark-theme=1
GTK_EOF

    echo

    echo
    echo "========== APPIMAGELAUNCHER =========="

    echo "[INFO] Instalando dependências de compilação..."
    if ! sudo pacman -S --needed \
        base-devel git cmake glib2 cairo librsvg fuse2 squashfuse \
        libarchive libappimage libxpm qt5-base qt5-declarative \
        qt5-tools curl boost patchelf jq; then
        echo "[ERRO] Não foi possível instalar as dependências do AppImageLauncher."
        exit 1
    fi

    APPIMAGE_SRC="$BUILD_ROOT/AppImageLauncher"
    APPIMAGE_VERSION="$(curl -fsSL \
        https://api.github.com/repos/TheAssassin/AppImageLauncher/releases/latest |
        jq -er '.tag_name')"

    if [[ -z "$APPIMAGE_VERSION" ]]; then
        echo "[ERRO] Não foi possível detectar a versão mais recente do AppImageLauncher."
        exit 1
    fi

    echo "[INFO] Versão mais recente encontrada: $APPIMAGE_VERSION"

    if ! mkdir -p "$BUILD_ROOT"; then
        echo "[ERRO] Não foi possível criar o diretório de compilação."
        exit 1
    fi

    if [[ ! -d "$APPIMAGE_SRC/.git" ]]; then
        if ! git clone --branch "$APPIMAGE_VERSION" --recurse-submodules \
            https://github.com/TheAssassin/AppImageLauncher.git \
            "$APPIMAGE_SRC"; then
            echo "[ERRO] Falha ao baixar o AppImageLauncher."
            exit 1
        fi
    else
        if ! git -C "$APPIMAGE_SRC" fetch --force origin \
                "refs/tags/$APPIMAGE_VERSION:refs/tags/$APPIMAGE_VERSION" ||
           ! git -C "$APPIMAGE_SRC" checkout --detach "$APPIMAGE_VERSION" ||
           ! git -C "$APPIMAGE_SRC" submodule update --init --recursive; then
            echo "[ERRO] Falha ao atualizar o código do AppImageLauncher."
            exit 1
        fi
    fi

    echo "[INFO] Configurando AppImageLauncher $APPIMAGE_VERSION..."
    if ! cmake -S "$APPIMAGE_SRC" -B "$APPIMAGE_SRC/build" \
        -DCMAKE_INSTALL_PREFIX=/usr/local \
        -DUSE_SYSTEM_BOOST=true \
        -DUSE_SYSTEM_LIBAPPIMAGE=ON \
        -DBUILD_TESTING=OFF \
        -DENABLE_UPDATE_HELPER=OFF \
        -DCMAKE_POLICY_VERSION_MINIMUM=3.5; then
        echo "[ERRO] Falha na configuração do AppImageLauncher."
        exit 1
    fi

    echo "[INFO] Compilando AppImageLauncher..."
    if ! cmake --build "$APPIMAGE_SRC/build" --parallel 2; then
        echo "[ERRO] Falha na compilação do AppImageLauncher."
        exit 1
    fi

    echo "[INFO] Instalando AppImageLauncher..."
    if ! sudo cmake --install "$APPIMAGE_SRC/build" ||
       ! sudo ldconfig; then
        echo "[ERRO] Falha na instalação do AppImageLauncher."
        exit 1
    fi

    systemctl --user daemon-reload
    if systemctl --user cat appimagelauncherd.service >/dev/null 2>&1; then
        systemctl --user restart appimagelauncherd.service
    fi

    echo "[OK] AppImageLauncher $APPIMAGE_VERSION compilado e instalado."

    echo
    echo "========== K-ON DESKTOP MASCOT =========="

    MASCOT_DIR="$HOME_DIR/Downloads/k-on-mascots"

    if [[ -d "$MASCOT_DIR/.git" ]]; then
        git -C "$MASCOT_DIR" pull --ff-only
    else
        git clone https://github.com/vortexESKK/k-on-desktop-mascot-linux.git "$MASCOT_DIR"
    fi

    bash "$MASCOT_DIR/instalar.sh"

    echo "========== NETWORKMANAGER: ETAPA FINAL =========="

    echo "[INFO] Instalando NetworkManager e wpa_supplicant..."
    if ! sudo pacman -S --needed networkmanager wpa_supplicant; then
        echo "[ERRO] Falha ao instalar NetworkManager e wpa_supplicant."
        exit 1
    fi

    echo "[INFO] Desativando iwd..."
    if systemctl cat iwd.service >/dev/null 2>&1; then
        if ! sudo systemctl disable --now iwd.service; then
            echo "[ERRO] Não foi possível desativar iwd."
            exit 1
        fi
    fi

    echo "[INFO] Ativando NetworkManager..."
    if ! sudo systemctl enable --now NetworkManager.service; then
        echo "[ERRO] Falha ao ativar NetworkManager."
        exit 1
    fi

    echo "[OK] NetworkManager instalado, habilitado e iniciado."
    echo "[INFO] Configure sua conexão Wi-Fi pelo nmtui."

fi

echo


echo "========== RESUMO =========="
echo "Arquivos encontrados: ${#FILES[@]}"
echo "Planejados: $PLANNED"
echo "Idênticos: $IDENTICAL"
echo "Ignorados: $IGNORED"

if [[ "$MODE" == "dry-run" ]]; then
    echo "SIMULAÇÃO: nenhuma alteração realizada."
    echo "Para aplicar: ./setup.sh --apply"
else
    echo "Restaurados: $RESTORED"
    echo "Falhas: $FAILED"

    if (( BACKUP_CREATED )); then
        echo "Backup: $BACKUP"
    else
        echo "Nenhum backup necessário."
    fi
fi

echo
echo "Links de ativação do systemd preservados separadamente."
if [[ "$MODE" == "apply" ]]; then
    echo "NetworkManager foi instalado, habilitado e iniciado na etapa final."
else
    echo "SIMULAÇÃO: nenhum serviço foi ativado."
fi

(( FAILED == 0 ))
