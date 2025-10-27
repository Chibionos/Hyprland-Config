# Hyprland Configuration

My personal Hyprland and Waybar configuration files, optimized for a multi-monitor setup with Catppuccin Mocha theme.

## Features

- **Hyprland**: Modern tiling Wayland compositor
- **Waybar**: Customizable status bar with system monitoring
- **Catppuccin Mocha**: Beautiful pastel theme
- **Multi-monitor support**: Configured for 3-monitor setup
- **Custom keybindings**: Productivity-focused shortcuts
- **NVIDIA optimizations**: Environment variables for NVIDIA GPUs

## Screenshots

*Coming soon*

## System Requirements

- Hyprland compositor
- Waybar status bar
- JetBrainsMono Nerd Font
- Font Awesome 6 Free
- NVIDIA GPU (optional, configuration includes NVIDIA-specific settings)

## Installation

### Quick Install

```bash
# Clone the repository
git clone https://github.com/Chibionos/Hyprland-Config.git
cd Hyprland-Config

# Run the install script
chmod +x install.sh
./install.sh
```

### Manual Installation

1. **Backup existing configurations:**
   ```bash
   cp -r ~/.config/hypr ~/.config/hypr.backup
   cp -r ~/.config/waybar ~/.config/waybar.backup
   ```

2. **Copy Hyprland configuration:**
   ```bash
   cp -r hypr/* ~/.config/hypr/
   ```

3. **Copy Waybar configuration:**
   ```bash
   cp -r waybar/* ~/.config/waybar/
   ```

4. **Reload Hyprland:**
   Press `SUPER + SHIFT + R` or restart Hyprland

## Configuration Structure

### Hyprland

```
hypr/
├── hyprland.conf         # Main configuration file
├── monitors.conf         # Monitor setup (multi-monitor config)
├── bindings.conf         # Custom keybindings
├── autostart.conf        # Autostart applications
├── input.conf            # Input device configuration
├── envs.conf             # Environment variables
├── looknfeel.conf        # Appearance settings
├── mocha.conf            # Catppuccin Mocha theme colors
├── hyprpaper.conf        # Wallpaper configuration
├── hypridle.conf         # Idle management
├── hyprlock.conf         # Lock screen configuration
└── hyprsunset.conf       # Sunset/night light settings
```

### Waybar

```
waybar/
├── config                # Main Waybar configuration
├── style.css             # Custom styling
├── mocha.css             # Catppuccin Mocha color definitions
└── volume_menu.xml       # Volume menu configuration
```

## Customization

### Monitor Setup

Edit `hypr/monitors.conf` to match your monitor configuration:

```conf
# Example for a single 1920x1080 monitor
monitor = ,1920x1080@60,auto,1

# My current setup (3 monitors):
# - DP-2: 3440x1440@99.99 (top)
# - DP-1: 5120x1440@119.96 (bottom center)
# - HDMI-A-1: 1920x1080@60 (right)
```

Use `hyprctl monitors` to list your monitors and available resolutions.

### Keybindings

Key custom bindings are defined in `hypr/bindings.conf`. Some highlights:

- `SUPER + Return`: Terminal
- `SUPER + B`: Browser
- `SUPER + F`: File manager
- `SUPER + Q`: Warp Terminal
- `SUPER + E`: Cursor editor
- `SUPER + Period`: Toggle notification center
- Desktop widget controls and more

### Waybar Modules

Edit `waybar/config` to customize modules. Current modules:

- Workspaces
- Window title
- Clock with calendar
- CPU usage
- Memory usage
- Temperature
- Battery
- Network
- PulseAudio volume
- System tray

### Theme Colors

Both Hyprland and Waybar use the Catppuccin Mocha theme. Colors are defined in:
- `hypr/mocha.conf` for Hyprland
- `waybar/mocha.css` for Waybar

You can change to a different Catppuccin variant or create your own color scheme by modifying these files.

## Dependencies

### Required

- `hyprland` - The compositor
- `waybar` - Status bar
- `nerd-fonts` - Icons and glyphs (specifically JetBrainsMono Nerd Font)
- `ttf-font-awesome` - Icon font

### Optional (used in configuration)

- `hyprpaper` - Wallpaper manager
- `hypridle` - Idle daemon
- `hyprlock` - Lock screen
- `swaync` - Notification daemon
- `pavucontrol` - Volume control
- `nautilus` - File manager
- `btop` - System monitor
- `lazydocker` - Docker management TUI

### Installation (Arch Linux)

```bash
# Core packages
sudo pacman -S hyprland waybar ttf-jetbrains-mono-nerd ttf-font-awesome

# Optional packages
sudo pacman -S hyprpaper hypridle hyprlock pavucontrol nautilus btop
yay -S swaync lazydocker
```

## Notes

- This configuration is designed for use with [Omarchy](https://omarchy.org/), a Hyprland desktop environment. Some bindings and autostart entries reference Omarchy-specific utilities.
- The monitor configuration is specific to my setup. You'll need to adjust `monitors.conf` for your displays.
- NVIDIA-specific environment variables are included in `hyprland.conf`. Remove or adjust these if you're using AMD or Intel graphics.
- Some application-specific keybindings may need adjustment based on your installed applications.

## Troubleshooting

### Waybar not showing

Make sure Waybar is enabled in `hypr/autostart.conf`:
```conf
exec-once = uwsm app -- waybar
```

### Monitor configuration not working

1. Check your monitor names: `hyprctl monitors`
2. Update `hypr/monitors.conf` with correct port names
3. Reload Hyprland: `SUPER + SHIFT + R`

### Font icons not showing

Install required fonts:
```bash
sudo pacman -S ttf-jetbrains-mono-nerd ttf-font-awesome
```

## License

MIT License - Feel free to use and modify for your own setup.

## Contributing

Feel free to open issues or submit pull requests if you have suggestions for improvements!

## Acknowledgments

- [Hyprland](https://hyprland.org/) - The amazing Wayland compositor
- [Catppuccin](https://github.com/catppuccin/catppuccin) - The beautiful color scheme
- [Omarchy](https://omarchy.org/) - Hyprland desktop environment
- [Waybar](https://github.com/Alexays/Waybar) - Highly customizable status bar
