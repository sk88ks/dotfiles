# dotfiles

Personal dotfiles for macOS-oriented development.

## Setup

Fresh Mac bootstrap:

```sh
xcode-select --install
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"
mkdir -p ~/work/src/github.com/sk88ks
git clone https://github.com/sk88ks/dotfiles ~/work/src/github.com/sk88ks/dotfiles
cd ~/work/src/github.com/sk88ks/dotfiles
make brew
make install-dry-run
make install
```

On a company-managed Mac, install GUI apps such as cmux, Ghostty, Karabiner, and Raycast through the approved channel when required. This repository manages their config files, not the app distribution policy.

Keep company-specific values, access tokens, and machine-local paths out of git. Put them in:

```sh
~/.config/zsh/local.zsh
```

After `make brew`, install a Node version for Mason-managed npm language servers:

```sh
nodenv install --list
nodenv install <version>
nodenv global <version>
nodenv rehash
```

Then finish editor setup and verify the machine:

```sh
make nvim-sync
make nvim-treesitter
make doctor
```

Install Homebrew packages:

```sh
make brew
```

Install symlinks:

```sh
make install-dry-run
make install
```

Machine-specific shell settings belong in:

```sh
~/.config/zsh/local.zsh
```

`local.zsh` is ignored by git. Use `.config/zsh/local.zsh.example` as the template.

`make install` replaces `~/.gitconfig` with the repository `.gitconfig` after backing up the existing file.

Managed XDG config paths:

- `~/.config/cmux`
- `~/.config/ghostty`
- `~/.config/karabiner/karabiner.json`
- `~/.config/nvim`
- `~/.config/peco`
- `~/.config/starship.toml`
- `~/.config/zsh`

## Shell

Zsh uses plain runcom files at the repository root and custom settings under `.config/zsh`:

- `.zshenv`
- `.zprofile`
- `.zshrc`
- `.zlogin`
- `.zlogout`
- `path.zsh`
- `history.zsh`
- `keybindings.zsh`
- `completion.zsh`
- `languages.zsh`
- `aliases.zsh`
- `functions.zsh`
- `prompt.zsh`
- `local.zsh`

Legacy Prezto, Vim, tmux, Alacritty, and Hyper configs were removed after migrating to plain Zsh, Neovim, Starship, and cmux.

## Neovim

Neovim now uses `init.lua` and `lazy.nvim`. The legacy Vimscript setup is preserved at `.config/nvim/init.legacy.vim`.

Useful commands:

```sh
make nvim-sync
make nvim-treesitter
make nvim-check
make zsh-check
make doctor
```

Language servers are installed and enabled by Mason. Node.js is expected to be managed by nodenv, so install and select a Node version before asking Mason to install npm-based servers. Python project environments are expected to be managed with uv. Formatters and runtime tools such as `go`, `uv`, `ruff`, `stylua`, and `prettier` are managed by Homebrew through `Brewfile`.

The new setup keeps the old editing habits where practical:

- Space leader
- `jj` exits insert mode
- search results recenter with `zz`
- `<leader>jd`, `<leader>jv`, `<leader>rn`, and related LSP mappings
- terminal mappings under `<leader>t`

## Notes

Old UltiSnips snippets are still kept under `.config/nvim/snippets/UltiSnips`, but the new config uses LuaSnip and friendly-snippets. Migrate personal snippets gradually instead of blocking the editor migration on snippet format conversion.
