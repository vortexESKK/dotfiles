export PATH="$HOME/.local/bin:$PATH"
if (( $+commands[oh-my-posh] )) && [[ -f "$HOME/.config/oh-my-posh/theme.omp.json" ]]; then
    oh-my-posh enable reload
    eval "$(oh-my-posh init zsh --config "$HOME/.config/oh-my-posh/theme.omp.json")"
fi

# Canal exclusivo desta sessão
MATUGEN_FIFO="$HOME/.cache/matugen/omp-refresh-$$"
[[ -p "$MATUGEN_FIFO" ]] || mkfifo "$MATUGEN_FIFO"
exec {MATUGEN_FD}<>"$MATUGEN_FIFO"

__matugen_refresh() {
    local fd="$1"
    local message
    IFS= read -r -u "$fd" message || return 0
    (( $+functions[omp_repaint_prompt] )) && omp_repaint_prompt
    zle reset-prompt
    zle -R
}

zle -N __matugen_refresh
zle -F -w "$MATUGEN_FD" __matugen_refresh

zshexit() {
    zle -F "$MATUGEN_FD" 2>/dev/null
    rm -f "$MATUGEN_FIFO"
}


# Fastfetch: sempre usar a configuração do dotfiles
fastfetch() {
    command /usr/bin/fastfetch --config "$HOME/.config/fastfetch/config.jsonc" "$@"
}

# Pokémon Colorscripts
if command -v pokemon-colorscripts >/dev/null 2>&1; then
    pokemon-colorscripts -r --shiny --no-title
fi
