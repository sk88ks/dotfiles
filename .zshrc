if [[ -r "${ZDOTDIR:-$HOME}/.zshenv" ]]; then
  source "${ZDOTDIR:-$HOME}/.zshenv"
fi

if [[ -r "${ZDOTDIR:-$HOME}/.zprofile" ]]; then
  source "${ZDOTDIR:-$HOME}/.zprofile"
fi

for file in \
  "$XDG_CONFIG_HOME/zsh/path.zsh" \
  "$XDG_CONFIG_HOME/zsh/history.zsh" \
  "$XDG_CONFIG_HOME/zsh/keybindings.zsh" \
  "$XDG_CONFIG_HOME/zsh/completion.zsh" \
  "$XDG_CONFIG_HOME/zsh/languages.zsh" \
  "$XDG_CONFIG_HOME/zsh/aliases.zsh" \
  "$XDG_CONFIG_HOME/zsh/functions.zsh" \
  "$XDG_CONFIG_HOME/zsh/prompt.zsh" \
  "$XDG_CONFIG_HOME/zsh/local.zsh"; do
  [[ -r "$file" ]] && source "$file"
done
