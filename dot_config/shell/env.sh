# Entorno compartido por zsh y bash

# Emacs en la terminal; si el servidor no está corriendo, lo arranca
export EDITOR="emacsclient -t"
export VISUAL="emacsclient -t"
export ALTERNATE_EDITOR=""
case ":$PATH:" in
  *":$HOME/.config/emacs/bin:"*) ;;
  *) export PATH="$PATH:$HOME/.config/emacs/bin" ;;
esac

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
  [ -n "$_node_bin" ] && export PATH="$_node_bin:$PATH"
  unset _node_bin
fi
nvm() {
  unset -f nvm
  . "$NVM_DIR/nvm.sh" --no-use
  nvm "$@"
}

# Credenciales: fuera de los dotfiles, nunca en git
[ -r "$HOME/.secrets.sh" ] && . "$HOME/.secrets.sh"
