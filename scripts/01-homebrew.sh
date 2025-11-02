#!/usr/bin/env bash

# ==============================================================================
# 01-homebrew.sh - Install Homebrew and packages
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

echo -e "${BLUE}[1/3] Installing Homebrew${NC}"

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo -e "${YELLOW}Homebrew not found. Installing...${NC}"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    # Add Homebrew to PATH based on architecture
    if [[ $(uname -m) == 'arm64' ]]; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
    else
        echo 'eval "$(/usr/local/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/usr/local/bin/brew shellenv)"
    fi

    echo -e "${GREEN}✓ Homebrew installed successfully${NC}"
else
    echo -e "${GREEN}✓ Homebrew already installed${NC}"

    # Update Homebrew
    echo -e "${YELLOW}Updating Homebrew...${NC}"
    brew update
fi

echo -e "\n${BLUE}[2/3] Installing packages from Brewfile${NC}"

# Check if Brewfile exists
if [ ! -f "$PROJECT_DIR/Brewfile" ]; then
    echo -e "${RED}✗ Brewfile not found at $PROJECT_DIR/Brewfile${NC}"
    exit 1
fi

# Install packages from Brewfile
echo -e "${YELLOW}Installing Homebrew packages (this may take a while)...${NC}"
cd "$PROJECT_DIR"
brew bundle install --file=Brewfile

echo -e "${GREEN}✓ Homebrew packages installed successfully${NC}"

echo -e "\n${BLUE}[3/3] Cleaning up${NC}"
brew cleanup

echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}✓ Homebrew setup complete!${NC}"
echo -e "${GREEN}========================================${NC}"
