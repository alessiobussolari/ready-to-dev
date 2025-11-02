#!/usr/bin/env bash

# ==============================================================================
# 03-mise.sh - Setup Mise (modern runtime version manager)
# ==============================================================================

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}[1/4] Checking Mise installation${NC}"

# Check if mise is installed (should be installed via Homebrew)
if ! command -v mise &> /dev/null; then
    echo -e "${RED}✗ Mise not found. Installing via Homebrew...${NC}"
    brew install mise
    echo -e "${GREEN}✓ Mise installed${NC}"
else
    echo -e "${GREEN}✓ Mise already installed${NC}"
    mise --version
fi

echo -e "\n${BLUE}[2/4] Configuring Mise${NC}"

# Set up Mise data directory based on architecture
if [[ $(uname -m) == 'x86_64' ]]; then
    # Rosetta/Intel
    export MISE_DATA_DIR="$HOME/.local/share/mise-x86"
    echo -e "${YELLOW}Setting up Mise for x86_64 architecture${NC}"
else
    # ARM nativo
    export MISE_DATA_DIR="$HOME/.local/share/mise"
    echo -e "${YELLOW}Setting up Mise for ARM architecture${NC}"
fi

mkdir -p "$MISE_DATA_DIR"
echo -e "${GREEN}✓ Mise data directory: $MISE_DATA_DIR${NC}"

# Initialize mise for current shell session
eval "$(mise activate bash)"

echo -e "\n${BLUE}[3/4] Installing runtime versions from .tool-versions${NC}"

# Check if .tool-versions exists
if [ ! -f "$HOME/.tool-versions" ]; then
    echo -e "${YELLOW}Warning: .tool-versions not found in home directory${NC}"
    echo -e "${YELLOW}You may need to create it manually or run the dotfiles script first${NC}"
else
    echo -e "${YELLOW}Installing runtimes (this may take a while)...${NC}"

    # Install all tools from .tool-versions
    cd "$HOME"
    mise install

    echo -e "${GREEN}✓ Runtime versions installed${NC}"

    # List installed tools
    echo -e "\n${BLUE}Installed tools:${NC}"
    mise list
fi

echo -e "\n${BLUE}[4/4] Verifying installation${NC}"

# Verify key tools
if mise which node &> /dev/null; then
    NODE_VERSION=$(mise exec -- node --version)
    echo -e "${GREEN}✓ Node.js: $NODE_VERSION${NC}"
fi

if mise which ruby &> /dev/null; then
    RUBY_VERSION=$(mise exec -- ruby --version)
    echo -e "${GREEN}✓ Ruby: $RUBY_VERSION${NC}"
fi

if mise which python &> /dev/null; then
    PYTHON_VERSION=$(mise exec -- python --version)
    echo -e "${GREEN}✓ Python: $PYTHON_VERSION${NC}"
fi

echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}✓ Mise setup complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo -e "${YELLOW}Note: Restart your shell or run 'source ~/.zshrc' to activate Mise${NC}"
