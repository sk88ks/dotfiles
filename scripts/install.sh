#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BACKUP_DIR="${HOME}/.dotfiles-backup/$(date +%Y%m%d%H%M%S)"
CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
ZDOT_HOME="${ZDOTDIR:-$HOME}"
DRY_RUN=0

if [ "${1:-}" = "--dry-run" ]; then
  DRY_RUN=1
fi

run() {
  if [ "$DRY_RUN" -eq 1 ]; then
    printf 'dry-run:'
    printf ' %q' "$@"
    printf '\n'
    return
  fi

  "$@"
}

backup() {
  local dest="$1"
  run mkdir -p "$BACKUP_DIR"
  run mv "$dest" "$BACKUP_DIR/"
  echo "backed up $dest to $BACKUP_DIR"
}

ensure_real_dir() {
  local dir="$1"

  if [ -L "$dir" ]; then
    backup "$dir"
  fi

  run mkdir -p "$dir"
}

link_path() {
  local src="$1"
  local dest="$2"

  run mkdir -p "$(dirname "$dest")"

  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    return
  fi

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    backup "$dest"
  fi

  run ln -s "$src" "$dest"
  echo "linked $dest -> $src"
}

for rcfile in "$ROOT"/.zlogin "$ROOT"/.zlogout "$ROOT"/.zprofile "$ROOT"/.zshenv "$ROOT"/.zshrc; do
  name="$(basename "$rcfile")"
  link_path "$rcfile" "$ZDOT_HOME/$name"
done

ensure_real_dir "$CONFIG_HOME"
ensure_real_dir "$CONFIG_HOME/zsh"
ensure_real_dir "$CONFIG_HOME/karabiner"

link_path "$ROOT/.config/cmux" "$CONFIG_HOME/cmux"
link_path "$ROOT/.config/ghostty" "$CONFIG_HOME/ghostty"
link_path "$ROOT/.config/nvim" "$CONFIG_HOME/nvim"
link_path "$ROOT/.config/peco" "$CONFIG_HOME/peco"
link_path "$ROOT/.config/starship.toml" "$CONFIG_HOME/starship.toml"
link_path "$ROOT/.config/karabiner/karabiner.json" "$CONFIG_HOME/karabiner/karabiner.json"

for file in "$ROOT"/.config/zsh/*.zsh; do
  name="$(basename "$file")"
  link_path "$file" "$CONFIG_HOME/zsh/$name"
done

link_path "$ROOT/.config/zsh/local.zsh.example" "$CONFIG_HOME/zsh/local.zsh.example"

link_path "$ROOT/.gitconfig" "$HOME/.gitconfig"

if [ ! -f "$CONFIG_HOME/zsh/local.zsh" ]; then
  run cp "$ROOT/.config/zsh/local.zsh.example" "$CONFIG_HOME/zsh/local.zsh"
  echo "created $CONFIG_HOME/zsh/local.zsh"
fi
