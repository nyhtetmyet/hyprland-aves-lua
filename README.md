# hyprland-aves

Hyprland dotfiles for Fedora + Surface Laptop, based on [end-4/dots-hyprland](https://github.com/end4/dots-hyprland) (illogical-impulse) with custom modifications.

## Setup

Copy configs to home directory:

```bash
cp -r .config/* ~/.config/
cp -r .local/* ~/.local/
```

## Structure

- `.config/hypr/` -- Hyprland config (custom overrides in `custom/`)
- `.config/illogical-impulse/` -- Quickshell UI settings
- `.config/quickshell/` -- Quickshell panel/sidebar QML
- `.config/kitty/` -- Terminal
- `.config/fish/` -- Shell
- `.config/fuzzel/` -- App launcher
- `.config/btop/`, `.config/cava/` -- System monitor, audio visualizer
- `.local/share/applications/` -- Custom .desktop entries (Obsidian, Steam)
