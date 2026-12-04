# AI Restoration Map

> Mapa de restauração dos dotfiles. Leia este documento e o README antes de
> executar qualquer instalação ou sobrescrever configurações.

## 1. Identificação

- Repositório: `https://github.com/vortexESKK/dotfiles`
- Branch verificada: `main`
- Diretório local usado na auditoria: `~/projects/dotfiles-fix.BKBc35`
- Home da instalação auditada: `/home/vortex`
- Auditoria dos caminhos locais: `2026-12-04`

O caminho do clone é apenas onde o Git foi baixado. **Ele não é o destino
de instalação das configurações.** Em outra instalação, o clone pode ficar
em qualquer diretório.

## 2. Regras obrigatórias de mapeamento

| Origem no repositório | Destino na instalação |
|---|---|
| `config/<caminho>` | `~/.config/<caminho>` |
| `home/<arquivo>` | `~/<arquivo>` |
| `local/bin/<arquivo>` | `~/.local/bin/<arquivo>` |
| `assets/<arquivo>` | permanece no repositório |
| `README.md`, `.gitignore`, `docs/` | permanecem no repositório |

Exemplos importantes:

- `config/rofi/config.rasi` → `~/.config/rofi/config.rasi`
- `config/rofi/rasi_files/shared-colors.rasi` → `~/.config/rofi/rasi_files/shared-colors.rasi`
- `config/hypr/hyprland.lua` → `~/.config/hypr/hyprland.lua`
- `home/.zshrc` → `~/.zshrc`
- `local/bin/screenshot-area.sh` → `~/.local/bin/screenshot-area.sh`

**Nunca** instale configurações em `~/projects/dotfiles/` ou
`~/projects/dotfiles-fix.BKBc35/`. Esses caminhos são clones do Git,
não diretórios de configuração do usuário.

## 3. Inventário completo dos arquivos versionados

A tabela abaixo lista individualmente todos os arquivos rastreados pelo Git
no momento da auditoria. O destino é calculado pelas regras da seção 2.

| Arquivo no repositório | Destino correto | Estado observado em 2026-12-04 |
|---|---|---|
| `.gitignore` | `(somente no repositório)` | Não se aplica |
| `README.md` | `(somente no repositório)` | Não se aplica |
| `assets/konata-arch-banner.svg` | `(somente no repositório)` | Não se aplica |
| `config/btop/btop.conf` | `~/.config/btop/btop.conf` | Existe; conteúdo idêntico ao repositório |
| `config/cava/config` | `~/.config/cava/config` | Existe; conteúdo idêntico ao repositório |
| `config/cava/shaders/bar_spectrum.frag` | `~/.config/cava/shaders/bar_spectrum.frag` | Existe; conteúdo idêntico ao repositório |
| `config/cava/shaders/eye_of_phi.frag` | `~/.config/cava/shaders/eye_of_phi.frag` | Existe; conteúdo idêntico ao repositório |
| `config/cava/shaders/northern_lights.frag` | `~/.config/cava/shaders/northern_lights.frag` | Existe; conteúdo idêntico ao repositório |
| `config/cava/shaders/orion_circle.frag` | `~/.config/cava/shaders/orion_circle.frag` | Existe; conteúdo idêntico ao repositório |
| `config/cava/shaders/orion_circle_rotate.frag` | `~/.config/cava/shaders/orion_circle_rotate.frag` | Existe; conteúdo idêntico ao repositório |
| `config/cava/shaders/orion_saturn_core.frag` | `~/.config/cava/shaders/orion_saturn_core.frag` | Existe; conteúdo idêntico ao repositório |
| `config/cava/shaders/orion_saturn_subring.frag` | `~/.config/cava/shaders/orion_saturn_subring.frag` | Existe; conteúdo idêntico ao repositório |
| `config/cava/shaders/pass_through.vert` | `~/.config/cava/shaders/pass_through.vert` | Existe; conteúdo idêntico ao repositório |
| `config/cava/shaders/spectrogram.frag` | `~/.config/cava/shaders/spectrogram.frag` | Existe; conteúdo idêntico ao repositório |
| `config/cava/shaders/winamp_line_style_spectrum.frag` | `~/.config/cava/shaders/winamp_line_style_spectrum.frag` | Existe; conteúdo idêntico ao repositório |
| `config/cava/themes/solarized_dark` | `~/.config/cava/themes/solarized_dark` | Existe; conteúdo idêntico ao repositório |
| `config/cava/themes/tricolor` | `~/.config/cava/themes/tricolor` | Existe; conteúdo idêntico ao repositório |
| `config/fastfetch/arch.txt` | `~/.config/fastfetch/arch.txt` | Existe; conteúdo idêntico ao repositório |
| `config/fastfetch/config.jsonc` | `~/.config/fastfetch/config.jsonc` | Existe; conteúdo idêntico ao repositório |
| `config/hyfetch.json` | `~/.config/hyfetch.json` | Existe; conteúdo idêntico ao repositório |
| `config/hypr/assets/wallpaper.jpg` | `~/.config/hypr/assets/wallpaper.jpg` | Existe; conteúdo idêntico ao repositório |
| `config/hypr/assets/wallpaper.png` | `~/.config/hypr/assets/wallpaper.png` | Existe; conteúdo idêntico ao repositório |
| `config/hypr/hyprland.lua` | `~/.config/hypr/hyprland.lua` | Existe; conteúdo DIFERENTE do repositório |
| `config/hypr/hyprlock.conf` | `~/.config/hypr/hyprlock.conf` | Existe; conteúdo idêntico ao repositório |
| `config/kitty/kitty.conf` | `~/.config/kitty/kitty.conf` | Existe; conteúdo DIFERENTE do repositório |
| `config/kitty/theme.conf` | `~/.config/kitty/theme.conf` | Existe; conteúdo idêntico ao repositório |
| `config/matugen/config.toml` | `~/.config/matugen/config.toml` | Existe; conteúdo idêntico ao repositório |
| `config/matugen/templates/fastfetch.jsonc` | `~/.config/matugen/templates/fastfetch.jsonc` | Existe; conteúdo idêntico ao repositório |
| `config/matugen/templates/hyprland.sh` | `~/.config/matugen/templates/hyprland.sh` | Existe; conteúdo idêntico ao repositório |
| `config/matugen/templates/kitty.conf` | `~/.config/matugen/templates/kitty.conf` | Existe; conteúdo idêntico ao repositório |
| `config/matugen/templates/ohmyposh.json` | `~/.config/matugen/templates/ohmyposh.json` | Existe; conteúdo idêntico ao repositório |
| `config/matugen/templates/ohmyposh.palette` | `~/.config/matugen/templates/ohmyposh.palette` | Existe; conteúdo idêntico ao repositório |
| `config/matugen/templates/rofi.rasi` | `~/.config/matugen/templates/rofi.rasi` | Existe; conteúdo idêntico ao repositório |
| `config/matugen/templates/waybar.css` | `~/.config/matugen/templates/waybar.css` | Existe; conteúdo idêntico ao repositório |
| `config/oh-my-posh/theme.omp.json` | `~/.config/oh-my-posh/theme.omp.json` | Existe; conteúdo DIFERENTE do repositório |
| `config/quickshell/hyprquickpaper/.gitignore` | `~/.config/quickshell/hyprquickpaper/.gitignore` | Existe; conteúdo idêntico ao repositório |
| `config/quickshell/hyprquickpaper/CONTRIBUTING.md` | `~/.config/quickshell/hyprquickpaper/CONTRIBUTING.md` | Existe; conteúdo idêntico ao repositório |
| `config/quickshell/hyprquickpaper/README.md` | `~/.config/quickshell/hyprquickpaper/README.md` | Existe; conteúdo idêntico ao repositório |
| `config/quickshell/hyprquickpaper/cache.sh` | `~/.config/quickshell/hyprquickpaper/cache.sh` | Existe; conteúdo idêntico ao repositório |
| `config/quickshell/hyprquickpaper/components/ColorsAdapter.qml` | `~/.config/quickshell/hyprquickpaper/components/ColorsAdapter.qml` | Existe; conteúdo idêntico ao repositório |
| `config/quickshell/hyprquickpaper/components/ConfigAdapter.qml` | `~/.config/quickshell/hyprquickpaper/components/ConfigAdapter.qml` | Existe; conteúdo idêntico ao repositório |
| `config/quickshell/hyprquickpaper/components/PathFinder.qml` | `~/.config/quickshell/hyprquickpaper/components/PathFinder.qml` | Existe; conteúdo idêntico ao repositório |
| `config/quickshell/hyprquickpaper/components/Persistence.qml` | `~/.config/quickshell/hyprquickpaper/components/Persistence.qml` | Existe; conteúdo idêntico ao repositório |
| `config/quickshell/hyprquickpaper/components/Selector.qml` | `~/.config/quickshell/hyprquickpaper/components/Selector.qml` | Existe; conteúdo idêntico ao repositório |
| `config/quickshell/hyprquickpaper/components/SelectorItem.qml` | `~/.config/quickshell/hyprquickpaper/components/SelectorItem.qml` | Existe; conteúdo idêntico ao repositório |
| `config/quickshell/hyprquickpaper/config.json` | `~/.config/quickshell/hyprquickpaper/config.json` | Existe; conteúdo idêntico ao repositório |
| `config/quickshell/hyprquickpaper/select.sh` | `~/.config/quickshell/hyprquickpaper/select.sh` | Existe; conteúdo idêntico ao repositório |
| `config/quickshell/hyprquickpaper/set-wallpaper.sh` | `~/.config/quickshell/hyprquickpaper/set-wallpaper.sh` | Existe; conteúdo idêntico ao repositório |
| `config/quickshell/hyprquickpaper/shell.qml` | `~/.config/quickshell/hyprquickpaper/shell.qml` | Existe; conteúdo idêntico ao repositório |
| `config/quickshell/hyprquickpaper/switch.sh` | `~/.config/quickshell/hyprquickpaper/switch.sh` | Existe; conteúdo idêntico ao repositório |
| `config/rofi/config.rasi` | `~/.config/rofi/config.rasi` | LINK SIMBÓLICO quebrado: `/home/vortex/projects/dotfiles/config/rofi/config.rasi` |
| `config/rofi/rasi_files/shared-colors.rasi` | `~/.config/rofi/rasi_files/shared-colors.rasi` | LINK SIMBÓLICO atualmente aponta para `/home/vortex/projects/dotfiles/config/rofi/rasi_files/shared-colors.rasi` |
| `config/rofi/rasi_files/shared-fonts.rasi` | `~/.config/rofi/rasi_files/shared-fonts.rasi` | Existe; conteúdo idêntico ao repositório |
| `config/rofi/rasi_files/style-2.rasi` | `~/.config/rofi/rasi_files/style-2.rasi` | Existe; conteúdo idêntico ao repositório |
| `config/systemd/user/awww.service` | `~/.config/systemd/user/awww.service` | Existe; conteúdo idêntico ao repositório |
| `config/systemd/user/default.target.wants/appimagelauncherd.service` | `~/.config/systemd/user/default.target.wants/appimagelauncherd.service` | LINK SIMBÓLICO atualmente aponta para `/usr/local/lib/systemd/user/appimagelauncherd.service` |
| `config/systemd/user/default.target.wants/awww.service` | `~/.config/systemd/user/default.target.wants/awww.service` | LINK SIMBÓLICO atualmente aponta para `/home/vortex/.config/systemd/user/awww.service` |
| `config/systemd/user/default.target.wants/mpvpaper.service` | `~/.config/systemd/user/default.target.wants/mpvpaper.service` | LINK SIMBÓLICO atualmente aponta para `/home/vortex/.config/systemd/user/mpvpaper.service` |
| `config/systemd/user/default.target.wants/restore-wallpaper.service` | `~/.config/systemd/user/default.target.wants/restore-wallpaper.service` | LINK SIMBÓLICO atualmente aponta para `/home/vortex/.config/systemd/user/restore-wallpaper.service` |
| `config/systemd/user/default.target.wants/wallpaper-cache.service` | `~/.config/systemd/user/default.target.wants/wallpaper-cache.service` | LINK SIMBÓLICO atualmente aponta para `/home/vortex/.config/systemd/user/wallpaper-cache.service` |
| `config/systemd/user/mpvpaper.service` | `~/.config/systemd/user/mpvpaper.service` | Existe; conteúdo idêntico ao repositório |
| `config/systemd/user/restore-wallpaper.service` | `~/.config/systemd/user/restore-wallpaper.service` | Existe; conteúdo idêntico ao repositório |
| `config/systemd/user/wallpaper-cache.service` | `~/.config/systemd/user/wallpaper-cache.service` | Existe; conteúdo idêntico ao repositório |
| `config/waybar/colors.css` | `~/.config/waybar/colors.css` | Existe; conteúdo DIFERENTE do repositório |
| `config/waybar/config.jsonc` | `~/.config/waybar/config.jsonc` | Existe; conteúdo idêntico ao repositório |
| `config/waybar/style.css` | `~/.config/waybar/style.css` | Existe; conteúdo idêntico ao repositório |
| `home/.zshenv` | `~/.zshenv` | Existe; conteúdo idêntico ao repositório |
| `home/.zshrc` | `~/.zshrc` | Existe; conteúdo DIFERENTE do repositório |
| `local/bin/awww-daemon-session.sh` | `~/.local/bin/awww-daemon-session.sh` | Existe; conteúdo idêntico ao repositório |
| `local/bin/mpvpaper-session.sh` | `~/.local/bin/mpvpaper-session.sh` | Existe; conteúdo idêntico ao repositório |
| `local/bin/pipes.sh` | `~/.local/bin/pipes.sh` | Existe; conteúdo idêntico ao repositório |
| `local/bin/restore-wallpaper.sh` | `~/.local/bin/restore-wallpaper.sh` | Existe; conteúdo idêntico ao repositório |
| `local/bin/saturate-fastfetch.py` | `~/.local/bin/saturate-fastfetch.py` | Existe; conteúdo idêntico ao repositório |
| `local/bin/screenshot-area.sh` | `~/.local/bin/screenshot-area.sh` | Existe; conteúdo idêntico ao repositório |
| `local/bin/start-awww.sh` | `~/.local/bin/start-awww.sh` | Existe; conteúdo idêntico ao repositório |
| `local/bin/toggle-waybar` | `~/.local/bin/toggle-waybar` | Existe; conteúdo idêntico ao repositório |
| `local/bin/update-omp-palette.py` | `~/.local/bin/update-omp-palette.py` | Existe; conteúdo idêntico ao repositório |
| `local/bin/wallpaper-random` | `~/.local/bin/wallpaper-random` | Existe; conteúdo idêntico ao repositório |

Total de arquivos rastreados nesta auditoria: **78**.

## 4. Diferenças encontradas na instalação auditada

Os seguintes arquivos existiam no destino esperado, mas tinham conteúdo
diferente da versão rastreada no Git:

- `config/hypr/hyprland.lua` → `~/.config/hypr/hyprland.lua`
- `config/kitty/kitty.conf` → `~/.config/kitty/kitty.conf`
- `config/oh-my-posh/theme.omp.json` → `~/.config/oh-my-posh/theme.omp.json`
- `config/waybar/colors.css` → `~/.config/waybar/colors.css`
- `home/.zshrc` → `~/.zshrc`

Não escolher automaticamente qual versão é a correta. Antes de restaurar,
comparar as versões e perguntar ao usuário se a diferença puder representar
uma alteração intencional. Não descartar alterações locais silenciosamente.

## 5. Links simbólicos e Rofi

Na instalação auditada, estes dois destinos estavam ligados a um clone antigo
em `~/projects/dotfiles/`:

- `~/.config/rofi/config.rasi`
- `~/.config/rofi/rasi_files/shared-colors.rasi`

Um desses links estava quebrado. Isso é um problema da instalação atual,
não faz parte do mapeamento desejado.

Na restauração, os arquivos de Rofi devem ficar diretamente nos seus
respectivos caminhos dentro de `~/.config/rofi/`. Não criar links apontando
para o clone do Git. Copiar os arquivos do repositório para os destinos
corretos, preservando os diretórios `rasi_files/`.

Os arquivos em `config/systemd/user/default.target.wants/` são links de
ativação de serviços do systemd. Inspecionar os alvos e recriá-los apenas
quando o sistema de destino usar systemd e os serviços correspondentes
estiverem instalados. Não tratar esses links como arquivos comuns.

## 6. Matugen e arquivos gerados

`~/.config/matugen/` contém a configuração e os templates-fonte.
Os arquivos em `~/.cache/` são saídas geradas e não devem ser tratados
como arquivos-fonte do repositório.

A configuração atual usa templates para:

- Kitty: template em `~/.config/matugen/templates/kitty.conf`.
- Hyprland: template em `~/.config/matugen/templates/hyprland.sh`.
- Waybar: template em `~/.config/matugen/templates/waybar.css`.
- Rofi: template em `~/.config/matugen/templates/rofi.rasi`.
- Oh My Posh: templates `ohmyposh.json` e `ohmyposh.palette`.
- Fastfetch: template em `~/.config/matugen/templates/fastfetch.jsonc`.

Os caminhos absolutos dentro de `config/matugen/config.toml` devem ser
inspecionados na restauração. Adaptar caminhos que contenham `/home/vortex/`
ao nome e ao diretório home reais do novo usuário. Em particular, conferir
o destino de saída do template Rofi: ele deve apontar para
`~/.config/rofi/rasi_files/shared-colors.rasi`, nunca para dentro do clone.

O hook `saturate-fastfetch.py` e o hook `update-omp-palette.py` dependem
dos scripts em `~/.local/bin/`. Restaurar os scripts antes de executar
esses hooks.

## 7. Systemd e compatibilidade

Os serviços em `config/systemd/user/` são específicos do systemd.
Antes de habilitá-los, inspecionar cada unidade, seus comandos, dependências
e caminhos. Não habilitar tudo automaticamente.

Se o sistema novo usar OpenRC ou outro init sem systemd, não tentar habilitar
essas unidades. Procurar uma alternativa compatível somente se o usuário
quiser manter a funcionalidade.

## 8. Ordem recomendada de restauração

1. Identificar distribuição, init, sessão gráfica, GPU e usuário.
2. Ler o README e este mapa; listar os arquivos rastreados com `git ls-files`.
3. Inspecionar dependências e versões dos programas usados.
4. Fazer backup dos destinos que já existirem.
5. Comparar arquivos existentes com os do repositório antes de sobrescrever.
6. Restaurar `config/` em `~/.config/`, respeitando os caminhos da tabela.
7. Restaurar `home/` no diretório home, preservando nomes ocultos.
8. Restaurar `local/bin/` em `~/.local/bin/` e conferir permissões executáveis.
9. Adaptar caminhos absolutos e hooks do Matugen.
10. Inspecionar os serviços antes de habilitar qualquer unidade.
11. Restaurar e testar os componentes por etapas.

## 9. Instruções para futuras IAs

- Este mapa e o conteúdo atual do Git são a referência para os destinos.
- Não inferir destinos a partir do caminho onde o repositório foi clonado.
- Não usar `~/projects/dotfiles` como destino de configuração.
- Não criar links simbólicos para dentro do clone do Git.
- Não sobrescrever arquivos diferentes sem backup e comparação.
- Não inventar dependências; inspecionar os arquivos e scripts reais.
- Não presumir que todos os programas estão instalados.
- Não habilitar serviços sem verificar o init e as dependências.
- Preservar permissões executáveis dos scripts.
- Se houver dúvida sobre uma alteração local, perguntar antes de descartá-la.

## 10. Limites deste inventário

Este documento descreve os arquivos rastreados pelo Git e os destinos
esperados. Não significa que todos os programas estejam instalados ou que
todos os componentes sejam obrigatórios. Configurações geradas, arquivos
não rastreados e dependências externas precisam ser identificados durante
a restauração.
