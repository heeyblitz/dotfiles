# Entorno compartido por zsh y bash

export EDITOR="nvim"
export VISUAL="nvim"

# Android y Java
export ANDROID_HOME="$HOME/Library/Android/sdk"
export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home"
case ":$PATH:" in
  *":$ANDROID_HOME/platform-tools:"*) ;;
  *) export PATH="$PATH:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools" ;;
esac

# Node
export NVM_DIR="$HOME/.nvm"
# Usa la versión default al instante; nvm completo se carga la primera vez que lo llamas
if [ -r "$NVM_DIR/alias/default" ]; then
  _node_bin=$(ls -d "$NVM_DIR/versions/node/v$(cat "$NVM_DIR/alias/default")".*/bin 2>/dev/null | sort -V | tail -1)
  case ":$PATH:" in
    *":$NVM_DIR/versions/node/"*) ;;
    *) [ -n "$_node_bin" ] && export PATH="$_node_bin:$PATH" ;;
  esac
  unset _node_bin
fi
nvm() {
  unset -f nvm
  . "$NVM_DIR/nvm.sh" --no-use
  nvm "$@"
}

# Credenciales: fuera de los dotfiles, nunca en git
[ -r "$HOME/.secrets.sh" ] && . "$HOME/.secrets.sh"
