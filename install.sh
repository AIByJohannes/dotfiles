#!/bin/bash

DOTFILES_DIR="$HOME/.dotfiles"

echo "Installing dotfiles..."

# Create .zshrc symlink
if [ -L "$HOME/.zshrc" ]; then
    echo "~/.zshrc symlink already exists, skipping"
elif [ -f "$HOME/.zshrc" ]; then
    echo "~/.zshrc exists as a file, backing up to ~/.zshrc.bak"
    mv "$HOME/.zshrc" "$HOME/.zshrc.bak"
    ln -s "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
    echo "Created ~/.zshrc symlink"
else
    ln -s "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
    echo "Created ~/.zshrc symlink"
fi

# Create .bashrc symlink
if [ -L "$HOME/.bashrc" ]; then
    echo "~/.bashrc symlink already exists, skipping"
elif [ -f "$HOME/.bashrc" ]; then
    echo "~/.bashrc exists as a file, backing up to ~/.bashrc.bak"
    mv "$HOME/.bashrc" "$HOME/.bashrc.bak"
    ln -s "$DOTFILES_DIR/.bashrc" "$HOME/.bashrc"
    echo "Created ~/.bashrc symlink"
else
    ln -s "$DOTFILES_DIR/.bashrc" "$HOME/.bashrc"
    echo "Created ~/.bashrc symlink"
fi

# Create fastfetch config symlink
mkdir -p "$HOME/.config/fastfetch"
if [ -L "$HOME/.config/fastfetch/config.jsonc" ]; then
    echo "~/.config/fastfetch/config.jsonc symlink already exists, skipping"
elif [ -f "$HOME/.config/fastfetch/config.jsonc" ]; then
    echo "~/.config/fastfetch/config.jsonc exists, backing up to config.jsonc.bak"
    mv "$HOME/.config/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc.bak"
    ln -s "$DOTFILES_DIR/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"
    echo "Created ~/.config/fastfetch/config.jsonc symlink"
else
    ln -s "$DOTFILES_DIR/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"
    echo "Created ~/.config/fastfetch/config.jsonc symlink"
fi

# Create zsh history file if it doesn't exist
if [ ! -f "$HOME/.zshhistory" ]; then
    touch "$HOME/.zshhistory"
    echo "Created ~/.zshhistory"
fi

echo "Done!"
