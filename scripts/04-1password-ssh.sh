#!/usr/bin/env bash

# ==============================================================================
# 04-1password-ssh.sh - Configure 1Password SSH Agent
# ==============================================================================

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}[1/5] Checking 1Password installation${NC}"

# Check if 1Password app is installed
if [ ! -d "/Applications/1Password.app" ]; then
    echo -e "${RED}✗ 1Password app not found${NC}"
    echo -e "${YELLOW}Please install 1Password from: https://1password.com/downloads/mac/${NC}"
    exit 1
fi

echo -e "${GREEN}✓ 1Password app found${NC}"

# Check if 1Password CLI is installed
if ! command -v op &> /dev/null; then
    echo -e "${YELLOW}1Password CLI not found. Installing via Homebrew...${NC}"
    brew install --cask 1password-cli
    echo -e "${GREEN}✓ 1Password CLI installed${NC}"
else
    echo -e "${GREEN}✓ 1Password CLI already installed${NC}"
    op --version
fi

echo -e "\n${BLUE}[2/5] Configuring SSH Agent${NC}"

# Create SSH directory if it doesn't exist
mkdir -p ~/.ssh
chmod 700 ~/.ssh

# Backup existing SSH config
if [ -f ~/.ssh/config ]; then
    echo -e "${YELLOW}Backing up existing SSH config...${NC}"
    cp ~/.ssh/config ~/.ssh/config.backup.$(date +%Y%m%d_%H%M%S)
fi

echo -e "${YELLOW}Configuring SSH to use 1Password agent...${NC}"

# Create or update SSH config
cat > ~/.ssh/config << 'EOF'
# 1Password SSH Agent Configuration
Host *
    IdentityAgent "~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
    AddKeysToAgent yes
    UseKeychain yes

# Host-specific configurations
# Add your custom host configurations below
# Example:
# Host github.com
#     HostName github.com
#     User git
#     IdentityFile ~/.ssh/id_ed25519

# Host bitbucket.org
#     HostName bitbucket.org
#     User git
#     IdentityFile ~/.ssh/id_ed25519
EOF

chmod 600 ~/.ssh/config
echo -e "${GREEN}✓ SSH config updated${NC}"

echo -e "\n${BLUE}[3/5] Configuring Git to use 1Password for signing${NC}"

# Configure Git to use 1Password for commit signing
git config --global gpg.format ssh
git config --global gpg.ssh.program "/Applications/1Password.app/Contents/MacOS/op-ssh-sign"
git config --global commit.gpgsign true

echo -e "${GREEN}✓ Git configured for SSH signing${NC}"

echo -e "\n${BLUE}[4/5] Testing 1Password SSH Agent${NC}"

# Check if 1Password SSH agent socket exists
SOCKET_PATH="$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
if [ -S "$SOCKET_PATH" ]; then
    echo -e "${GREEN}✓ 1Password SSH agent socket found${NC}"
else
    echo -e "${YELLOW}⚠ 1Password SSH agent socket not found${NC}"
    echo -e "${YELLOW}Make sure to enable SSH agent in 1Password settings:${NC}"
    echo -e "${YELLOW}1Password > Settings > Developer > Use the SSH agent${NC}"
fi

echo -e "\n${BLUE}[5/5] Instructions${NC}"

echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}✓ 1Password SSH setup complete!${NC}"
echo -e "${GREEN}========================================${NC}"

echo -e "\n${YELLOW}Next steps:${NC}"
echo -e "1. Open 1Password app"
echo -e "2. Go to Settings > Developer"
echo -e "3. Enable 'Use the SSH agent'"
echo -e "4. Add your SSH keys to 1Password:"
echo -e "   - Create new SSH key in 1Password, or"
echo -e "   - Import existing keys (id_ed25519, id_advenias, id_cosmic, etc.)"
echo -e ""
echo -e "${YELLOW}For Git commit signing:${NC}"
echo -e "1. Generate or import your SSH signing key in 1Password"
echo -e "2. Set the signing key in Git:"
echo -e "   git config --global user.signingkey \"ssh-ed25519 AAAA...\""
echo -e ""
echo -e "${YELLOW}Test SSH connection:${NC}"
echo -e "   ssh -T git@github.com"
echo -e ""
echo -e "${YELLOW}Your old SSH config is backed up at:${NC}"
echo -e "   ~/.ssh/config.backup.*"
