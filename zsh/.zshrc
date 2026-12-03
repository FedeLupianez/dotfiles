# ═══════════════════════════════════════════════
# PLUGINS — Direct source (no plugin manager overhead)
# ═══════════════════════════════════════════════

# zsh-autosuggestions
source ~/.local/share/zinit/plugins/zsh-users---zsh-autosuggestions/zsh-autosuggestions.zsh
_zsh_autosuggest_start

# fast-syntax-highlighting
source ~/.local/share/zinit/plugins/zdharma-continuum---fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh

# Theme jovial (direct source)
source ~/.local/share/zinit/plugins/zthxxx---jovial/jovial.zsh-theme

# ═══════════════════════════════════════════════
# VI MODE — Disable cursor shape changes
# ═══════════════════════════════════════════════
typeset -g VI_MODE_SET_CURSOR=false
function _vi-mode-set-cursor-shape-for-keymap() { return 0; }

# ═══════════════════════════════════════════════
# KITTY CURSOR FIX — Force steady block on EVERY prompt
# ═══════════════════════════════════════════════
if [[ $TERM == "xterm-kitty" || $TERM == "xterm-256color" ]]; then
  printf '\e[2 q'
  function _kitty_force_block_cursor() { printf '\e[2 q'; }
  precmd_functions+=(_kitty_force_block_cursor)
fi

# ═══════════════════════════════════════════════
# LAZY LOADING HELPERS
# ═══════════════════════════════════════════════

# zoxide solo cuando lo usás (zoxide init crea z y zi)
_zoxide_lazy_load() {
  unfunction z zix 2>/dev/null
  eval "$(zoxide init zsh)"
}
z()  { _zoxide_lazy_load; z "$@"; }
zix() { _zoxide_lazy_load; zix "$@"; }

# bun lazy load
_bun_lazy_load() {
  unfunction bun _bun_lazy_load 2>/dev/null
  [ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"
}
alias bun="_bun_lazy_load && bun"

# .local/bin/env lazy load (puede ser lento)
_local_env_lazy_load() {
  unfunction _local_env_lazy_load 2>/dev/null
  [ -f "$HOME/.local/bin/env" ] && source "$HOME/.local/bin/env"
}
for _cmd in pi; do
  alias $_cmd="_local_env_lazy_load && $_cmd"
done
unset _cmd

# ═══════════════════════════════════════════════
# CONFIG LIVIANA
# ═══════════════════════════════════════════════

# dircolors solo si existe (eval una vez, cacheado)
if [[ -f ~/.dir_colors ]]; then
  eval "$(dircolors ~/.dir_colors)"
fi
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=gray"

# PATHs (consolidados, sin subshells)
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export PATH="/home/fede/.pi/agent/bin:$PATH"
export PATH="${HOME}/.local/bin:$PATH"
export PATH="$PATH:/usr/local/go/bin"
export GOPATH="${GOPATH:-$(go env GOPATH)}"
export PATH="$PATH:$GOPATH/bin"

# ═══════════════════════════════════════════════
# ALIASES
# ═══════════════════════════════════════════════

alias ls="lsd --oneline"
alias ll="lsd --all --oneline"
alias cat="bat"
alias enable_bluetooth="sudo systemctl enable bluetooth.service"
alias enable_cups="sudo systemctl enable cups.service & sudo systemctl enable cups.socket"
alias enable_avahi="sudo systemctl enable avahi-daemon.service & sudo systemctl enable avahi-daemon.socket"
alias rm_horphans="sudo pacman -Rns $(pacman -Qtdq)"
alias git_ssh_school="git remote set-url origin git@github_school:LupFede/"
alias git_ssh_work="git remote set-url origin git@github_work:FedeLupianez/"
alias gs="git status --short"
gc() { git commit -m "$*"; }
alias ga="git add "
alias gp="git push"
alias gd="git diff ."
alias gpu="git pull"

bindkey '^H' backward-kill-word

openf() { xdg-open "$PWD"; }

copyfile() {
    [[ -f "$1" ]] || {
        echo "archivo no encontrado: $1"
        return 1
    }
    wl-copy < "$1"
    echo "file copied"
}
