# ==============================================================================
# READY-TO-DEV - Minimal Brewfile
# ==============================================================================
# This Brewfile contains only explicitly requested packages.
# Homebrew will automatically install necessary dependencies.
# Additional utilities and tools are available in Brewfile.optional

# ==============================================================================
# CORE DEVELOPMENT TOOLS
# ==============================================================================

brew "git"              # Version control system
brew "starship"         # Modern shell prompt
brew "asdf"             # Runtime version manager (or use 'mise' instead)

# ==============================================================================
# DATABASES & MESSAGE QUEUES
# ==============================================================================

tap "homebrew/services"
tap "mongodb/brew"

brew "redis", restart_service: :changed
brew "mongodb/brew/mongodb-community"
brew "kafka", restart_service: :changed
brew "memcached", restart_service: :changed

# ==============================================================================
# GUI APPLICATIONS
# ==============================================================================

cask "iterm2"                      # Terminal emulator
cask "1password-cli"               # Password manager CLI
cask "font-fira-code-nerd-font"   # Nerd font for terminal/editors
cask "font-meslo-lg-nerd-font"    # Alternative nerd font

# ==============================================================================
# VSCODE EXTENSIONS
# ==============================================================================

vscode "aaron-bond.better-comments"
vscode "adpyke.codesnap"
vscode "anthropic.claude-code"
vscode "bierner.markdown-preview-github-styles"
vscode "docker.docker"
vscode "dotjoshjohnson.xml"
vscode "eamodio.gitlens"
vscode "ecmel.vscode-html-css"
vscode "esbenp.prettier-vscode"
vscode "formulahendry.auto-rename-tag"
vscode "formulahendry.code-runner"
vscode "github.codespaces"
vscode "github.copilot"
vscode "github.copilot-chat"
vscode "hancel.markdown-image"
vscode "jakebecker.elixir-ls"
vscode "kevinrose.vsc-python-indent"
vscode "mechatroner.rainbow-csv"
vscode "ms-azuretools.vscode-containers"
vscode "ms-azuretools.vscode-docker"
vscode "ms-ceintl.vscode-language-pack-it"
vscode "ms-python.debugpy"
vscode "ms-python.isort"
vscode "ms-python.python"
vscode "ms-python.vscode-pylance"
vscode "ms-python.vscode-python-envs"
vscode "ms-toolsai.jupyter"
vscode "ms-toolsai.jupyter-keymap"
vscode "ms-toolsai.jupyter-renderers"
vscode "ms-toolsai.vscode-jupyter-cell-tags"
vscode "ms-toolsai.vscode-jupyter-slideshow"
vscode "ms-vscode-remote.remote-containers"
vscode "octref.vetur"
vscode "rubocop.vscode-rubocop"
vscode "saoudrizwan.claude-dev"
vscode "tomoki1207.pdf"
