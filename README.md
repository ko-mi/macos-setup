# Dotfiles

Personal configuration files for macOS setup.

## Contents

- **Hammerspoon** - Window management and app launcher configuration

## Quick Setup

```bash
git clone <your-repo-url> ~/dotfiles
cd ~/dotfiles
./install.sh
```

## Components

### Hammerspoon

Window management and keyboard shortcuts using a hyperkey (Cmd+Ctrl+Alt+Shift).

**Installation:**
```bash
brew install hammerspoon
```

**Key Bindings:**

| Shortcut | Action |
|----------|--------|
| `Hyper+S` | Launch/Focus Spotify |
| `Hyper+T` | Launch/Focus Terminal |
| `Hyper+C` | Launch/Focus Cursor |
| `Hyper+D` | Launch/Focus Telegram |
| `Hyper+W` | Launch/Focus WhatsApp |
| `Hyper+A` | Launch/Focus Arc |
| `Hyper+O` | Launch/Focus Obsidian |
| `Hyper+L` | Launch/Focus Linear |
| `Hyper+N` | Launch/Focus Notes |
| `Hyper+X` | Launch/Focus Calendar |
| `Hyper+G` | Launch/Focus Settings |
| `Hyper+P` | Launch/Focus Passwords |
| `Hyper+Q` | Launch/Focus Calculator |
| | |
| `Hyper+1` | Cycle Arc windows |
| `Hyper+2` | Cycle Cursor windows |
| `Hyper+3` | Cycle Terminal windows |
| `Hyper+4` | Cycle Obsidian windows |
| | |
| `Hyper+←` | Move window to previous monitor |
| `Hyper+→` | Move window to next monitor |
| `Hyper+M` | Maximize window |
| `Hyper+H` | Minimize window |
| | |
| `Hyper+R` | Reload Hammerspoon config |

**Features:**
- Automatically un-minimizes windows when focusing apps
- Unhides hidden apps (Cmd+H)
- Smart window cycling with visual feedback
- Prevents closing windows (use minimize instead for easy restore)

### Terminal Setup (Coming Soon)

- Shell configuration (zsh)
- Aliases and functions
- Prompt customization

## Manual Installation

If you prefer not to use the install script:

```bash
# Hammerspoon
ln -s ~/dotfiles/hammerspoon/init.lua ~/.hammerspoon/init.lua
```

## Requirements

- macOS
- Homebrew
- Hammerspoon

## Adding New Configs

1. Add config files to appropriate directory in `~/dotfiles/`
2. Update `install.sh` to create symlinks
3. Update this README with documentation
4. Commit and push changes

## Backup

The install script automatically backs up existing configs to `~/dotfiles_backup_<timestamp>/` before creating symlinks.

## License

MIT
