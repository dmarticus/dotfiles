#!/bin/sh
#
# Oh My Zsh is kept for its plugins only; starship owns the prompt and
# fonts come from the font-symbols-only-nerd-font cask.

if [ -d "$HOME/.oh-my-zsh" ]; then
    echo "oh-my-zsh already installed."
    exit 0
fi

KEEP_ZSHRC=yes RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/robbyrussell/oh-my-zsh/master/tools/install.sh)"
