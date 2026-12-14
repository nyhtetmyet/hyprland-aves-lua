# hyprland-aves

Hyprland dotfiles for Fedora + Surface Laptop, based on [end-4/dots-hyprland](https://github.com/end4/dots-hyprland) (illogical-impulse) with custom modifications.

## ⚠️ Hyprland 0.57.2+ Lua Configuration

This config uses **Hyprland's new Lua configuration format** (required for Hyprland 0.57.2+). The old `.conf` format is deprecated.

### Key Changes from .conf to Lua

**Hyprland Config (`~/.config/hypr/`):**
- Main entry point: `hyprland.lua` (not `hyprland.conf`)
- Split files: `hyprland/*.lua` and `custom/*.lua` for custom overrides
- Dispatcher syntax changed:
  - Old: `bind = SUPER, 1, workspace, 1`
  - New: `hl.bind("SUPER + code:10", hl.dsp.focus({ workspace = 1 }))`
- Global dispatchers (quickshell):
  - Old: `bind = SUPER, Tab, global, quickshell:overviewWorkspacesToggle`
  - New: `hl.bind("SUPER + Tab", hl.dsp.global("quickshell:overviewWorkspacesToggle"))`

**Quickshell Config (`~/.config/quickshell/ii/`):**
- Dispatcher calls in QML files must use Lua syntax:
  - Old: `Hyprland.dispatch("workspace 1")`
  - New: `Hyprland.dispatch("hl.dsp.focus({workspace = 1})")`
- Affected files: `modules/ii/bar/Workspaces.qml` (scroll/click workspace switching)

### Critical Autostart Command

The file `hyprland/execs.lua` contains a **critical command** that must run on startup:
```lua
hl.exec_cmd("hyprctl dispatch submap global")
```
**DO NOT REMOVE THIS** - it enables all keybinds by switching to the global submap. Without it, most keybinds won't work.

## Setup

Copy configs to home directory:

```bash
cp -r .config/* ~/.config/
cp -r .local/* ~/.local/
```

## Structure

- `.config/hypr/` -- Hyprland Lua config (custom overrides in `custom/`)
  - `hyprland.lua` -- Main entry point
  - `hyprland/*.lua` -- Core config (env, execs, general, colors, rules, keybinds)
  - `custom/*.lua` -- Custom overrides (Zen browser, Thunar, keybinds)
  - `monitors.lua`, `workspaces.lua` -- Display configuration
- `.config/illogical-impulse/` -- Quickshell UI settings
- `.config/quickshell/` -- Quickshell panel/sidebar QML
- `.config/kitty/` -- Terminal
- `.config/fish/` -- Shell
- `.config/fuzzel/` -- App launcher
- `.config/btop/`, `.config/cava/` -- System monitor, audio visualizer
- `.local/share/applications/` -- Custom .desktop entries (Obsidian, Steam)

## Known Issues & Fixes

### Workspace Switching on Bar Not Working
If scrolling/clicking on the quickshell bar doesn't switch workspaces, the dispatcher syntax in `Workspaces.qml` needs updating to Lua format (see Key Changes section above).

### Duplicate App Launches
If apps launch twice (e.g., Super+E opens two Thunar windows), check that keybinds aren't defined in both `hyprland/keybinds.lua` and `custom/keybinds.lua`. In Lua, duplicate binds don't override - they both execute. Comment out the one in `hyprland/keybinds.lua`.

### Super Key Not Working
If the Super key doesn't trigger quickshell search, ensure:
1. Quickshell is running: `ps aux | grep "qs -c ii"`
2. The global submap dispatch command ran on startup (see Critical Autostart Command)
3. Keybinds use `hl.dsp.global("quickshell:...")` not `hl.dsp.exec_cmd("hyprctl dispatch global...")`
