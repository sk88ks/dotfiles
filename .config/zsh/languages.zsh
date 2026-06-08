if command -v nodenv >/dev/null 2>&1; then
  eval "$(nodenv init -)"
fi

if command -v go >/dev/null 2>&1; then
  export GOROOT=${GOROOT:-$(go env GOROOT 2>/dev/null)}
fi

if command -v brew >/dev/null 2>&1 && brew --prefix openssl@3 >/dev/null 2>&1; then
  export CFLAGS="-I$(brew --prefix openssl@3)/include ${CFLAGS:-}"
  export LDFLAGS="-L$(brew --prefix openssl@3)/lib ${LDFLAGS:-}"
  export CONFIGURE_OPTS="--with-openssl=$(brew --prefix openssl@3) ${CONFIGURE_OPTS:-}"
fi
