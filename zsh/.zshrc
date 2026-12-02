DISABLE_AUTO_UPDATE="true"
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="jovial"

# ⚡ Disable vi-mode cursor shape changes (we force block in kitty)
typeset -g VI_MODE_SET_CURSOR=false
# Neuter vi-mode's cursor function entirely
function _vi-mode-set-cursor-shape-for-keymap() { return 0; }

# ⚡ Plugins
plugins=(
  git
  zsh-autosuggestions
  fast-syntax-highlighting
  # zsh-syntax-highlighting
)
source $ZSH/oh-my-zsh.sh

# ─────────────────────────────────────
# Kitty cursor fix: force steady block on EVERY prompt
# ─────────────────────────────────────
if [[ $TERM == "xterm-kitty" || $TERM == "xterm-256color" ]]; then
  # Initial set
  printf '\e[2 q'
  # Reset before each prompt (covers vi-mode, plugins, etc.)
  function _kitty_force_block_cursor() { printf '\e[2 q'; }
  precmd_functions+=(_kitty_force_block_cursor)
fi

# =========================
# ⚡ Lazy loading helpers
# =========================

# zoxide solo cuando lo usás
_zoxide_lazy_load() {
  unfunction z zi 2>/dev/null
  eval "$(zoxide init zsh)"
}
z()  { _zoxide_lazy_load; z "$@"; }
zi() { _zoxide_lazy_load; zi "$@"; }

# bun lazy load
_bun_lazy_load() {
  [ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"
}
alias bun="_bun_lazy_load && bun"

# =========================
# ⚡ Config liviana
# =========================

# dircolors solo si existe
[[ -f ~/.dir_colors ]] && eval "$(dircolors ~/.dir_colors)"
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=gray"

# PATHs
export PATH="$HOME/.opencode/bin:$PATH"
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# env externo (esto puede ser lento → opcional lazy)
[ -f "$HOME/.local/bin/env" ] && source "$HOME/.local/bin/env"

# =========================
# ⚡ Aliases
# =========================

alias ls="lsd --oneline"
alias ll="lsd --all --online"
alias cat="bat"
alias enable_bluetooth="sudo systemctl enable bluetooth.service"
alias enable_cups="sudo systemctl enable cups.service & sudo systemctl enable cups.socket"
alias enable_avahi="sudo systemctl enable avahi-daemon.service & sudo systemctl enable avahi-daemon.socket"
alias rm_horphans="sudo pacman -Rns $(pacman -Qtdq)"
alias git_ssh_school="git remote set-url origin git@github_school:LupFede/"
alias git_ssh_work="git remote set-url origin git@github_work:FedeLupianez/"
alias gs="git status --short"
alias gc="git commit -m "
alias ga="git add "
alias gd="git diff ."
alias gpu="git pull"

bindkey '^H' backward-kill-word

openf(){
    eval "dir=\$echo $PWD"
    xdg-open "${dir}"
}

copyfile() {
    [[ -f "$1" ]] || {
        echo "archivo no encontrado: $1"
        return 1
    }

    wl-copy < "$1"
    echo "file copied"
}

# bun completions
[ -s "/home/fede/.bun/_bun" ] && source "/home/fede/.bun/_bun"

export PATH=$PATH:/usr/local/go/bin
export PATH="$PATH:$(go env GOPATH)/bin"

# Pi
export PATH="/home/fede/.pi/agent/bin:$PATH"
export PATH="${HOME}/.local/bin":${PATH}
