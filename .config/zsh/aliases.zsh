alias ll="ls -Gal"
alias nv="nvim"

if command -v yazi >/dev/null 2>&1; then
  alias y="yazi"
fi

if command -v gsed >/dev/null 2>&1; then
  alias sed="gsed"
fi

if command -v hub >/dev/null 2>&1; then
  function git() {
    hub "$@"
  }
fi
