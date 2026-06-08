typeset -U path PATH

export NODENV_ROOT=${NODENV_ROOT:-$HOME/.nodenv}
export GOPATH=${GOPATH:-$HOME/work}

path=(
  "$HOME/.local/bin"
  "$HOME/.local/share/uv/tools"
  "$HOME/.local/share/uv/tools/bin"
  "$HOME/bin"
  "$HOME/work/bin"
  "$HOME/work/src/github.com/flutter/flutter/bin"
  "$HOME/go/bin"
  "$NODENV_ROOT/bin"
  "$NODENV_ROOT/shims"
  /opt/homebrew/bin
  /opt/homebrew/sbin
  /usr/local/bin
  /usr/local/sbin
  $path
)
