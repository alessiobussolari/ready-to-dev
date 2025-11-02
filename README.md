# Ready-to-Dev 🚀

Fast and automated macOS development environment setup script. Get your Mac ready for development in minutes!

## Overview

This repository contains scripts to automatically configure a complete development environment on macOS, including:

- **Homebrew** with minimal core packages (dependencies auto-installed)
- **Dotfiles** management with symlinks
- **Mise** runtime version manager (Node, Ruby, Python)
- **1Password SSH Agent** for secure key management
- **Zinit** plugin manager + **Starship** prompt
- **Database services** (PostgreSQL, Redis, MongoDB, Kafka, Memcached)
- **Optional tools** (30+ utilities, GUI apps, CLI tools)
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

### 1. Core Packages (via Brewfile)

The Brewfile installs only **explicitly requested packages**. Homebrew automatically handles all dependencies.

**Core packages (~15):**

**Development Tools:**
- `git` - Version control system
- `starship` - Modern shell prompt
- `asdf` - Runtime version manager (or use Mise instead)

**Databases & Message Queues:**
- `redis` - In-memory data store
- `mongodb-community` - MongoDB database
- `kafka` - Message queue
- `memcached` - Distributed memory cache
- **PostgreSQL** - Installed via Postgres.app (not Homebrew, see Post-Installation)

**GUI Applications:**
- `iterm2` - Terminal emulator
- `1password-cli` - Password manager CLI
- `font-fira-code-nerd-font` - Nerd font for terminal/editors
- `font-meslo-lg-nerd-font` - Alternative nerd font

**VSCode Extensions:**
- ~35 extensions for Python, Ruby, Docker, Git, etc. (see Brewfile)

**Note:**
- Runtime versions (Node, Ruby, Python) are managed by **Mise** via `.tool-versions`
- Homebrew automatically installs all required dependencies

#### Optional Packages (via Brewfile.optional)

During installation, you'll be prompted to install **30+ optional packages** one-by-one:

**GUI Applications (7):**
- Raycast, Rectangle, Postman, Docker Desktop, VSCode, Claude Code, Ngrok

**CLI Tools (3):**
- GitHub CLI (gh), Gemini CLI, Render CLI

**Rails & Deployment (3):**
- Heroku CLI, Stripe CLI, Puma-dev

**AWS Tools (1):**
- AWS Vault

**Development Utilities (17):**
- bat, tree, fzf, autojump, git-delta, lazygit, vim, htop, wget, jq, gnupg, httpie, ffmpeg, imagemagick, overmind, direnv

All optional packages are defined in `Brewfile.optional`. You can choose which ones to install individually during setup.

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

**Custom Aliases & Functions** (`.zsh_aliases`):

*Rails:*
- `rc` - Rails console
- `rdm` / `rdr` / `rds` - Database migrate/rollback/seed
- `rlog` - Tail development log
- `rrf <query>` - Search routes

*Git:*
- `gcm "message"` - Quick commit
- `gwip` - WIP commit
- `gundo` - Undo last commit (with confirmation)

*System:*
- `mkcd <dir>` - Create directory and cd
- `killport <port>` - Kill process on port (with confirmation)
- `fcode` - Find file with fzf and open in VSCode

*Database:*
- `pgstart` / `pgstop` / `pgrestart` - PostgreSQL management
- `redisstart` / `redisstop` / `rediscli` - Redis management
- `mongostart` / `mongostop` - MongoDB management

*Utilities:*
- `weather` - Bologna weather (quick)
- `weatherfull` - Bologna weather (detailed)
- `weatherin <city>` - Weather for any city
- `cpwd` - Copy current directory path
- `randpass [length]` - Generate random password
- `projects` / `personal` / `work` - Quick navigation

*Ngrok:*
- `ngrok3000` / `ngrok8080` / `ngrok8000` - Quick tunnels for common ports
- `ngrok5173` - Vite dev server tunnel
- `ngrok4200` - Angular dev server tunnel
- `ngrokcustom <port> <subdomain>` - Custom subdomain (paid plan)

### 4. Mise Tasks

Custom tasks defined in `mise.toml`:

- **`mise run rails:new`** - Interactive Rails app generator (PostgreSQL + Tailwind)
- **`mise run rails:api`** - Interactive Rails API generator (PostgreSQL)
- **`mise run clean`** - Clean temporary files and caches
- **`mise run update`** - Update all dependencies (Homebrew, Mise, Bundler, npm)
- **`mise run docker:clean`** - Clean Docker containers and images
- **`mise run docker:reset`** - Complete Docker reset

### 5. Runtime Versions (via Mise)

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

### 1. Install Postgres.app

PostgreSQL is managed via [Postgres.app](https://postgresapp.com/) instead of Homebrew for better version management and GUI control.

**Download and Install:**

1. Download Postgres.app:
   ```bash
   # Download the latest version with PostgreSQL 13-18
   curl -L -O https://github.com/PostgresApp/PostgresApp/releases/download/v2.9/Postgres-2.9-13-14-15-16-17-18.dmg
   ```

2. Open the `.dmg` file and drag Postgres.app to your Applications folder

3. Launch Postgres.app and click "Initialize" to create a new server

4. Add PostgreSQL CLI tools to your PATH (already configured in `.zshrc`):
   ```bash
   # This is already in your .zshrc
   export PATH="/Applications/Postgres.app/Contents/Versions/latest/bin:$PATH"
   ```

**Why Postgres.app?**
- 🎯 **Multiple versions**: Run PostgreSQL 13, 14, 15, 16, 17, 18 simultaneously
- 🖥️ **GUI management**: Easy start/stop/restart with menu bar app
- 📦 **Self-contained**: No conflicts with Homebrew or system packages
- 🔧 **Zero configuration**: Works out of the box

### 2. Configure 1Password SSH Agent

1. Open 1Password app
2. Go to **Settings > Developer**
3. Enable **"Use the SSH agent"**
4. Add your SSH keys to 1Password:
   - Generate new SSH key in 1Password, or
   - Import existing keys

### 3. Configure Git Signing Key

```bash
# Set your SSH signing key from 1Password
git config --global user.signingkey "ssh-ed25519 AAAA..."
```

### 4. Load Secrets from 1Password

Edit `~/.zshrc` and add your secrets:

```bash
# Example: Load API keys from 1Password
export GEMINI_API_KEY=$(op_load "op://Private/Gemini API/credential")
export GOOGLE_CLOUD_PROJECT=$(op_load "op://Private/Google Cloud/project-id")
```

### 5. Restart Your Shell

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

The Brewfile follows a **minimal approach**: it only includes explicitly requested packages, letting Homebrew handle dependencies automatically.

To add a new core package:

```bash
# Edit Brewfile and add the package
echo 'brew "package-name"' >> Brewfile

# Install it
brew bundle install --file=Brewfile
```

### Add/Remove Optional Applications

Edit `Brewfile.optional` to add or remove applications and tools:

```ruby
# Add a new optional cask (GUI app)
cask "your-app-name"

# Add a new optional brew (CLI tool)
brew "your-cli-tool"
```

Then update the descriptions in `scripts/01-homebrew.sh` in the `OPTIONAL_PACKAGES` array:

```bash
"your-app-name|cask|Description of your app"
"your-cli-tool|brew|Description of your CLI tool"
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
├── Brewfile              # Homebrew packages (required)
├── Brewfile.optional     # Optional GUI applications
├── mise.toml             # Mise tasks configuration
├── .tool-versions        # Mise runtime versions
├── README.md            # This file
├── dotfiles/
│   ├── .zshrc           # Zsh config (Zinit + integrations)
│   ├── .zsh_aliases     # Custom aliases and functions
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
