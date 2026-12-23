# Environment shared by zsh and bash

# Emacs in the terminal; starts the server if it isn't running
export EDITOR="emacsclient -t"
export VISUAL="emacsclient -t"
export ALTERNATE_EDITOR=""
case ":$PATH:" in
  *":$HOME/.config/emacs/bin:"*) ;;
  *) export PATH="$PATH:$HOME/.config/emacs/bin" ;;
esac

# Android and Java
export ANDROID_HOME="$HOME/Library/Android/sdk"
export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home"
case ":$PATH:" in
  *":$ANDROID_HOME/platform-tools:"*) ;;
  *) export PATH="$PATH:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools" ;;
esac

# Node
export NVM_DIR="$HOME/.nvm"
# Use the default version right away; full nvm loads the first time you call it
if [ -r "$NVM_DIR/alias/default" ]; then
  _node_bin=$(ls -d "$NVM_DIR/versions/node/v$(cat "$NVM_DIR/alias/default")".*/bin 2>/dev/null | sort -V | tail -1)
  [ -n "$_node_bin" ] && export PATH="$_node_bin:$PATH"
  unset _node_bin
fi
nvm() {
  unset -f nvm
  . "$NVM_DIR/nvm.sh" --no-use
  nvm "$@"
}

# Credentials: kept out of the dotfiles, never in git
[ -r "$HOME/.secrets.sh" ] && . "$HOME/.secrets.sh"

# Only use the Claude plan: with this key set, tools bill the API per use
unset ANTHROPIC_API_KEY
