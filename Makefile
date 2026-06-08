SHELL := /bin/bash

.PHONY: install install-dry-run brew doctor nvim-sync nvim-check nvim-treesitter zsh-check

install:
	./scripts/install.sh

install-dry-run:
	./scripts/install.sh --dry-run

brew:
	brew bundle --file Brewfile

doctor:
	./scripts/doctor.sh

nvim-sync:
	nvim --headless "+Lazy! sync" +qa

nvim-check:
	nvim --headless "+checkhealth" +qa

nvim-treesitter:
	nvim --headless "+TSInstallSync bash dockerfile go gomod gosum json lua markdown python terraform toml typescript vim vimdoc yaml" +qa

zsh-check:
	zsh -n .zshenv
	zsh -n .zprofile
	zsh -n .zshrc
	zsh -n .zlogin
	zsh -n .zlogout
	for file in .config/zsh/*.zsh; do zsh -n "$$file"; done
