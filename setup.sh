#!/usr/bin/env bash

# ==============================================================================
# setup.sh - Main interactive setup script for macOS development environment
# ==============================================================================

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m' # No Color

# Get the script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Banner
clear
echo -e "${CYAN}${BOLD}"
echo "╔════════════════════════════════════════════════════════════╗"
echo "║                                                            ║"
echo "║              🚀 Ready-to-Dev Setup Script 🚀              ║"
echo "║                                                            ║"
echo "║         Fast Mac Development Environment Setup            ║"
echo "║                                                            ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo -e "${NC}\n"

# Pre-flight checks
echo -e "${BLUE}[Pre-flight Checks]${NC}\n"

# Check if running on macOS
if [[ "$(uname)" != "Darwin" ]]; then
    echo -e "${RED}✗ This script is designed for macOS only${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Running on macOS ($(sw_vers -productVersion))${NC}"

# Check for Xcode Command Line Tools
if ! xcode-select -p &>/dev/null; then
    echo -e "${YELLOW}⚠ Xcode Command Line Tools not found${NC}"
    echo -e "${YELLOW}Installing Xcode Command Line Tools...${NC}"
    xcode-select --install
    echo -e "${YELLOW}Please complete the installation and run this script again${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Xcode Command Line Tools installed${NC}"

# Check architecture
ARCH=$(uname -m)
if [[ "$ARCH" == "arm64" ]]; then
    echo -e "${GREEN}✓ Running on Apple Silicon (ARM)${NC}"
else
    echo -e "${YELLOW}⚠ Running on Intel/Rosetta${NC}"
fi

echo -e "\n${GREEN}All pre-flight checks passed!${NC}\n"

# Function to display menu
show_menu() {
    echo -e "${CYAN}${BOLD}Setup Menu:${NC}\n"
    echo "  1) Run complete setup (all steps)"
    echo "  2) Install Homebrew + packages"
    echo "  3) Setup dotfiles"
    echo "  4) Setup Mise (runtime manager)"
    echo "  5) Configure 1Password SSH Agent"
    echo "  6) Setup Zinit + Starship"
    echo "  7) Configure macOS settings (optional)"
    echo "  8) Setup database services"
    echo "  9) Run custom selection"
    echo "  0) Exit"
    echo ""
}

# Function to run a script with logging
run_script() {
    local script_path="$1"
    local script_name=$(basename "$script_path")

    echo -e "\n${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BLUE}Running: $script_name${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"

    if [ -f "$script_path" ]; then
        bash "$script_path"
        echo -e "\n${GREEN}✓ $script_name completed${NC}"
    else
        echo -e "${RED}✗ Script not found: $script_path${NC}"
        return 1
    fi
}

# Function to run complete setup
run_complete_setup() {
    echo -e "${CYAN}${BOLD}\nRunning complete setup...${NC}\n"

    run_script "$SCRIPT_DIR/scripts/01-homebrew.sh"
    run_script "$SCRIPT_DIR/scripts/02-dotfiles.sh"
    run_script "$SCRIPT_DIR/scripts/03-mise.sh"
    run_script "$SCRIPT_DIR/scripts/04-1password-ssh.sh"
    run_script "$SCRIPT_DIR/scripts/05-zinit-starship.sh"

    echo -e "\n${YELLOW}Would you like to configure macOS settings? (y/N)${NC}"
    read -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        run_script "$SCRIPT_DIR/scripts/06-macos.sh"
    fi

    echo -e "\n${YELLOW}Would you like to start database services? (y/N)${NC}"
    read -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        run_script "$SCRIPT_DIR/scripts/07-databases.sh"
    fi

    echo -e "\n${GREEN}${BOLD}╔════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}${BOLD}║                                                            ║${NC}"
    echo -e "${GREEN}${BOLD}║                  🎉 Setup Complete! 🎉                    ║${NC}"
    echo -e "${GREEN}${BOLD}║                                                            ║${NC}"
    echo -e "${GREEN}${BOLD}╚════════════════════════════════════════════════════════════╝${NC}\n"

    echo -e "${YELLOW}Next steps:${NC}"
    echo -e "  1. Restart your terminal or run: ${CYAN}source ~/.zshrc${NC}"
    echo -e "  2. Configure 1Password SSH agent in 1Password settings"
    echo -e "  3. Add your SSH keys to 1Password"
    echo -e "  4. Configure secrets in 1Password for environment variables"
    echo -e "\n${YELLOW}Happy coding! 🚀${NC}\n"
}

# Function to run custom selection
run_custom_selection() {
    echo -e "\n${CYAN}Select steps to run (space-separated numbers, e.g., '1 2 3'):${NC}"
    echo "  1) Homebrew + packages"
    echo "  2) Dotfiles"
    echo "  3) Mise"
    echo "  4) 1Password SSH"
    echo "  5) Zinit + Starship"
    echo "  6) macOS settings"
    echo "  7) Database services"
    echo ""
    read -p "Selection: " -a selection

    for choice in "${selection[@]}"; do
        case $choice in
            1) run_script "$SCRIPT_DIR/scripts/01-homebrew.sh" ;;
            2) run_script "$SCRIPT_DIR/scripts/02-dotfiles.sh" ;;
            3) run_script "$SCRIPT_DIR/scripts/03-mise.sh" ;;
            4) run_script "$SCRIPT_DIR/scripts/04-1password-ssh.sh" ;;
            5) run_script "$SCRIPT_DIR/scripts/05-zinit-starship.sh" ;;
            6) run_script "$SCRIPT_DIR/scripts/06-macos.sh" ;;
            7) run_script "$SCRIPT_DIR/scripts/07-databases.sh" ;;
            *) echo -e "${RED}Invalid selection: $choice${NC}" ;;
        esac
    done

    echo -e "\n${GREEN}Selected steps completed!${NC}\n"
}

# Main loop
while true; do
    show_menu
    read -p "Select an option: " choice

    case $choice in
        1)
            run_complete_setup
            break
            ;;
        2)
            run_script "$SCRIPT_DIR/scripts/01-homebrew.sh"
            echo -e "\n${GREEN}Press Enter to continue...${NC}"
            read
            ;;
        3)
            run_script "$SCRIPT_DIR/scripts/02-dotfiles.sh"
            echo -e "\n${GREEN}Press Enter to continue...${NC}"
            read
            ;;
        4)
            run_script "$SCRIPT_DIR/scripts/03-mise.sh"
            echo -e "\n${GREEN}Press Enter to continue...${NC}"
            read
            ;;
        5)
            run_script "$SCRIPT_DIR/scripts/04-1password-ssh.sh"
            echo -e "\n${GREEN}Press Enter to continue...${NC}"
            read
            ;;
        6)
            run_script "$SCRIPT_DIR/scripts/05-zinit-starship.sh"
            echo -e "\n${GREEN}Press Enter to continue...${NC}"
            read
            ;;
        7)
            run_script "$SCRIPT_DIR/scripts/06-macos.sh"
            echo -e "\n${GREEN}Press Enter to continue...${NC}"
            read
            ;;
        8)
            run_script "$SCRIPT_DIR/scripts/07-databases.sh"
            echo -e "\n${GREEN}Press Enter to continue...${NC}"
            read
            ;;
        9)
            run_custom_selection
            echo -e "\n${GREEN}Press Enter to continue...${NC}"
            read
            ;;
        0)
            echo -e "\n${YELLOW}Exiting setup. Goodbye! 👋${NC}\n"
            exit 0
            ;;
        *)
            echo -e "\n${RED}Invalid option. Please try again.${NC}\n"
            sleep 1
            ;;
    esac

    clear
done
