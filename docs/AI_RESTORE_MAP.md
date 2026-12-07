# AI RESTORATION MAP

> Documento de referência para restaurar este rice após reinstalar Linux.
> Os caminhos abaixo são destinos reais de instalação, não caminhos do clone Git.

## 1. Identidade obrigatória

| Propriedade | Valor obrigatório |
|---|---|
| Usuário Linux | `vortex` |
| Home | `/home/vortex` |
| Configurações | `/home/vortex/.config/` |
| Executáveis pessoais | `/home/vortex/.local/bin/` |
| Arquivos pessoais | `/home/vortex/` |

**REGRA ABSOLUTA:** o usuário Linux deve ser `vortex` em todas as distribuições.
Não substituir por outro nome, não deduzir o nome a partir da distro e não
adaptar os caminhos automaticamente. Se `vortex` ainda não existir, a instalação
deve criar/configurar esse usuário antes de restaurar os arquivos.

Essa regra vale independentemente de usar Arch, CachyOS, Artix, Gentoo ou outra distro.

## 2. Repositório

- URL: https://github.com/vortexESKK/dotfiles
- Branch: `main`
- O clone pode estar em qualquer diretório.
- O clone NÃO é o destino das configurações.
- Nunca criar links das configurações apontando para dentro do clone.

## 3. Mapeamento dos diretórios reais

Estes são os caminhos reais deste usuário.

| Origem no repositório | Destino real |
|---|---|
| `config/btop/` | `/home/vortex/.config/btop/` |
| `config/cava/` | `/home/vortex/.config/cava/` |
| `config/fastfetch/` | `/home/vortex/.config/fastfetch/` |
| `config/hypr/` | `/home/vortex/.config/hypr/` |
| `config/kitty/` | `/home/vortex/.config/kitty/` |
| `config/matugen/` | `/home/vortex/.config/matugen/` |
| `config/oh-my-posh/` | `/home/vortex/.config/oh-my-posh/` |
| `config/quickshell/` | `/home/vortex/.config/quickshell/` |
| `config/rofi/` | `/home/vortex/.config/rofi/` |
| `config/systemd/` | `/home/vortex/.config/systemd/` |
| `config/waybar/` | `/home/vortex/.config/waybar/` |
| `home/.zshenv` | `/home/vortex/.zshenv` |
| `home/.zshrc` | `/home/vortex/.zshrc` |
| `local/bin/` | `/home/vortex/.local/bin/` |

Preservar a estrutura e os nomes originais. Nunca usar o clone Git como destino.
Nunca substituir `/home/vortex` por outro caminho.

Arquivos de documentação e imagens em `assets/` permanecem no repositório.

## 4. Inventário completo: origem e destino de cada arquivo

Cada linha abaixo contém o caminho de origem e o destino absoluto. Não é
necessário deduzir caminhos usando abreviações como `~`.

| Arquivo no repositório | Caminho exato de destino | Estado observado |
|---|---|---|
| `.gitignore` | `Somente no repositório: .gitignore` | Não se aplica |
| `README.md` | `Somente no repositório: README.md` | Não se aplica |
| `assets/konata-arch-banner.svg` | `Somente no repositório: assets/konata-arch-banner.svg` | Não se aplica |
| `config/btop/btop.conf` | `/home/vortex/.config/btop/btop.conf` | Existe; idêntico ao Git |
| `config/cava/config` | `/home/vortex/.config/cava/config` | Existe; idêntico ao Git |
| `config/cava/shaders/bar_spectrum.frag` | `/home/vortex/.config/cava/shaders/bar_spectrum.frag` | Existe; idêntico ao Git |
| `config/cava/shaders/eye_of_phi.frag` | `/home/vortex/.config/cava/shaders/eye_of_phi.frag` | Existe; idêntico ao Git |
| `config/cava/shaders/northern_lights.frag` | `/home/vortex/.config/cava/shaders/northern_lights.frag` | Existe; idêntico ao Git |
| `config/cava/shaders/orion_circle.frag` | `/home/vortex/.config/cava/shaders/orion_circle.frag` | Existe; idêntico ao Git |
| `config/cava/shaders/orion_circle_rotate.frag` | `/home/vortex/.config/cava/shaders/orion_circle_rotate.frag` | Existe; idêntico ao Git |
| `config/cava/shaders/orion_saturn_core.frag` | `/home/vortex/.config/cava/shaders/orion_saturn_core.frag` | Existe; idêntico ao Git |
| `config/cava/shaders/orion_saturn_subring.frag` | `/home/vortex/.config/cava/shaders/orion_saturn_subring.frag` | Existe; idêntico ao Git |
| `config/cava/shaders/pass_through.vert` | `/home/vortex/.config/cava/shaders/pass_through.vert` | Existe; idêntico ao Git |
| `config/cava/shaders/spectrogram.frag` | `/home/vortex/.config/cava/shaders/spectrogram.frag` | Existe; idêntico ao Git |
| `config/cava/shaders/winamp_line_style_spectrum.frag` | `/home/vortex/.config/cava/shaders/winamp_line_style_spectrum.frag` | Existe; idêntico ao Git |
| `config/cava/themes/solarized_dark` | `/home/vortex/.config/cava/themes/solarized_dark` | Existe; idêntico ao Git |
| `config/cava/themes/tricolor` | `/home/vortex/.config/cava/themes/tricolor` | Existe; idêntico ao Git |
| `config/fastfetch/arch.txt` | `/home/vortex/.config/fastfetch/arch.txt` | Existe; idêntico ao Git |
| `config/fastfetch/config.jsonc` | `/home/vortex/.config/fastfetch/config.jsonc` | Existe; idêntico ao Git |
| `config/hyfetch.json` | `/home/vortex/.config/hyfetch.json` | Existe; idêntico ao Git |
| `config/hypr/assets/wallpaper.jpg` | `/home/vortex/.config/hypr/assets/wallpaper.jpg` | Existe; idêntico ao Git |
| `config/hypr/assets/wallpaper.png` | `/home/vortex/.config/hypr/assets/wallpaper.png` | Existe; idêntico ao Git |
| `config/hypr/hyprland.lua` | `/home/vortex/.config/hypr/hyprland.lua` | Existe; DIFERENTE do Git |
| `config/hypr/hyprlock.conf` | `/home/vortex/.config/hypr/hyprlock.conf` | Existe; idêntico ao Git |
| `config/kitty/kitty.conf` | `/home/vortex/.config/kitty/kitty.conf` | Existe; DIFERENTE do Git |
| `config/kitty/theme.conf` | `/home/vortex/.config/kitty/theme.conf` | Existe; idêntico ao Git |
| `config/matugen/config.toml` | `/home/vortex/.config/matugen/config.toml` | Existe; idêntico ao Git |
| `config/matugen/templates/fastfetch.jsonc` | `/home/vortex/.config/matugen/templates/fastfetch.jsonc` | Existe; idêntico ao Git |
| `config/matugen/templates/hyprland.sh` | `/home/vortex/.config/matugen/templates/hyprland.sh` | Existe; idêntico ao Git |
| `config/matugen/templates/kitty.conf` | `/home/vortex/.config/matugen/templates/kitty.conf` | Existe; idêntico ao Git |
| `config/matugen/templates/ohmyposh.json` | `/home/vortex/.config/matugen/templates/ohmyposh.json` | Existe; idêntico ao Git |
| `config/matugen/templates/ohmyposh.palette` | `/home/vortex/.config/matugen/templates/ohmyposh.palette` | Existe; idêntico ao Git |
| `config/matugen/templates/rofi.rasi` | `/home/vortex/.config/matugen/templates/rofi.rasi` | Existe; idêntico ao Git |
| `config/matugen/templates/waybar.css` | `/home/vortex/.config/matugen/templates/waybar.css` | Existe; idêntico ao Git |
| `config/oh-my-posh/theme.omp.json` | `/home/vortex/.config/oh-my-posh/theme.omp.json` | Existe; DIFERENTE do Git |
| `config/quickshell/hyprquickpaper/.gitignore` | `/home/vortex/.config/quickshell/hyprquickpaper/.gitignore` | Existe; idêntico ao Git |
| `config/quickshell/hyprquickpaper/CONTRIBUTING.md` | `/home/vortex/.config/quickshell/hyprquickpaper/CONTRIBUTING.md` | Existe; idêntico ao Git |
| `config/quickshell/hyprquickpaper/README.md` | `/home/vortex/.config/quickshell/hyprquickpaper/README.md` | Existe; idêntico ao Git |
| `config/quickshell/hyprquickpaper/cache.sh` | `/home/vortex/.config/quickshell/hyprquickpaper/cache.sh` | Existe; idêntico ao Git |
| `config/quickshell/hyprquickpaper/components/ColorsAdapter.qml` | `/home/vortex/.config/quickshell/hyprquickpaper/components/ColorsAdapter.qml` | Existe; idêntico ao Git |
| `config/quickshell/hyprquickpaper/components/ConfigAdapter.qml` | `/home/vortex/.config/quickshell/hyprquickpaper/components/ConfigAdapter.qml` | Existe; idêntico ao Git |
| `config/quickshell/hyprquickpaper/components/PathFinder.qml` | `/home/vortex/.config/quickshell/hyprquickpaper/components/PathFinder.qml` | Existe; idêntico ao Git |
| `config/quickshell/hyprquickpaper/components/Persistence.qml` | `/home/vortex/.config/quickshell/hyprquickpaper/components/Persistence.qml` | Existe; idêntico ao Git |
| `config/quickshell/hyprquickpaper/components/Selector.qml` | `/home/vortex/.config/quickshell/hyprquickpaper/components/Selector.qml` | Existe; idêntico ao Git |
| `config/quickshell/hyprquickpaper/components/SelectorItem.qml` | `/home/vortex/.config/quickshell/hyprquickpaper/components/SelectorItem.qml` | Existe; idêntico ao Git |
| `config/quickshell/hyprquickpaper/config.json` | `/home/vortex/.config/quickshell/hyprquickpaper/config.json` | Existe; idêntico ao Git |
| `config/quickshell/hyprquickpaper/select.sh` | `/home/vortex/.config/quickshell/hyprquickpaper/select.sh` | Existe; idêntico ao Git |
| `config/quickshell/hyprquickpaper/set-wallpaper.sh` | `/home/vortex/.config/quickshell/hyprquickpaper/set-wallpaper.sh` | Existe; idêntico ao Git |
| `config/quickshell/hyprquickpaper/shell.qml` | `/home/vortex/.config/quickshell/hyprquickpaper/shell.qml` | Existe; idêntico ao Git |
| `config/quickshell/hyprquickpaper/switch.sh` | `/home/vortex/.config/quickshell/hyprquickpaper/switch.sh` | Existe; idêntico ao Git |
| `config/rofi/config.rasi` | `/home/vortex/.config/rofi/config.rasi` | LINK SIMBÓLICO quebrado → /home/vortex/projects/dotfiles/config/rofi/config.rasi |
| `config/rofi/rasi_files/shared-colors.rasi` | `/home/vortex/.config/rofi/rasi_files/shared-colors.rasi` | LINK SIMBÓLICO atual → /home/vortex/projects/dotfiles/config/rofi/rasi_files/shared-colors.rasi |
| `config/rofi/rasi_files/shared-fonts.rasi` | `/home/vortex/.config/rofi/rasi_files/shared-fonts.rasi` | Existe; idêntico ao Git |
| `config/rofi/rasi_files/style-2.rasi` | `/home/vortex/.config/rofi/rasi_files/style-2.rasi` | Existe; idêntico ao Git |
| `config/systemd/user/awww.service` | `/home/vortex/.config/systemd/user/awww.service` | Existe; idêntico ao Git |
| `config/systemd/user/default.target.wants/appimagelauncherd.service` | `/home/vortex/.config/systemd/user/default.target.wants/appimagelauncherd.service` | LINK SIMBÓLICO atual → /usr/local/lib/systemd/user/appimagelauncherd.service |
| `config/systemd/user/default.target.wants/awww.service` | `/home/vortex/.config/systemd/user/default.target.wants/awww.service` | LINK SIMBÓLICO atual → /home/vortex/.config/systemd/user/awww.service |
| `config/systemd/user/default.target.wants/mpvpaper.service` | `/home/vortex/.config/systemd/user/default.target.wants/mpvpaper.service` | LINK SIMBÓLICO atual → /home/vortex/.config/systemd/user/mpvpaper.service |
| `config/systemd/user/default.target.wants/restore-wallpaper.service` | `/home/vortex/.config/systemd/user/default.target.wants/restore-wallpaper.service` | LINK SIMBÓLICO atual → /home/vortex/.config/systemd/user/restore-wallpaper.service |
| `config/systemd/user/default.target.wants/wallpaper-cache.service` | `/home/vortex/.config/systemd/user/default.target.wants/wallpaper-cache.service` | LINK SIMBÓLICO atual → /home/vortex/.config/systemd/user/wallpaper-cache.service |
| `config/systemd/user/mpvpaper.service` | `/home/vortex/.config/systemd/user/mpvpaper.service` | Existe; idêntico ao Git |
| `config/systemd/user/restore-wallpaper.service` | `/home/vortex/.config/systemd/user/restore-wallpaper.service` | Existe; idêntico ao Git |
| `config/systemd/user/wallpaper-cache.service` | `/home/vortex/.config/systemd/user/wallpaper-cache.service` | Existe; idêntico ao Git |
| `config/waybar/colors.css` | `/home/vortex/.config/waybar/colors.css` | Existe; DIFERENTE do Git |
| `config/waybar/config.jsonc` | `/home/vortex/.config/waybar/config.jsonc` | Existe; idêntico ao Git |
| `config/waybar/style.css` | `/home/vortex/.config/waybar/style.css` | Existe; idêntico ao Git |
| `home/.zshenv` | `/home/vortex/.zshenv` | Existe; idêntico ao Git |
| `home/.zshrc` | `/home/vortex/.zshrc` | Existe; DIFERENTE do Git |
| `local/bin/awww-daemon-session.sh` | `/home/vortex/.local/bin/awww-daemon-session.sh` | Existe; idêntico ao Git |
| `local/bin/mpvpaper-session.sh` | `/home/vortex/.local/bin/mpvpaper-session.sh` | Existe; idêntico ao Git |
| `local/bin/pipes.sh` | `/home/vortex/.local/bin/pipes.sh` | Existe; idêntico ao Git |
| `local/bin/restore-wallpaper.sh` | `/home/vortex/.local/bin/restore-wallpaper.sh` | Existe; idêntico ao Git |
| `local/bin/saturate-fastfetch.py` | `/home/vortex/.local/bin/saturate-fastfetch.py` | Existe; idêntico ao Git |
| `local/bin/screenshot-area.sh` | `/home/vortex/.local/bin/screenshot-area.sh` | Existe; idêntico ao Git |
| `local/bin/start-awww.sh` | `/home/vortex/.local/bin/start-awww.sh` | Existe; idêntico ao Git |
| `local/bin/toggle-waybar` | `/home/vortex/.local/bin/toggle-waybar` | Existe; idêntico ao Git |
| `local/bin/update-omp-palette.py` | `/home/vortex/.local/bin/update-omp-palette.py` | Existe; idêntico ao Git |
| `local/bin/wallpaper-random` | `/home/vortex/.local/bin/wallpaper-random` | Existe; idêntico ao Git |

Total de arquivos de origem listados: **78**.

## 5. Rofi: destino obrigatório

Os arquivos Rofi devem ser arquivos reais dentro destas pastas:

- `config/rofi/config.rasi` → `/home/vortex/.config/rofi/config.rasi`
- `config/rofi/rasi_files/shared-colors.rasi` → `/home/vortex/.config/rofi/rasi_files/shared-colors.rasi`
- `config/rofi/rasi_files/shared-fonts.rasi` → `/home/vortex/.config/rofi/rasi_files/shared-fonts.rasi`
- `config/rofi/rasi_files/style-2.rasi` → `/home/vortex/.config/rofi/rasi_files/style-2.rasi`

Não criar links para `~/projects/dotfiles` ou para outro clone. O diretório
do repositório é apenas a origem da cópia.

## 6. Arquivos locais diferentes do Git

Durante a auditoria anterior foram encontradas diferenças nestes destinos:

- `/home/vortex/.config/hypr/hyprland.lua`
- `/home/vortex/.config/kitty/kitty.conf`
- `/home/vortex/.config/oh-my-posh/theme.omp.json`
- `/home/vortex/.config/waybar/colors.css`
- `/home/vortex/.zshrc`

A coluna de estado da tabela registra a comparação feita na auditoria atual.
Não descartar versões locais diferentes sem backup e comparação.

## 7. Matugen e arquivos gerados

Fontes e templates ficam em `/home/vortex/.config/matugen/`.

- Configuração: `/home/vortex/.config/matugen/config.toml`
- Templates: `/home/vortex/.config/matugen/templates/`
- Scripts de hooks: `/home/vortex/.local/bin/saturate-fastfetch.py`
- Script de paleta: `/home/vortex/.local/bin/update-omp-palette.py`

Os caminhos absolutos de `config.toml` devem apontar para `/home/vortex/`.
O template Rofi deve gerar sua paleta em:
`/home/vortex/.config/rofi/rasi_files/shared-colors.rasi`.

Arquivos em `/home/vortex/.cache/` são saídas geradas. Não os tratar como
fontes versionadas nem substituir os templates por arquivos de cache.
Restaurar os scripts antes de executar os hooks.

## 8. Systemd

As unidades em `/home/vortex/.config/systemd/user/` são específicas do systemd.
Inspecionar cada unidade antes de habilitar. Os links em `default.target.wants/`
são mecanismos de ativação, não arquivos comuns.

Se a distro usar OpenRC ou outro init sem systemd, não tentar habilitar essas
unidades. Só procurar alternativa se o usuário quiser preservar a funcionalidade.

## 9. Restauração

1. Confirmar a distribuição, o init, a sessão gráfica, GPU e drivers.
2. Garantir que o usuário Linux se chama `vortex` e que seu home é `/home/vortex`.
3. Inspecionar o repositório e suas dependências.
4. Fazer backup de qualquer destino que já exista.
5. Comparar arquivos existentes com as versões do Git.
6. Copiar `config/` para `/home/vortex/.config/` preservando subpastas.
7. Copiar `home/` para `/home/vortex/`, incluindo arquivos ocultos.
8. Copiar `local/bin/` para `/home/vortex/.local/bin/` preservando permissões.
9. Corrigir e conferir caminhos absolutos dos hooks do Matugen.
10. Tratar Rofi como arquivos locais, sem links para o clone.
11. Habilitar serviços somente depois de verificar o init e as dependências.
12. Testar cada componente individualmente.

## 10. Regras obrigatórias para futuras IAs

- O usuário é sempre `vortex`.
- O home é sempre `/home/vortex`.
- Os destinos absolutos da tabela são a referência definitiva.
- Nunca instalar configurações dentro do clone Git.
- Nunca criar symlinks para dentro do clone Git.
- Nunca substituir `vortex` por outro nome automaticamente.
- Nunca sobrescrever diferenças locais sem backup e comparação.
- Nunca habilitar serviços systemd em sistemas sem systemd.
- Preservar permissões executáveis dos scripts.
- Inspecionar os arquivos reais antes de instalar dependências.
- Não presumir que todos os componentes são obrigatórios.
- Perguntar antes de descartar alterações locais.

## 11. Limitações

Este inventário cobre os arquivos rastreados pelo Git nesta revisão.
Dependências externas, arquivos não versionados, configurações geradas e
programas instalados devem ser verificados separadamente.

## 12. CachyOS kernels and GRUB

On an Arch Linux x86_64 UEFI installation with GRUB, `setup.sh --apply`
also invokes `install-cachyos.sh`.

The kernel stage installs:

- `linux-cachyos`
- `linux-cachyos-headers`
- `linux-cachyos-lts`
- `linux-cachyos-lts-headers`

It regenerates initramfs and configures these GRUB defaults:

```ini
GRUB_DEFAULT=0
GRUB_SAVEDEFAULT=false
GRUB_TOP_LEVEL="/boot/vmlinuz-linux-cachyos"
GRUB_DISABLE_BOOTNEXT=true
```

The installer requires an existing GRUB installation and a mounted EFI
System Partition. It does not run `grub-install`, guess a disk, or delete
UEFI NVRAM boot entries. It backs up `/etc/default/grub` and the generated
GRUB configuration before replacing them. The UEFI Firmware Settings entry
is checked when its generator is available.

The official CachyOS repository installer is shown for inspection and requires
explicit confirmation before execution.
