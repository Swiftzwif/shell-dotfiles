# Shell Dotfiles

Jay's personal shell configuration for Zsh with Oh My Zsh and Powerlevel10k.

## Features

- **Zsh**: Primary shell with extensive configuration
- **Oh My Zsh**: Plugin framework with 15+ plugins enabled
- **Powerlevel10k**: Beautiful and fast prompt theme
- **Custom aliases**: Modern CLI tool replacements (exa, rg, btm, etc.)
- **Tmux**: Terminal multiplexer configuration
- **Enhanced productivity**: History search, autosuggestions, syntax highlighting

## Quick Install

```bash
git clone https://github.com/Swiftzwif/shell-dotfiles.git ~/.dotfiles/shell
cd ~/.dotfiles/shell
chmod +x install.sh
./install.sh
exec zsh
```

## What's Included

### Configuration Files

- `.zshrc` - Main Zsh configuration with aliases and functions
- `.zshenv` - Environment variable configuration
- `.bashrc` - Bash fallback configuration
- `.p10k.zsh` - Powerlevel10k theme customization
- `.tmux.conf` - Tmux terminal multiplexer settings

### Custom Aliases

#### Modern CLI Tools
```bash
ls='exa -lh --group-directories-first --icons'
ll='exa -lahF --group-directories-first --icons'
cat='bat --theme=TwoDark --style=numbers'
grep='rg --color=auto'
find='fd'
top='btm'
du='ncdu'
df='duf'
```

#### Development
```bash
upgrade='sudo apt update && sudo apt upgrade -y'
zshconfig='code ~/.zshrc'
gac='git add . && git commit -m'
```

#### Navigation
```bash
z      # Jump to frequent directories (zoxide)
..     # cd ..
...    # cd ../..
....   # cd ../../..
```

### Custom Functions

```bash
cht <topic>      # Get cheat sheet for any topic
weather <city>   # Get weather information
```

## Oh My Zsh Plugins

The following plugins are enabled:

- git - Git aliases and functions
- zsh-autosuggestions - Command history suggestions
- zsh-syntax-highlighting - Syntax highlighting for commands
- docker, docker-compose - Docker aliases
- npm, python, rust - Language-specific helpers
- history-substring-search - Search command history
- colored-man-pages - Colorized man pages
- command-not-found - Suggests packages for missing commands
- z - Directory jumping based on frequency
- fzf - Fuzzy finder integration
- web-search - Web search from command line
- encode64 - Base64 encoding/decoding

## Prerequisites

### Required

```bash
# Ubuntu/Debian
sudo apt install zsh git curl

# Make Zsh default shell
chsh -s $(which zsh)
```

### Recommended Modern CLI Tools

```bash
# Ubuntu/Debian
sudo apt install exa ripgrep bottom ncdu duf zoxide fzf
```

Alternative installation methods:
- **exa**: Modern `ls` replacement
- **ripgrep** (rg): Modern `grep` replacement
- **bottom** (btm): Modern `top` replacement
- **ncdu**: Disk usage analyzer
- **duf**: Modern `df` replacement
- **zoxide**: Smart directory jumping

## Manual Setup

If you prefer manual installation:

1. Clone this repository
2. Create backups of existing configs
3. Symlink or copy config files to `$HOME`
4. Install Oh My Zsh, Powerlevel10k, and plugins manually

## Customization

### Update Powerlevel10k Theme

Run the configuration wizard anytime:

```bash
p10k configure
```

### Modify Aliases

Edit `.zshrc` and add your custom aliases in the "# Custom aliases" section.

### Add More Plugins

Edit `.zshrc` and add plugin names to the `plugins=()` array.

## Keyboard Shortcuts

### FZF Integration

- `Ctrl+T` - File finder
- `Ctrl+R` - Command history search
- `Alt+C` - Directory navigator

### Git Shortcuts

```bash
gac "message"  # git add . && git commit -m
ga             # git add
gcm            # git commit -m
gco            # git checkout
gst            # git status
gl             # git pull
gp             # git push
```

## Troubleshooting

### Zsh not default shell

```bash
chsh -s $(which zsh)
# Log out and back in
```

### Powerlevel10k icons not showing

Install a Nerd Font:

```bash
mkdir -p ~/.local/share/fonts
cd ~/.local/share/fonts
wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.0.2/JetBrainsMono.zip
unzip JetBrainsMono.zip
fc-cache -fv
```

Then configure your terminal to use a Nerd Font.

### Plugins not loading

```bash
# Reinstall Oh My Zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Reinstall plugins
rm -rf ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
rm -rf ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
cd ~/.dotfiles/shell
./install.sh
```

## License

Personal dotfiles - free to use and modify.

## Credits

- [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh)
- [Powerlevel10k](https://github.com/romkatv/powerlevel10k)
- [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)
- [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)
