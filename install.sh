#!/usr/bin/env bash

# Dotfiles installation script
# Creates symlinks from dotfiles repo to their proper locations

set -e

DOTFILES_DIR="$HOME/dotfiles"
BACKUP_DIR="$HOME/dotfiles_backup_$(date +%Y%m%d_%H%M%S)"

echo "🔧 Installing dotfiles..."
echo "📁 Dotfiles directory: $DOTFILES_DIR"

# Function to create symlink with backup
link_file() {
    local src="$1"
    local dest="$2"

    # If destination exists and is not a symlink, back it up
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
        echo "📦 Backing up existing file: $dest"
        mkdir -p "$BACKUP_DIR"
        mv "$dest" "$BACKUP_DIR/"
    fi

    # Remove existing symlink if it exists
    if [ -L "$dest" ]; then
        rm "$dest"
    fi

    # Create parent directory if needed
    mkdir -p "$(dirname "$dest")"

    # Create symlink
    ln -s "$src" "$dest"
    echo "✓ Linked: $dest -> $src"
}

# Link Hammerspoon config
link_file "$DOTFILES_DIR/hammerspoon/init.lua" "$HOME/.hammerspoon/init.lua"

# Future configs can be added here:
# link_file "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
# link_file "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"

echo ""
echo "✨ Installation complete!"
if [ -d "$BACKUP_DIR" ]; then
    echo "📦 Backups saved to: $BACKUP_DIR"
fi
echo ""
echo "Next steps:"
echo "  - Reload Hammerspoon: open -g 'hammerspoon://reload'"
echo "  - Add more configs to $DOTFILES_DIR"
