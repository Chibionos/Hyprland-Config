#!/bin/bash

# Application Installation Script
# Installs all applications referenced in the Hyprland configuration

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}╔══════════════════════════════════════╗${NC}"
echo -e "${BLUE}║   Application Installation Script   ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════╝${NC}"
echo ""

# Function to print colored messages
print_info() {
    echo -e "${BLUE}ℹ${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

# Check if running on Arch Linux
if [ ! -f /etc/arch-release ]; then
    print_error "This script is designed for Arch Linux"
    print_info "You'll need to manually install packages for your distribution"
    exit 1
fi

# Check if yay is installed (AUR helper)
if ! command -v yay &> /dev/null; then
    print_warning "yay (AUR helper) is not installed"
    read -p "Would you like to install yay? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        print_info "Installing yay..."
        sudo pacman -S --needed git base-devel
        git clone https://aur.archlinux.org/yay.git /tmp/yay
        cd /tmp/yay
        makepkg -si --noconfirm
        cd -
        rm -rf /tmp/yay
        print_success "yay installed"
    else
        print_warning "Skipping yay installation. Some apps may not be available."
    fi
fi

# Arrays for different package types
PACMAN_PACKAGES=(
    # Window manager and bars
    "hyprland"
    "waybar"
    "hyprpaper"
    "hypridle"
    "hyprlock"

    # Shell and terminal
    "zsh"
    "starship"

    # Fonts
    "ttf-jetbrains-mono-nerd"
    "ttf-font-awesome"

    # System utilities
    "nautilus"              # File manager
    "pavucontrol"          # Audio control
    "btop"                 # System monitor
    "gnome-calendar"       # Calendar

    # Development tools
    "git"
    "github-cli"
)

AUR_PACKAGES=(
    "swaync"               # Notification daemon
    "lazydocker"           # Docker TUI
    "1password"            # Password manager
    "spotify"              # Music player
    "slack-desktop"        # Team communication
    "obsidian"             # Note taking
    "warp-terminal"        # Terminal
)

# Cursor is not in AUR, needs manual installation
MANUAL_APPS=(
    "Cursor - Download from https://cursor.sh/"
)

print_info "This script will install the following packages:"
echo ""
echo "From Official Repositories (pacman):"
for pkg in "${PACMAN_PACKAGES[@]}"; do
    echo "  - $pkg"
done
echo ""

if command -v yay &> /dev/null; then
    echo "From AUR (yay):"
    for pkg in "${AUR_PACKAGES[@]}"; do
        echo "  - $pkg"
    done
    echo ""
fi

echo "Manual Installation Required:"
for app in "${MANUAL_APPS[@]}"; do
    echo "  - $app"
done
echo ""

read -p "Continue with installation? (y/n): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    print_warning "Installation cancelled"
    exit 0
fi

# Update system first
print_info "Updating system packages..."
sudo pacman -Syu --noconfirm
print_success "System updated"

# Install pacman packages
print_info "Installing packages from official repositories..."
for pkg in "${PACMAN_PACKAGES[@]}"; do
    if pacman -Qi "$pkg" &> /dev/null; then
        print_warning "$pkg is already installed"
    else
        print_info "Installing $pkg..."
        sudo pacman -S --noconfirm "$pkg" && print_success "$pkg installed" || print_error "Failed to install $pkg"
    fi
done

# Install AUR packages
if command -v yay &> /dev/null; then
    print_info "Installing packages from AUR..."
    for pkg in "${AUR_PACKAGES[@]}"; do
        if yay -Qi "$pkg" &> /dev/null; then
            print_warning "$pkg is already installed"
        else
            print_info "Installing $pkg..."
            yay -S --noconfirm "$pkg" && print_success "$pkg installed" || print_error "Failed to install $pkg"
        fi
    done
else
    print_warning "Skipping AUR packages (yay not installed)"
fi

# Setup Oh My Zsh
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    print_info "Installing Oh My Zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
    print_success "Oh My Zsh installed"
else
    print_warning "Oh My Zsh is already installed"
fi

# Change default shell to zsh
if [ "$SHELL" != "$(which zsh)" ]; then
    print_info "Changing default shell to zsh..."
    chsh -s "$(which zsh)"
    print_success "Default shell changed to zsh (restart required)"
else
    print_success "zsh is already the default shell"
fi

echo ""
print_success "Installation complete!"
echo ""
print_info "Next steps:"
echo "  1. Run the configuration installer: ./install.sh"
echo "  2. Install Cursor manually from: https://cursor.sh/"
echo "  3. Restart your shell or run: source ~/.zshrc"
echo "  4. Configure your applications as needed"
echo ""

# Show manual installations needed
print_warning "Manual installation required for:"
for app in "${MANUAL_APPS[@]}"; do
    echo "  - $app"
done
echo ""

print_info "Some applications may require additional configuration:"
echo "  - 1Password: Sign in and enable browser integration"
echo "  - Spotify: Sign in to your account"
echo "  - Slack: Sign in to your workspace"
echo "  - Obsidian: Set up your vault location"
echo ""

print_success "Enjoy your new setup!"
