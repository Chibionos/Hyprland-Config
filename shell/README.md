# Shell Configuration

Configuration files for Zsh shell and Starship prompt.

## Files

- `zsh/.zshrc` - Zsh configuration with Oh My Zsh, custom aliases, and functions
- `starship.toml` - Starship prompt configuration with cyan theme

## Installation

### Quick Install

```bash
# Install zsh and starship
sudo pacman -S zsh starship

# Install Oh My Zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Copy configuration files
cp shell/zsh/.zshrc ~/
cp shell/starship.toml ~/.config/

# Change default shell to zsh
chsh -s $(which zsh)
```

## Features

### Zsh Configuration

- **Oh My Zsh** - Framework for managing Zsh configuration
- **Git plugin** - Git aliases and functions
- **Custom aliases** - Project navigation and build shortcuts
- **Memory monitoring** - `memstatus` function for quick memory overview
- **Claude CLI** - Quick alias for Claude Code

### Starship Prompt

- **Minimal design** - Clean and fast prompt
- **Git integration** - Branch and status indicators
- **Cyan color scheme** - Matching the overall theme
- **Smart directory truncation** - Shows repository root prominently

## Customization

### Adding Your Own Aliases

Edit `~/.zshrc` and add your aliases to the "Custom Configuration" section:

```bash
# Your custom aliases
alias myproject='cd ~/projects/myproject'
alias build='npm run build'
```

### Changing Starship Theme

Edit `~/.config/starship.toml` to customize the prompt appearance. See [Starship documentation](https://starship.rs/config/) for all options.

### Adding Zsh Plugins

Edit the `plugins` array in `.zshrc`:

```bash
plugins=(git docker node npm)
```

Available plugins: https://github.com/ohmyzsh/ohmyzsh/wiki/Plugins

## Security Note

The `.zshrc` file in this repository has sensitive tokens removed. If you need to use environment variables for API tokens:

1. Create a `~/.zshenv` file (not tracked by git)
2. Add your tokens there:
   ```bash
   export GH_NPM_REGISTRY_TOKEN="your_token"
   export AZURE_DEVOPS_PAT="your_pat"
   ```
3. Source it in your `.zshrc` if needed

## Troubleshooting

### Starship not showing

Make sure starship is initialized in your `.zshrc`:
```bash
eval "$(starship init zsh)"
```

### Oh My Zsh not loading

Check that these lines are in your `.zshrc`:
```bash
export ZSH="$HOME/.oh-my-zsh"
source $ZSH/oh-my-zsh.sh
```

### Slow shell startup

Too many plugins can slow down startup. Keep only essential plugins enabled.
