#!/bin/bash
# Shell Dotfiles Installation Script
# For jay's development environment migration

set -e

echo "🚀 Installing shell dotfiles..."

# Backup existing configs
for file in .zshrc .zshenv .bashrc .p10k.zsh .tmux.conf; do
    if [ -f "$HOME/$file" ]; then
        echo "📦 Backing up existing $file"
        mv "$HOME/$file" "$HOME/${file}.backup-$(date +%Y%m%d-%H%M%S)"
    fi
done

# Symlink dotfiles
for file in .zshrc .zshenv .bashrc .p10k.zsh .tmux.conf; do
    ln -sf "$(pwd)/$file" "$HOME/$file"
    echo "✅ Linked $file"
done

# Install Oh My Zsh if not present
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "📦 Installing Oh My Zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# Install Powerlevel10k theme
if [ ! -d "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k" ]; then
    echo "📦 Installing Powerlevel10k theme..."
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
fi

# Install plugins
echo "📦 Installing zsh plugins..."

# zsh-autosuggestions
if [ ! -d "${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions" ]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
fi

# zsh-syntax-highlighting
if [ ! -d "${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting" ]; then
    git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
fi

echo "✨ Shell dotfiles installed successfully!"
echo "🔄 Run 'exec zsh' or restart your terminal to apply changes"
