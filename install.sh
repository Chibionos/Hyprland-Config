#!/bin/bash

# Hyprland Configuration Installer
# This script installs Hyprland and Waybar configurations

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration directories
HYPR_CONFIG_DIR="$HOME/.config/hypr"
WAYBAR_CONFIG_DIR="$HOME/.config/waybar"
BACKUP_DIR="$HOME/.config/backups/$(date +%Y%m%d_%H%M%S)"

echo -e "${BLUE}╔══════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  Hyprland Configuration Installer   ║${NC}"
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

# Check if script is run from the repository directory
if [ ! -d "hypr" ] || [ ! -d "waybar" ]; then
    print_error "Please run this script from the Hyprland-Config directory"
    exit 1
fi

# Create backup directory
print_info "Creating backup directory: $BACKUP_DIR"
mkdir -p "$BACKUP_DIR"

# Backup existing Hyprland configuration
if [ -d "$HYPR_CONFIG_DIR" ]; then
    print_warning "Existing Hyprland configuration found"
    print_info "Backing up to: $BACKUP_DIR/hypr"
    cp -r "$HYPR_CONFIG_DIR" "$BACKUP_DIR/hypr"
    print_success "Hyprland configuration backed up"
else
    print_info "No existing Hyprland configuration found"
fi

# Backup existing Waybar configuration
if [ -d "$WAYBAR_CONFIG_DIR" ]; then
    print_warning "Existing Waybar configuration found"
    print_info "Backing up to: $BACKUP_DIR/waybar"
    cp -r "$WAYBAR_CONFIG_DIR" "$BACKUP_DIR/waybar"
    print_success "Waybar configuration backed up"
else
    print_info "No existing Waybar configuration found"
fi

# Create config directories if they don't exist
print_info "Creating configuration directories"
mkdir -p "$HYPR_CONFIG_DIR"
mkdir -p "$WAYBAR_CONFIG_DIR"

# Install Hyprland configuration
print_info "Installing Hyprland configuration"
cp -r hypr/* "$HYPR_CONFIG_DIR/"
print_success "Hyprland configuration installed"

# Install Waybar configuration
print_info "Installing Waybar configuration"
cp -r waybar/* "$WAYBAR_CONFIG_DIR/"
print_success "Waybar configuration installed"

# Check for required dependencies
echo ""
print_info "Checking for required dependencies..."

check_command() {
    if command -v "$1" &> /dev/null; then
        print_success "$1 is installed"
        return 0
    else
        print_warning "$1 is not installed"
        return 1
    fi
}

# Check required packages
check_command "hyprland" || MISSING_DEPS=1
check_command "waybar" || MISSING_DEPS=1

# Check optional packages
echo ""
print_info "Checking optional dependencies..."
check_command "hyprpaper"
check_command "hypridle"
check_command "hyprlock"
check_command "swaync"
check_command "pavucontrol"

# Reminder to customize
echo ""
print_warning "Important: Please customize the following files for your setup:"
echo -e "  • ${YELLOW}$HYPR_CONFIG_DIR/monitors.conf${NC} - Adjust for your monitor setup"
echo -e "  • ${YELLOW}$HYPR_CONFIG_DIR/bindings.conf${NC} - Modify keybindings to your preference"
echo -e "  • ${YELLOW}$HYPR_CONFIG_DIR/autostart.conf${NC} - Add/remove autostart applications"
echo ""

# Check current monitor setup
if command -v hyprctl &> /dev/null; then
    print_info "Your current monitors:"
    hyprctl monitors | grep -E "Monitor|resolution"
    echo ""
fi

# Installation complete
print_success "Installation complete!"
echo ""

if [ -n "$MISSING_DEPS" ]; then
    print_warning "Some dependencies are missing. Install them for full functionality."
    echo ""
    print_info "On Arch Linux, run:"
    echo "  sudo pacman -S hyprland waybar ttf-jetbrains-mono-nerd ttf-font-awesome"
    echo "  sudo pacman -S hyprpaper hypridle hyprlock pavucontrol"
    echo "  yay -S swaync"
    echo ""
fi

print_info "Your old configuration has been backed up to:"
echo "  $BACKUP_DIR"
echo ""
print_info "To reload Hyprland configuration:"
echo "  • Press SUPER + SHIFT + R, or"
echo "  • Run: hyprctl reload"
echo ""
print_success "Enjoy your new Hyprland setup!"
