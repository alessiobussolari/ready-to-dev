# Ready-to-Dev 🚀

Fast and automated macOS development environment setup script. Get your Mac ready for development in minutes!

## Overview

This repository contains scripts to automatically configure a complete development environment on macOS, including:

- **Homebrew** and 220+ packages
- **Dotfiles** management with symlinks
- **Mise** runtime version manager (Node, Ruby, Python)
- **1Password SSH Agent** for secure key management
- **Zinit** plugin manager + **Starship** prompt
- **Database services** (PostgreSQL, Redis, MongoDB)
- **macOS settings** optimization

## Features

✨ **Fast Setup**: Complete environment in 15-30 minutes
🔒 **Secure**: Secrets managed via 1Password
🎨 **Modern Shell**: Zinit + Starship for blazing-fast shell
📦 **Version Management**: Mise for managing Node, Ruby, Python versions
🔑 **SSH Integration**: Full 1Password SSH agent support
⚙️ **Customizable**: Interactive menu for selective installation
♻️ **Idempotent**: Safe to run multiple times

## Quick Start

### Prerequisites

- macOS (tested on macOS 13+)
- Xcode Command Line Tools (script will prompt if missing)
- 1Password app (for SSH and secrets management)

### Installation

1. **Clone this repository:**

```bash
git clone https://github.com/YOUR_USERNAME/ready-to-dev.git
cd ready-to-dev
```

2. **Run the setup script:**

```bash
./setup.sh
```

3. **Follow the interactive menu** to select what to install

## What Gets Installed

### 1. Homebrew Packages (via Brewfile)

The script installs 220+ packages including:

**Languages & Runtimes:**
- Node.js, Ruby, Python, Rust, Go
- Mise (modern version manager)

**Databases:**
- PostgreSQL 14/15
- Redis
- MongoDB
- Memcached

**Development Tools:**
- Git, LazyGit, Git-Delta
- Docker, LazyDocker
- Vim, Neovim
- Tmux, Htop

**CLI Utilities:**
- bat, fzf, ripgrep
- autojump, direnv
- jq, yq, wget
- Starship prompt

**Casks:**
- 1Password CLI
- iTerm2
- Nerd Fonts (Fira Code, Meslo LG)
- And more...

### 2. Dotfiles

Managed via symlinks from `dotfiles/` directory:

- `.zshrc` - Zsh configuration with Zinit
- `.gitconfig` - Git configuration
- `.gitignore_global` - Global Git ignore patterns
- `starship.toml` - Starship prompt configuration
- `.config/git/` - Additional Git configs
- `.config/iterm2/` - iTerm2 settings

### 3. Shell Configuration

**Zinit** (modern Zsh plugin manager):
- fast-syntax-highlighting
- zsh-autosuggestions
- zsh-completions
- Oh-My-Zsh plugin snippets (git, docker, rails, etc.)

**Starship** (fast, customizable prompt):
- Git status integration
- Runtime version display (Node, Ruby, Python)
- Directory truncation
- Execution time display

### 4. Runtime Versions (via Mise)

From `.tool-versions`:
```
nodejs 24.1.0
ruby 3.3.4
python 3.13.3t
direnv 2.33.0
uv 0.8.2
```

### 5. 1Password Integration

**SSH Agent:**
- Full SSH authentication via 1Password
- Git commit signing with SSH keys
- No need to manage SSH keys manually

**Secrets Management:**
- Helper function `op_load` for loading secrets
- Environment variables loaded from 1Password vaults

## Usage

### Interactive Menu

Run `./setup.sh` to see the interactive menu:

```
Setup Menu:
  1) Run complete setup (all steps)
  2) Install Homebrew + packages
  3) Setup dotfiles
  4) Setup Mise (runtime manager)
  5) Configure 1Password SSH Agent
  6) Setup Zinit + Starship
  7) Configure macOS settings (optional)
  8) Setup database services
  9) Run custom selection
  0) Exit
```

### Individual Scripts

You can also run scripts individually:

```bash
# Install Homebrew and packages
./scripts/01-homebrew.sh

# Setup dotfiles
./scripts/02-dotfiles.sh

# Setup Mise runtime manager
./scripts/03-mise.sh

# Configure 1Password SSH
./scripts/04-1password-ssh.sh

# Setup Zinit and Starship
./scripts/05-zinit-starship.sh

# Configure macOS settings (optional)
./scripts/06-macos.sh

# Start database services
./scripts/07-databases.sh
```

## Post-Installation

### 1. Configure 1Password SSH Agent

1. Open 1Password app
2. Go to **Settings > Developer**
3. Enable **"Use the SSH agent"**
4. Add your SSH keys to 1Password:
   - Generate new SSH key in 1Password, or
   - Import existing keys

### 2. Configure Git Signing Key

```bash
# Set your SSH signing key from 1Password
git config --global user.signingkey "ssh-ed25519 AAAA..."
```

### 3. Load Secrets from 1Password

Edit `~/.zshrc` and add your secrets:

```bash
# Example: Load API keys from 1Password
export GEMINI_API_KEY=$(op_load "op://Private/Gemini API/credential")
export GOOGLE_CLOUD_PROJECT=$(op_load "op://Private/Google Cloud/project-id")
```

### 4. Restart Your Shell

```bash
source ~/.zshrc
```

Or simply close and reopen your terminal.

## Architecture Support

The scripts automatically detect and configure for:

- **Apple Silicon (ARM)**: Uses native `/opt/homebrew`
- **Intel/Rosetta**: Uses `/usr/local/homebrew`

Mise data directory is configured separately for each architecture:
- ARM: `~/.local/share/mise`
- Intel: `~/.local/share/mise-x86`

## Customization

### Update Brewfile

To update the Brewfile with your current packages:

```bash
brew bundle dump --file=Brewfile --force
```

### Modify Dotfiles

All dotfiles are in the `dotfiles/` directory. Edit them and they'll be symlinked to your home directory.

### Update Runtime Versions

Edit `.tool-versions` and run:

```bash
mise install
```

### Customize Shell

- **Zsh config**: Edit `dotfiles/.zshrc`
- **Starship prompt**: Edit `dotfiles/starship.toml`
- **Git config**: Edit `dotfiles/.gitconfig`

## Troubleshooting

### Homebrew Installation Fails

Ensure Xcode Command Line Tools are installed:

```bash
xcode-select --install
```

### 1Password SSH Agent Not Working

1. Check if socket exists:
   ```bash
   ls -la ~/Library/Group\ Containers/2BUA8C4S2C.com.1password/t/agent.sock
   ```

2. Enable SSH agent in 1Password settings

3. Test SSH connection:
   ```bash
   ssh -T git@github.com
   ```

### Mise Not Finding Runtimes

Restart your shell:

```bash
source ~/.zshrc
```

Or check Mise status:

```bash
mise doctor
mise list
```

### Database Services Not Starting

Check service status:

```bash
brew services list
```

Restart a service:

```bash
brew services restart postgresql@15
```

## File Structure

```
ready-to-dev/
├── setup.sh              # Main interactive setup script
├── Brewfile              # Homebrew packages
├── .tool-versions        # Mise runtime versions
├── README.md            # This file
├── dotfiles/
│   ├── .zshrc           # Zsh config (Zinit + integrations)
│   ├── .gitconfig       # Git configuration
│   ├── .gitignore_global
│   ├── starship.toml    # Starship prompt config
│   └── config/
│       ├── git/
│       └── iterm2/
└── scripts/
    ├── 01-homebrew.sh        # Install Homebrew + packages
    ├── 02-dotfiles.sh        # Symlink dotfiles
    ├── 03-mise.sh            # Setup Mise
    ├── 04-1password-ssh.sh   # Configure 1Password SSH
    ├── 05-zinit-starship.sh  # Setup Zinit + Starship
    ├── 06-macos.sh           # macOS settings
    └── 07-databases.sh       # Database services
```

## Why This Setup?

### Zinit vs Oh-My-Zsh

- **Faster**: Zinit uses lazy-loading and turbo mode
- **Lighter**: Only loads what you need
- **Modern**: Active development and better plugin management

### Mise vs ASDF

- **Faster**: Written in Rust, significantly faster than ASDF
- **Compatible**: Uses same `.tool-versions` format
- **Better UX**: Improved error messages and debugging

### 1Password SSH Agent

- **Secure**: Keys never touch disk
- **Biometric**: Use Touch ID for SSH authentication
- **Multi-device**: Sync keys across devices
- **Git signing**: Sign commits with SSH keys

## Contributing

Contributions welcome! Please:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test on a fresh macOS install (if possible)
5. Submit a pull request

## License

MIT License - feel free to use and modify!

## Credits

Created by Alessio Bussolari (@alessiobussolari)

## Useful Commands

```bash
# Update Homebrew packages
brew update && brew upgrade

# List installed Mise runtimes
mise list

# Install a new runtime version
mise install node@20.0.0

# Use a different runtime version
mise use node@20.0.0

# List Homebrew services
brew services list

# Stop a service
brew services stop postgresql@15

# Restart a service
brew services restart redis

# View 1Password items
op item list

# Load a secret from 1Password
op read "op://Private/API Key/credential"

# Update Zinit and plugins
zinit self-update
zinit update --all

# Update Starship
brew upgrade starship
```

## Additional Resources

- [Homebrew Documentation](https://docs.brew.sh/)
- [Mise Documentation](https://mise.jdx.dev/)
- [Zinit Documentation](https://github.com/zdharma-continuum/zinit)
- [Starship Documentation](https://starship.rs/)
- [1Password SSH Agent](https://developer.1password.com/docs/ssh/)

---

**Happy Coding!** 🚀
