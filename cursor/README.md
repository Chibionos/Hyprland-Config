# Cursor Configuration

Configuration files for Cursor, the AI-powered code editor.

## Files

- `settings.json` - Editor settings and preferences
- `keybindings.json` - Custom keyboard shortcuts

## Installation

### Manual Installation

Cursor configurations are stored in `~/.config/Cursor/User/`:

```bash
# Copy settings
cp cursor/settings.json ~/.config/Cursor/User/
cp cursor/keybindings.json ~/.config/Cursor/User/
```

## Settings

Current configuration includes:

- **Command center enabled** - Quick access to commands
- **Sidebar on right** - Editor space optimization
- **Delete confirmation disabled** - Faster file operations
- **Git autofetch enabled** - Automatic repository updates

## Keybindings

- `Ctrl+I` - Activate Composer Mode (AI agent)

## Download Cursor

Download from: https://cursor.sh/

## Customization

Edit the JSON files directly or use Cursor's settings UI:

- `Ctrl+,` - Open settings
- `Ctrl+K Ctrl+S` - Open keyboard shortcuts

## Extensions

Consider installing these extensions for Hyprland development:

- Tailwind CSS IntelliSense
- ESLint
- Prettier
- GitLens
