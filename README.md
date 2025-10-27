# Hyprland Configuration

My complete Hyprland desktop environment setup with application configurations, optimized for a multi-monitor productivity setup with Catppuccin Mocha theme.

## Features

- **Hyprland**: Modern tiling Wayland compositor
- **Waybar**: Customizable status bar with system monitoring
- **Catppuccin Mocha**: Beautiful pastel theme throughout
- **Multi-monitor support**: Configured for 3-monitor setup
- **Custom keybindings**: Productivity-focused shortcuts
- **Application configs**: Cursor, Zsh, Starship, btop, and more
- **NVIDIA optimizations**: Environment variables for NVIDIA GPUs

## What's Included

This repository contains:

- ✅ **Hyprland configuration** - Window manager setup with custom bindings
- ✅ **Waybar configuration** - Status bar with system monitoring
- ✅ **Shell configuration** - Zsh with Oh My Zsh and Starship prompt
- ✅ **Editor configuration** - Cursor settings and keybindings
- ✅ **System monitoring** - btop configuration
- ✅ **Installation scripts** - Automated setup for apps and configs

## Quick Start

```bash
# Clone the repository
git clone https://github.com/Chibionos/Hyprland-Config.git
cd Hyprland-Config

# Install all applications (Arch Linux)
chmod +x install-apps.sh
./install-apps.sh

# Install configurations
chmod +x install.sh
./install.sh
```

## Repository Structure

```
.
├── hypr/                    # Hyprland configuration
│   ├── hyprland.conf        # Main config
│   ├── monitors.conf        # Multi-monitor setup
│   ├── bindings.conf        # Keybindings
│   ├── autostart.conf       # Startup applications
│   ├── mocha.conf           # Catppuccin theme
│   └── ...                  # Additional configs
│
├── waybar/                  # Waybar configuration
│   ├── config               # Bar layout and modules
│   ├── style.css            # Custom styling
│   └── mocha.css            # Catppuccin colors
│
├── shell/                   # Shell configuration
│   ├── zsh/.zshrc           # Zsh configuration
│   ├── starship.toml        # Starship prompt
│   └── README.md
│
├── cursor/                  # Cursor editor configuration
│   ├── settings.json        # Editor settings
│   ├── keybindings.json     # Custom shortcuts
│   └── README.md
│
├── btop/                    # System monitor configuration
│   ├── btop.conf            # btop settings
│   └── README.md
│
├── install-apps.sh          # Application installer
├── install.sh               # Configuration installer
└── README.md               # This file
```

## Installation

### Step 1: Install Applications

The `install-apps.sh` script installs all required applications:

```bash
./install-apps.sh
```

This installs:

**From Official Repositories:**
- hyprland, waybar, hyprpaper, hypridle, hyprlock
- zsh, starship, git, github-cli
- nautilus, pavucontrol, btop, gnome-calendar
- ttf-jetbrains-mono-nerd, ttf-font-awesome

**From AUR:**
- swaync, lazydocker, 1password
- spotify, slack-desktop, obsidian, warp-terminal

**Manual Installation:**
- [Cursor](https://cursor.sh/) - AI-powered code editor

### Step 2: Install Configurations

The `install.sh` script copies all configuration files:

```bash
./install.sh
```

This will:
1. Backup existing configurations
2. Install Hyprland configs to `~/.config/hypr/`
3. Install Waybar configs to `~/.config/waybar/`
4. Copy shell configs (Zsh, Starship)
5. Copy application configs (Cursor, btop)

### Step 3: Configure for Your Setup

**Important**: Customize these files for your machine:

1. **Monitor Setup** - Edit `~/.config/hypr/monitors.conf`
   ```bash
   # Find your monitors
   hyprctl monitors

   # Update the configuration
   nano ~/.config/hypr/monitors.conf
   ```

2. **Application Bindings** - Edit `~/.config/hypr/bindings.conf`
   - Adjust keybindings to your preference
   - Add/remove application shortcuts

3. **Shell Aliases** - Edit `~/.zshrc`
   - Update project paths
   - Add your custom aliases

4. **Environment Variables** - Create `~/.zshenv` for secrets
   ```bash
   export GH_NPM_REGISTRY_TOKEN="your_token"
   export AZURE_DEVOPS_PAT="your_pat"
   ```

### Step 4: Reload

```bash
# Reload Hyprland (or press SUPER + SHIFT + R)
hyprctl reload

# Reload shell
source ~/.zshrc
```

## Configuration Details

### Hyprland

The Hyprland setup includes:

- **Multi-monitor support** - Configured for 3 displays
- **Catppuccin Mocha theme** - Consistent color scheme
- **Custom keybindings** - Quick access to applications
- **Autostart applications** - Automatic service startup
- **Lock screen** - hyprlock with theme integration
- **Idle management** - hypridle for power saving
- **Wallpapers** - hyprpaper configuration

See [hypr/README.md](hypr/) for detailed Hyprland documentation.

### Waybar

Status bar with modules for:
- Workspace indicators
- Window title
- Clock with calendar
- System monitoring (CPU, Memory, Temperature)
- Battery status
- Network status
- Audio control
- System tray

See the main Waybar config in `waybar/config`.

### Shell (Zsh + Starship)

- **Oh My Zsh** - Shell framework
- **Starship prompt** - Fast, minimal prompt
- **Custom aliases** - Project navigation shortcuts
- **Git integration** - Branch and status indicators
- **Memory monitoring** - Quick system status function

See [shell/README.md](shell/) for shell configuration details.

### Cursor Editor

- Custom settings for optimal coding
- AI composer mode keybinding (Ctrl+I)
- Sidebar on right for more editor space
- Git autofetch enabled

See [cursor/README.md](cursor/) for Cursor setup.

### btop System Monitor

Beautiful system resource monitor with:
- Real-time CPU, memory, disk, network monitoring
- Process management
- Customizable interface

See [btop/README.md](btop/) for btop configuration.

## Key Bindings

Some important keybindings (see `hypr/bindings.conf` for all):

| Keybinding | Action |
|------------|--------|
| `SUPER + Return` | Terminal |
| `SUPER + B` | Browser |
| `SUPER + F` | File manager |
| `SUPER + E` | Cursor editor |
| `SUPER + Q` | Warp Terminal |
| `SUPER + T` | btop (Activity monitor) |
| `SUPER + D` | lazydocker |
| `SUPER + Period` | Notification center |
| `SUPER + A` | ChatGPT |
| `SUPER + C` | Claude |
| `SUPER + S` | Slack |
| `SUPER + O` | Obsidian |

## Customization

### Changing Theme

All configurations use Catppuccin Mocha. To change:

1. **Hyprland**: Edit `hypr/mocha.conf`
2. **Waybar**: Edit `waybar/mocha.css`
3. **Starship**: Edit `shell/starship.toml`

### Adding Applications

1. Install the application
2. Add keybinding in `hypr/bindings.conf`
3. (Optional) Add to autostart in `hypr/autostart.conf`

### Multi-Monitor Setup

Edit `hypr/monitors.conf`:

```conf
# Single monitor example
monitor = ,1920x1080@60,auto,1

# Multi-monitor example
monitor = DP-1,3840x2160@60,0x0,1
monitor = HDMI-A-1,1920x1080@60,3840x0,1
```

Find your monitor names: `hyprctl monitors`

## Troubleshooting

### Hyprland won't start

- Check logs: `journalctl -xe`
- Verify NVIDIA drivers if using NVIDIA GPU
- Ensure all dependencies are installed

### Waybar not showing

Enable in `hypr/autostart.conf`:
```conf
exec-once = uwsm app -- waybar
```

### Monitor configuration issues

1. List monitors: `hyprctl monitors`
2. Update `hypr/monitors.conf` with correct port names
3. Reload: `SUPER + SHIFT + R`

### Font icons not showing

Install required fonts:
```bash
sudo pacman -S ttf-jetbrains-mono-nerd ttf-font-awesome
```

### Shell prompt not showing correctly

Ensure Starship is initialized in `.zshrc`:
```bash
eval "$(starship init zsh)"
```

## Dependencies

### Required

- `hyprland` - Window manager
- `waybar` - Status bar
- `zsh` - Shell
- `starship` - Prompt
- `ttf-jetbrains-mono-nerd` - Nerd font
- `ttf-font-awesome` - Icon font

### Optional

- `hyprpaper` - Wallpaper manager
- `hypridle` - Idle daemon
- `hyprlock` - Lock screen
- `swaync` - Notifications
- `btop` - System monitor
- `lazydocker` - Docker TUI
- `cursor` - Code editor
- `warp-terminal` - Terminal
- `1password` - Password manager
- `spotify` - Music
- `slack-desktop` - Communication
- `obsidian` - Notes

## Updates

To update your configuration:

```bash
cd Hyprland-Config
git pull
./install.sh
```

## Contributing

Feel free to:
- Report issues
- Suggest improvements
- Submit pull requests
- Share your customizations

## Security Note

⚠️ **Important**: The `.zshrc` file in this repository has sensitive tokens removed. Store your secrets in `~/.zshenv` or a separate private file, not in version control.

## License

MIT License - Feel free to use and modify for your own setup.

## Acknowledgments

- [Hyprland](https://hyprland.org/) - Amazing Wayland compositor
- [Catppuccin](https://github.com/catppuccin/catppuccin) - Beautiful color scheme
- [Omarchy](https://omarchy.org/) - Hyprland desktop environment
- [Waybar](https://github.com/Alexays/Waybar) - Customizable status bar
- [Starship](https://starship.rs/) - Cross-shell prompt
- [Oh My Zsh](https://ohmyz.sh/) - Zsh framework

## Links

- Repository: https://github.com/Chibionos/Hyprland-Config
- Issues: https://github.com/Chibionos/Hyprland-Config/issues
- Hyprland Wiki: https://wiki.hyprland.org/
