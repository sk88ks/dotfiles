#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
ZDOT_HOME="${ZDOTDIR:-$HOME}"
STATUS=0

pass() {
  printf 'ok: %s\n' "$1"
}

fail() {
  printf 'missing: %s\n' "$1"
  STATUS=1
}

check_command() {
  local command="$1"

  if command -v "$command" >/dev/null 2>&1; then
    pass "$command"
  else
    fail "$command"
  fi
}

check_link() {
  local src="$1"
  local dest="$2"

  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    pass "$dest -> $src"
  else
    fail "$dest -> $src"
  fi
}

check_file() {
  local path="$1"

  if [ -f "$path" ]; then
    pass "$path"
  else
    fail "$path"
  fi
}

echo "Commands"
for command in brew git gh nvim starship rg fd fzf jq yazi go nodenv uv; do
  check_command "$command"
done

echo
echo "Home links"
for rcfile in "$ROOT"/.zlogin "$ROOT"/.zlogout "$ROOT"/.zprofile "$ROOT"/.zshenv "$ROOT"/.zshrc; do
  name="$(basename "$rcfile")"
  check_link "$rcfile" "$ZDOT_HOME/$name"
done

check_link "$ROOT/.gitconfig" "$HOME/.gitconfig"
check_link "$ROOT/.config/cmux" "$CONFIG_HOME/cmux"
check_link "$ROOT/.config/ghostty" "$CONFIG_HOME/ghostty"
check_link "$ROOT/.config/karabiner/karabiner.json" "$CONFIG_HOME/karabiner/karabiner.json"
check_link "$ROOT/.config/nvim" "$CONFIG_HOME/nvim"
check_link "$ROOT/.config/peco" "$CONFIG_HOME/peco"
check_link "$ROOT/.config/starship.toml" "$CONFIG_HOME/starship.toml"

for file in "$ROOT"/.config/zsh/*.zsh; do
  name="$(basename "$file")"
  check_link "$file" "$CONFIG_HOME/zsh/$name"
done

check_file "$CONFIG_HOME/zsh/local.zsh"

echo
echo "Language runtimes"
if command -v nodenv >/dev/null 2>&1; then
  if nodenv versions --bare 2>/dev/null | grep -q .; then
    pass "nodenv has installed Node versions"
  else
    fail "nodenv has no installed Node versions"
  fi
fi

if command -v uv >/dev/null 2>&1; then
  pass "uv is available for Python projects"
fi

exit "$STATUS"
