#!/usr/bin/env bash

# ==============================================================================
# 06-macos.sh - Configure macOS settings (Optional)
# ==============================================================================

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}macOS Configuration${NC}"
echo -e "${YELLOW}This script will configure various macOS settings.${NC}"
echo -e "${YELLOW}Some changes require logout or restart to take effect.${NC}\n"

read -p "Do you want to continue? (y/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}Skipping macOS configuration${NC}"
    exit 0
fi

echo -e "\n${BLUE}[1/8] General UI/UX${NC}"

# Expand save panel by default
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true

# Expand print panel by default
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint2 -bool true

# Save to disk (not to iCloud) by default
defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false

echo -e "${GREEN}✓ General UI/UX settings configured${NC}"

echo -e "\n${BLUE}[2/8] Keyboard & Input${NC}"

# Enable full keyboard access for all controls
defaults write NSGlobalDomain AppleKeyboardUIMode -int 3

# Disable auto-correct
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false

# Set a blazingly fast keyboard repeat rate
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15

echo -e "${GREEN}✓ Keyboard settings configured${NC}"

echo -e "\n${BLUE}[3/8] Trackpad${NC}"

# Enable tap to click
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

# Enable three finger drag
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadThreeFingerDrag -bool true
defaults write com.apple.AppleMultitouchTrackpad TrackpadThreeFingerDrag -bool true

echo -e "${GREEN}✓ Trackpad settings configured${NC}"

echo -e "\n${BLUE}[4/8] Finder${NC}"

# Show all filename extensions
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# Show hidden files
defaults write com.apple.finder AppleShowAllFiles -bool true

# Show path bar
defaults write com.apple.finder ShowPathbar -bool true

# Show status bar
defaults write com.apple.finder ShowStatusBar -bool true

# Default to list view
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"

# Keep folders on top when sorting by name
defaults write com.apple.finder _FXSortFoldersFirst -bool true

# When performing a search, search the current folder by default
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"

# Disable warning when changing file extension
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false

# Avoid creating .DS_Store files on network or USB volumes
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

echo -e "${GREEN}✓ Finder settings configured${NC}"

echo -e "\n${BLUE}[5/8] Dock${NC}"

# Set the icon size of Dock items
defaults write com.apple.dock tilesize -int 48

# Minimize windows into their application icon
defaults write com.apple.dock minimize-to-application -bool true

# Show indicator lights for open applications
defaults write com.apple.dock show-process-indicators -bool true

# Don't animate opening applications
defaults write com.apple.dock launchanim -bool false

# Automatically hide and show the Dock
defaults write com.apple.dock autohide -bool true

# Remove the auto-hiding Dock delay
defaults write com.apple.dock autohide-delay -float 0

# Speed up Mission Control animations
defaults write com.apple.dock expose-animation-duration -float 0.1

echo -e "${GREEN}✓ Dock settings configured${NC}"

echo -e "\n${BLUE}[6/8] Screenshots${NC}"

# Save screenshots to ~/Screenshots
mkdir -p "${HOME}/Screenshots"
defaults write com.apple.screencapture location -string "${HOME}/Screenshots"

# Save screenshots in PNG format
defaults write com.apple.screencapture type -string "png"

# Disable shadow in screenshots
defaults write com.apple.screencapture disable-shadow -bool true

echo -e "${GREEN}✓ Screenshot settings configured${NC}"

echo -e "\n${BLUE}[7/8] Developer Settings${NC}"

# Show the ~/Library folder
chflags nohidden ~/Library

# Show the /Volumes folder
sudo chflags nohidden /Volumes 2>/dev/null || echo -e "${YELLOW}Could not unhide /Volumes (needs sudo)${NC}"

echo -e "${GREEN}✓ Developer settings configured${NC}"

echo -e "\n${BLUE}[8/8] Terminal${NC}"

# Only use UTF-8 in Terminal.app
defaults write com.apple.terminal StringEncodings -array 4

# Disable the line marks in Terminal
defaults write com.apple.Terminal ShowLineMarks -int 0

echo -e "${GREEN}✓ Terminal settings configured${NC}"

echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}✓ macOS configuration complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo -e "${YELLOW}Note: Some changes require a logout/restart to take effect${NC}"
echo -e "${YELLOW}You may need to restart Finder and Dock:${NC}"
echo -e "  killall Finder"
echo -e "  killall Dock"
