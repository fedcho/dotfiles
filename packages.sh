#!/usr/bin/env bash
set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
	echo "Installing Homebrew..."
	/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
	eval "$(/opt/homebrew/bin/brew shellenv)"
fi

if ! command -v mise >/dev/null 2>&1; then
	echo "Installing Mise..."
	curl -fsSL https://mise.run | sh
fi

echo "Installing brew packages..."

# shells
brew install fish
brew install powerlevel10k
brew install zsh-autosuggestions 
brew install zsh-fast-syntax-highlighting
brew install zsh-vi-mode

# command-line tools
brew install fzf
brew install gh
brew install worktrunk
brew install jq
brew install ripgrep
brew install trash
brew install tree
brew install entr
brew install zoxide
brew install fd
brew install bat

# terminal apps
brew install neovim
brew install tmux
brew install pgcli
brew install yazi
brew install btop
brew install opencode
brew install hunk

# dev
brew install stylua
brew install tree-sitter-cli

# package managers
brew install fisher

# containers
brew install docker
brew install colima
brew install kubectl
brew install derailed/k9s/k9s

# fonts
brew install --cask font-symbols-only-nerd-font	

# apps
brew install --cask wezterm
brew install --cask omniwm
brew install --cask homerow
brew install --cask spotify
brew install --cask raycast
brew install --cask appcleaner
brew install --cask google-chrome
brew install --cask slack
