if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

if [[ -r /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
elif [[ -r /usr/local/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source /usr/local/share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

if [[ -r /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
elif [[ -r /usr/local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /usr/local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

title() { export TITLE_OVERRIDDEN=1; echo -en "\e]0;$*\a"; }
autotitle() { export TITLE_OVERRIDDEN=0; }
overridden() { [[ $TITLE_OVERRIDDEN == 1 ]]; }
gitDirty() { [[ $(git status 2>/dev/null | grep -o '\w\+' | tail -n1) != ("clean"|"") ]] && echo "*"; }

autotitle

autoload -Uz add-zsh-hook

_dotfiles_title_precmd() {
  if overridden; then return; fi
  cwd=${$(pwd)##*/}
  print -Pn "\e]0;$cwd$(gitDirty)\a"
}

_dotfiles_title_preexec() {
  if overridden; then return; fi
  printf "\033]0;%s\a" "${1%% *} | $cwd$(gitDirty)"
}

add-zsh-hook precmd _dotfiles_title_precmd
add-zsh-hook preexec _dotfiles_title_preexec
