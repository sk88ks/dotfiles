autoload -Uz compinit
compinit -u

zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*' ignore-parents parent pwd ..
zstyle ':completion:*:sudo:*' command-path \
  /opt/homebrew/sbin /opt/homebrew/bin \
  /usr/local/sbin /usr/local/bin \
  /usr/sbin /usr/bin /sbin /bin

fpath=(/usr/local/share/zsh-completions $fpath)
fpath+=("$HOME/.zfunc")

if [[ -d /opt/homebrew/share/zsh/site-functions ]]; then
  fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
fi
