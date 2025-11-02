#!/usr/bin/env bash

# ==============================================================================
# 05-zinit-starship.sh - Setup Zinit and Starship
# ==============================================================================

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}[1/3] Setting up Zinit (Zsh plugin manager)${NC}"

# Zinit directory
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Check if Zinit is already installed
if [ -d "$ZINIT_HOME" ]; then
    echo -e "${GREEN}✓ Zinit already installed${NC}"
else
    echo -e "${YELLOW}Installing Zinit...${NC}"
    mkdir -p "$(dirname $ZINIT_HOME)"
    git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
    echo -e "${GREEN}✓ Zinit installed${NC}"
fi

echo -e "\n${BLUE}[2/3] Checking Starship installation${NC}"

# Check if Starship is installed (should be via Homebrew)
if ! command -v starship &> /dev/null; then
    echo -e "${YELLOW}Starship not found. Installing via Homebrew...${NC}"
    brew install starship
    echo -e "${GREEN}✓ Starship installed${NC}"
else
    echo -e "${GREEN}✓ Starship already installed${NC}"
    starship --version
fi

echo -e "\n${BLUE}[3/3] Loading Zsh plugins${NC}"

# Source .zshrc to load Zinit and plugins
# Note: This will be done automatically when user restarts shell
echo -e "${YELLOW}Plugins will be installed on first shell launch${NC}"
echo -e "${YELLOW}Zinit will automatically download and install:${NC}"
echo -e "  - fast-syntax-highlighting"
echo -e "  - zsh-autosuggestions"
echo -e "  - zsh-completions"
echo -e "  - Oh-My-Zsh plugin snippets (git, docker, rails, etc.)"

echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}✓ Zinit and Starship setup complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo -e "${YELLOW}Note: Restart your shell to activate Zinit and Starship${NC}"
echo -e "${YELLOW}On first launch, Zinit will download all plugins automatically${NC}"
