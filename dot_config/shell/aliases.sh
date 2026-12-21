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

# Buscar archivos con preview y abrirlos en nvim
alias fz='nvim $(fzf -m --preview="bat --color=always {}")'
