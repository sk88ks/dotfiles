if command -v ghq >/dev/null 2>&1 && command -v peco >/dev/null 2>&1; then
  function peco-src() {
    local selected_dir
    selected_dir=$(ghq list -p | peco --query "$LBUFFER")
    if [ -n "$selected_dir" ]; then
      BUFFER="cd ${selected_dir}"
      zle accept-line
    fi
    zle clear-screen
  }
  zle -N peco-src
  bindkey "^p" peco-src
fi

if command -v peco >/dev/null 2>&1; then
  function peco_select_history() {
    local tac
    if command -v tac >/dev/null 2>&1; then
      tac="tac"
    else
      tac="tail -r"
    fi
    BUFFER=$(fc -l -n 1 | eval "$tac" | peco --query "$LBUFFER")
    CURSOR=$#BUFFER
    zle clear-screen
  }
  zle -N peco_select_history
  bindkey "^r" peco_select_history
fi

if command -v tag >/dev/null 2>&1; then
  export TAG_CMD_FMT_STRING="nv {{.Filename}} +{{.LineNumber}}"
  export TAG_SEARCH_PROG=ag
  function tag() {
    command tag "$@"
    source "${TAG_ALIAS_FILE:-/tmp/tag_aliases}" 2>/dev/null
  }
  alias ag=tag
fi
