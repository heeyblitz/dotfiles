# Aliases compartidos por zsh y bash

# Git (de bashbunni)
alias g="git"
alias gs="git status"
alias gd="git diff"
alias ga="git add"
alias gc="git commit -m"
alias gp="git pull"
alias latest="git describe --tags --abbrev=0"

# Tmux: ta <nombre> entra a la sesión o la crea
alias ta="tmux new -A -s"

# Emacs: e abre en la terminal, em en una ventana
alias e="emacsclient -t"
alias em="emacsclient -c -n"

# Buscar archivos con preview y abrirlos en Emacs
fz() {
  local files
  files=$(fzf -m --preview="bat --color=always {}") || return
  printf '%s\n' "$files" | tr '\n' '\0' | xargs -0 -o emacsclient -t
}
