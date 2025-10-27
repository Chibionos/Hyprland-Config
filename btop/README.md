# btop Configuration

Configuration for btop, a modern system resource monitor.

## Installation

```bash
# Install btop
sudo pacman -S btop

# Copy configuration
mkdir -p ~/.config/btop
cp btop/btop.conf ~/.config/btop/
```

## Features

btop provides real-time monitoring of:

- CPU usage and temperature
- Memory and swap usage
- Disk I/O
- Network traffic
- Process list with resource usage

## Usage

Simply run:
```bash
btop
```

### Keybindings

- `q` or `Ctrl+C` - Quit
- `m` - Toggle menu
- `p` - Toggle process sorting
- `f` - Filter processes
- `k` - Kill selected process

## Customization

Edit `~/.config/btop/btop.conf` to customize:

- Color theme
- Update intervals
- Shown graphs
- Process sorting
- Network interface monitoring

The configuration file is well-commented for easy customization.
