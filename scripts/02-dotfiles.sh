#!/usr/bin/env bash

# ==============================================================================
# 02-dotfiles.sh - Setup dotfiles with symlinks
# ==============================================================================

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Get the script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
DOTFILES_DIR="$PROJECT_DIR/dotfiles"

echo -e "${BLUE}[1/4] Backing up existing dotfiles${NC}"

# Create backup directory with timestamp
BACKUP_DIR="$HOME/.dotfiles_backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

# List of dotfiles to symlink (in home directory)
DOTFILES=(
    ".zshrc"
    ".gitconfig"
    ".gitignore_global"
)

# Backup existing dotfiles
for file in "${DOTFILES[@]}"; do
    if [ -f "$HOME/$file" ] || [ -L "$HOME/$file" ]; then
        echo -e "${YELLOW}Backing up $file${NC}"
        mv "$HOME/$file" "$BACKUP_DIR/"
    fi
done

# Backup .config directories
if [ -d "$HOME/.config/git" ]; then
    echo -e "${YELLOW}Backing up .config/git${NC}"
    mkdir -p "$BACKUP_DIR/.config"
    mv "$HOME/.config/git" "$BACKUP_DIR/.config/"
fi

if [ -d "$HOME/.config/iterm2" ]; then
    echo -e "${YELLOW}Backing up .config/iterm2${NC}"
    mkdir -p "$BACKUP_DIR/.config"
    mv "$HOME/.config/iterm2" "$BACKUP_DIR/.config/"
fi

# Backup starship.toml if exists
if [ -f "$HOME/.config/starship.toml" ]; then
    echo -e "${YELLOW}Backing up starship.toml${NC}"
    mkdir -p "$BACKUP_DIR/.config"
    mv "$HOME/.config/starship.toml" "$BACKUP_DIR/.config/"
fi

echo -e "${GREEN}✓ Backup created at: $BACKUP_DIR${NC}"

echo -e "\n${BLUE}[2/4] Creating symlinks for dotfiles${NC}"

# Create symlinks for dotfiles
for file in "${DOTFILES[@]}"; do
    if [ -f "$DOTFILES_DIR/$file" ]; then
        echo -e "${YELLOW}Linking $file${NC}"
        ln -sf "$DOTFILES_DIR/$file" "$HOME/$file"
    else
        echo -e "${RED}✗ Warning: $DOTFILES_DIR/$file not found${NC}"
    fi
done

echo -e "${GREEN}✓ Dotfiles symlinked${NC}"

echo -e "\n${BLUE}[3/4] Creating symlinks for .config directories${NC}"

# Create .config directory if it doesn't exist
mkdir -p "$HOME/.config"

# Symlink .config/git
if [ -d "$DOTFILES_DIR/config/git" ]; then
    echo -e "${YELLOW}Linking .config/git${NC}"
    ln -sf "$DOTFILES_DIR/config/git" "$HOME/.config/git"
else
    echo -e "${YELLOW}Note: .config/git not found, skipping${NC}"
fi

# Symlink .config/iterm2
if [ -d "$DOTFILES_DIR/config/iterm2" ]; then
    echo -e "${YELLOW}Linking .config/iterm2${NC}"
    ln -sf "$DOTFILES_DIR/config/iterm2" "$HOME/.config/iterm2"
else
    echo -e "${YELLOW}Note: .config/iterm2 not found, skipping${NC}"
fi

# Symlink starship.toml
if [ -f "$DOTFILES_DIR/starship.toml" ]; then
    echo -e "${YELLOW}Linking starship.toml${NC}"
    ln -sf "$DOTFILES_DIR/starship.toml" "$HOME/.config/starship.toml"
else
    echo -e "${RED}✗ Warning: starship.toml not found${NC}"
fi

echo -e "${GREEN}✓ .config directories symlinked${NC}"

echo -e "\n${BLUE}[4/4] Setting up .tool-versions${NC}"

# Symlink .tool-versions if exists
if [ -f "$PROJECT_DIR/.tool-versions" ]; then
    if [ -f "$HOME/.tool-versions" ] || [ -L "$HOME/.tool-versions" ]; then
        mv "$HOME/.tool-versions" "$BACKUP_DIR/"
    fi
    echo -e "${YELLOW}Linking .tool-versions${NC}"
    ln -sf "$PROJECT_DIR/.tool-versions" "$HOME/.tool-versions"
    echo -e "${GREEN}✓ .tool-versions symlinked${NC}"
else
    echo -e "${YELLOW}Note: .tool-versions not found in project${NC}"
fi

echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}✓ Dotfiles setup complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo -e "${YELLOW}Note: Your old dotfiles are backed up at:${NC}"
echo -e "${YELLOW}$BACKUP_DIR${NC}"
