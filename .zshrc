# ===== Core Oh-My-Zsh Configuration =====
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"  # Faster theme with icons

# Optimized plugins (removed duplicates/conflicts)
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting      # Keep only one syntax highlighter
  docker
  docker-compose
  npm
  yarn
  python
  pip
  golang
  rust
  vscode
  extract
  history-substring-search
  colored-man-pages
  command-not-found
  z                             # Faster directory jumping
  fzf
  fzf-tab                       # Better completion
  you-should-use                # Alias suggestions
)

# ===== Performance Settings =====
DISABLE_UNTRACKED_FILES_DIRTY="true"  # Speeds up large repos
zstyle ':omz:update' mode reminder    # Manual updates
DISABLE_MAGIC_FUNCTIONS="true"        # Fix paste slowdowns

# ===== Load Oh-My-Zsh =====
source $ZSH/oh-my-zsh.sh

# ===== Powerlevel10k Instant Prompt =====
# Enable instant prompt for faster startup
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# ===== Language & Tool Configurations =====
# Node via nvm (keep your existing setup)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# Go
export PATH="$PATH:/usr/local/go/bin"
export GOPATH="$HOME/go"
export PATH="$PATH:$GOPATH/bin"

# Bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Pyenv (keep your existing setup)
export PYENV_ROOT="$HOME/.pyenv"
command -v pyenv >/dev/null || export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

# Rust
[ -f "$HOME/.cargo/env" ] && source "$HOME/.cargo/env"

# ===== Modern Aliases & Functions =====
alias ls='exa --group-directories-first --icons --color=auto'
alias ll='exa -alF --group-directories-first --icons --git --color=auto'
alias lt='exa -aT --group-directories-first --icons --color=auto'

alias grep='rg --color=auto'
alias find='fd'
alias du='ncdu --color dark'
alias df='duf'
alias upgrade='sudo apt update && sudo apt upgrade -y'
alias zshreload='source ~/.zshrc'
alias vim='/snap/bin/nvim'
alias bat='batcat'
alias cat='bat --theme=TwoDark --paging=never'
# Clipboard utilities (replaces copypath/copyfile)
copy() {
  if [[ -d $1 ]]; then
    realpath "$1" | tr -d '\n' | xclip -selection clipboard
    echo "📋 Copied directory path to clipboard"
  elif [[ -f $1 ]]; then
    realpath "$1" | tr -d '\n' | xclip -selection clipboard
    echo "📋 Copied file path to clipboard"
  else
    echo "$1" | xclip -selection clipboard
    echo "📋 Copied text to clipboard"
  fi
}

# ===== Enhanced Tools Config =====
# FZF with better defaults
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd -t d . $HOME"

# Zoxide (smarter cd)
eval "$(zoxide init zsh)"

# You-Should-Use config
export YSU_MODE=ALL
export YSU_HARDCORE=0

# ===== Startup Optimizations =====
# Defer compinit for faster startup
autoload -Uz compinit
if [[ -n ${ZDOTDIR}/.zcompdump(#qN.mh+24) ]]; then
  compinit;
else
  compinit -C;
fi

# ===== Final Path Configuration =====
export PATH="$HOME/.local/bin:$PATH"# shellcheck shell=bash
export PATH="$HOME/.local/bin:$PATH"
