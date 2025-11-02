# ============================================================================
# ZINIT PLUGIN MANAGER
# ============================================================================

# Set the directory we want to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Download Zinit, if it's not there yet
if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Source/Load zinit
source "${ZINIT_HOME}/zinit.zsh"

# ============================================================================
# ZSH PLUGINS
# ============================================================================

# Load essential plugins with turbo mode for faster startup
zinit wait lucid light-mode for \
  atinit"zicompinit; zicdreplay" \
    zdharma-continuum/fast-syntax-highlighting \
  atload"_zsh_autosuggest_start" \
    zsh-users/zsh-autosuggestions \
  blockf atpull'zinit creinstall -q .' \
    zsh-users/zsh-completions

# Load Oh-My-Zsh snippets for useful plugins
zinit snippet OMZP::git
zinit snippet OMZP::docker
zinit snippet OMZP::rails
zinit snippet OMZP::ruby
zinit snippet OMZP::bundler
zinit snippet OMZP::node
zinit snippet OMZP::python

# ============================================================================
# MISE CONFIGURATION (runtime version manager)
# ============================================================================

# Nel tuo .zshrc o .bashrc, aggiungi un controllo dell'architettura
if [[ $(uname -m) == 'x86_64' ]]; then
    # Rosetta/Intel
    export MISE_DATA_DIR="$HOME/.local/share/mise-x86"
else
    # ARM nativo
    export MISE_DATA_DIR="$HOME/.local/share/mise"
fi

# Initialize mise (replaces asdf)
eval "$(mise activate zsh)"

# ============================================================================
# INTEGRATIONS
# ============================================================================

# direnv configuration
eval "$(direnv hook zsh)"

# autojump configuration
[[ -s $(brew --prefix)/etc/profile.d/autojump.sh ]] && . $(brew --prefix)/etc/profile.d/autojump.sh

# fzf configuration
eval "$(fzf --zsh)"

# Git completion configuration
setup_git_completion() {
  local git_completion_path="$(brew --prefix)/share/zsh/site-functions/git-completion.bash"
  local zsh_functions_path="$(brew --prefix)/share/zsh/site-functions"

  if [ -f "$git_completion_path" ] && [ -d "$zsh_functions_path" ]; then
    autoload -Uz compinit && compinit
    zstyle ':completion:*:*:git:*' script "$git_completion_path"
    fpath=("$zsh_functions_path" $fpath)
  fi
}

setup_git_completion

# ============================================================================
# ALIASES
# ============================================================================

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'

# CLI tools
alias cat='bat'
alias ls='ls --color=auto'
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias grep='grep --color=auto'
alias mkdir='mkdir -pv'
alias cp='cp -iv'
alias mv='mv -iv'
alias rm='rm -iv'

# Rails aliases
alias rs='rails server'
alias rc='rails console'
alias rg='rails generate'
alias rd='rails destroy'
alias rr='rails routes'
alias be='bundle exec'
alias bi='bundle install'
alias bu='bundle update'

# Git aliases
alias gd='git diff'
alias gdc='git diff --cached'
alias gs='git status'
alias gl='git log --oneline'
alias gp='git push'
alias gb='git branch'
alias gco='git checkout'
alias gaa='git add --all'
alias gcm='git commit -m'

# Docker aliases
alias dps='docker ps'
alias dpa='docker ps -a'
alias di='docker images'
alias dc='docker-compose'
alias dcu='docker-compose up'
alias dcd='docker-compose down'
alias dlg='lazydocker'

# Utilities
alias killrails="kill -9 $(lsof -t -i :3000)"

# Development shortcuts
alias lg='lazygit'
alias code.='code .'
alias serve='python -m http.server 8000'

# Source aliases personalizzati se esistono
[ -f ~/.zsh_aliases ] && source ~/.zsh_aliases

# ============================================================================
# 1PASSWORD SECRETS INTEGRATION
# ============================================================================

# Helper function to load secrets from 1Password
# Usage: op_load "op://vault/item/field"
op_load() {
  if command -v op &>/dev/null; then
    op read "$1" 2>/dev/null
  else
    echo "Error: 1Password CLI (op) not found" >&2
    return 1
  fi
}

# Load environment variables from 1Password
# Replace these with your actual 1Password references
# Example: export GEMINI_API_KEY=$(op_load "op://Private/Gemini API/credential")
# Example: export GOOGLE_CLOUD_PROJECT=$(op_load "op://Private/Google Cloud/project-id")

# ============================================================================
# THEME & STYLING CONFIGURATION
# ============================================================================

# Git-delta with lean colors
if command -v delta &>/dev/null; then
  git config --global core.pager delta
  git config --global interactive.diffFilter "delta --color-only"
  git config --global delta.navigate true
  git config --global merge.conflictstyle diff3
  git config --global diff.colorMoved default
  git config --global delta.syntax-theme "base16"
  git config --global delta.line-numbers true
fi

# Syntax highlighting with lean colors
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[command]='fg=64'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=25'
ZSH_HIGHLIGHT_STYLES[function]='fg=130'
ZSH_HIGHLIGHT_STYLES[alias]='fg=88'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=244'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=244'
ZSH_HIGHLIGHT_STYLES[path]='fg=245'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=124'

# FZF with lean colors
export FZF_DEFAULT_OPTS='
  --color=fg:#666666,bg:#ffffff,hl:#5f8700
  --color=fg+:#000000,bg+:#f0f0f0,hl+:#008700
  --color=info:#8a8a8a,prompt:#5f8700,pointer:#008700
  --color=marker:#008700,spinner:#5f8700,header:#666666
  --border --height 40% --layout=reverse
'

# BAT with light theme
export BAT_THEME="GitHub"

# ============================================================================
# PATH CONFIGURATION
# ============================================================================

# LM Studio CLI
export PATH="$PATH:/Users/alessiobussolari/.lmstudio/bin"

# PostgreSQL (Postgres.app) - use "latest" to automatically point to the newest version
export PATH="/Applications/Postgres.app/Contents/Versions/latest/bin:$PATH"

# Homebrew paths (should already be set, but just in case)
if [[ $(uname -m) == 'arm64' ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
else
  eval "$(/usr/local/bin/brew shellenv)"
fi

# ============================================================================
# STARSHIP PROMPT
# ============================================================================

# Initialize Starship prompt (must be at the end)
eval "$(starship init zsh)"
