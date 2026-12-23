# Aliases shared by zsh and bash

# Git (from bashbunni)
alias g="git"
alias gs="git status"
alias gd="git diff"
alias ga="git add"
alias gc="git commit -m"
alias gp="git pull"
alias latest="git describe --tags --abbrev=0"

# Tmux: ta <name> attaches to the session or creates it
alias ta="tmux new -A -s"

# Emacs: e opens in the terminal, em in a window
alias e="emacsclient -t"
alias em="emacsclient -c -n"

# Find files with a preview and open them in Emacs
fz() {
  local files
  files=$(fzf -m --preview="bat --color=always {}") || return
  printf '%s\n' "$files" | tr '\n' '\0' | xargs -0 -o emacsclient -t
}

# Parallel agents, one git worktree each
alias wm='workmux'
