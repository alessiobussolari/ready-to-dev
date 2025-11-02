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

echo -e "\n${BLUE}[3/4] Optional Applications${NC}"

# Check if Brewfile.optional exists
if [ -f "$PROJECT_DIR/Brewfile.optional" ]; then
    echo -e "${YELLOW}Would you like to install optional applications? (y/N)${NC}"
    read -n 1 -r
    echo

    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo -e "\n${BLUE}Optional Applications:${NC}"
        echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"

        # Define optional packages with descriptions and type
        # Format: "package_name|type|description"
        OPTIONAL_PACKAGES=(
            "raycast|cask|Spotlight replacement with powerful features"
            "rectangle|cask|Window management tool"
            "postman|cask|API development and testing platform"
            "docker|cask|Docker Desktop - Container platform"
            "visual-studio-code|cask|Visual Studio Code - Code editor"
            "claude-code|cask|Anthropic's CLI for Claude"
            "ngrok|cask|Secure tunnels to localhost for testing webhooks"
            "gh|brew|GitHub CLI - Official command-line tool"
            "gemini-cli|brew|Google Gemini AI command-line interface"
            "render|brew|Deploy and manage apps on Render"
            "heroku|brew|Heroku CLI for deployment"
            "stripe|brew|Stripe CLI for payment testing"
            "puma-dev|brew|Puma dev server with .test domains"
            "aws-vault-binary|cask|AWS credentials management"
            "bat|brew|Cat clone with syntax highlighting and Git integration"
            "tree|brew|Display directory tree structure"
            "fzf|brew|Command-line fuzzy finder"
            "autojump|brew|Quick navigation to frequently used directories"
            "git-delta|brew|Better git diff viewer"
            "lazygit|brew|Simple terminal UI for git commands"
            "vim|brew|Vi IMproved text editor"
            "htop|brew|Interactive process viewer"
            "wget|brew|Internet file retriever"
            "jq|brew|JSON processor"
            "gnupg|brew|GNU Privacy Guard"
            "httpie|brew|User-friendly HTTP client"
            "ffmpeg|brew|Audio/video processing tools"
            "imagemagick|brew|Image manipulation tools"
            "overmind|brew|Process manager for Procfile-based applications"
            "direnv|brew|Environment switcher for shell"
        )

        # Counter for progress
        TOTAL=${#OPTIONAL_PACKAGES[@]}
        CURRENT=0

        # Iterate through optional packages
        for package_info in "${OPTIONAL_PACKAGES[@]}"; do
            ((CURRENT++))

            # Split package info
            IFS='|' read -r package_name package_type description <<< "$package_info"

            echo -e "${BLUE}[$CURRENT/$TOTAL] ${package_name}${NC} ${YELLOW}(${package_type})${NC}"
            echo -e "      ${description}"
            echo -ne "      Install? (y/N) "
            read -n 1 -r
            echo

            if [[ $REPLY =~ ^[Yy]$ ]]; then
                echo -e "      ${YELLOW}Installing ${package_name}...${NC}"

                # Install based on type
                if [[ "$package_type" == "cask" ]]; then
                    install_cmd="brew install --cask $package_name"
                else
                    install_cmd="brew install $package_name"
                fi

                if $install_cmd 2>/dev/null; then
                    echo -e "      ${GREEN}✓ ${package_name} installed${NC}"
                else
                    echo -e "      ${YELLOW}⚠ ${package_name} already installed or failed${NC}"
                fi
            else
                echo -e "      ${YELLOW}⊘ Skipped${NC}"
            fi
            echo
        done

        echo -e "${GREEN}✓ Optional applications processed${NC}"
    else
        echo -e "${YELLOW}⊘ Skipping optional applications${NC}"
    fi
else
    echo -e "${YELLOW}No optional applications file found${NC}"
fi

echo -e "\n${BLUE}[4/4] Cleaning up${NC}"
brew cleanup

echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}✓ Homebrew setup complete!${NC}"
echo -e "${GREEN}========================================${NC}"
