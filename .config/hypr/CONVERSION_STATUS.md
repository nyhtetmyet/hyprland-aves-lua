# Hyprland Lua Conversion Status

## ✅ Conversion Complete

All Hyprland configuration files have been successfully converted from the deprecated .conf format to the new Lua format required by Hyprland 0.57.2+.

**Verification Result:** `config ok`

## Converted Files

### Core Configuration
- ✅ **hyprland.lua** - Main entry point with dofile() structure
- ✅ **hyprland/env.lua** - Environment variables using hl.env()
- ✅ **hyprland/execs.lua** - Autostart applications using hl.on("hyprland.start")
- ✅ **hyprland/general.lua** - General settings, animations, decorations using hl.config()
- ✅ **hyprland/colors.lua** - Border and background colors
- ✅ **hyprland/rules.lua** - Window, workspace, and layer rules
- ✅ **hyprland/keybinds.lua** - All ~268 keybinds converted to hl.bind() format

### Custom Overrides
- ✅ **custom/env.lua** - Custom environment variables
- ✅ **custom/execs.lua** - Custom autostart applications
- ✅ **custom/general.lua** - Custom general settings
- ✅ **custom/rules.lua** - Custom rules
- ✅ **custom/keybinds.lua** - Custom keybind overrides (Zen browser, Thunar, etc.)

### Monitor & Workspace Configuration
- ✅ **monitors.lua** - Display configuration (eDP-1 at 2256x1504@60, 1.175 scaling)
- ✅ **workspaces.lua** - Workspace rules

## Key Conversion Changes

### Environment Variables
```lua
-- Old: env = XCURSOR_SIZE,24
-- New:
hl.env("XCURSOR_SIZE", "24")
```

### Autostart Applications
```lua
-- Old: exec-once = hyprctl dispatch submap global
-- New:
hl.on("hyprland.start", function()
    hl.exec_cmd("hyprctl dispatch submap global")
end)
```

### Configuration Sections
```lua
-- Old: general { gaps_in = 5 }
-- New:
hl.config({
    general = { gaps_in = 5 }
})
```

### Keybinds - Critical Syntax
The most complex conversion was keybinds. The Lua format uses **plus signs throughout**:

```lua
-- Old .conf format: bind = Super, Tab, exec, command
-- New Lua format:
hl.bind("SUPER + Tab", hl.dsp.exec_cmd("command"))

-- Old: bind = Super+Shift, S, exec, screenshot
-- New:
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("screenshot"))

-- Old: bind = ,XF86AudioMute, exec, wpctl
-- New:
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl ..."))
```

### Bind Flags Conversion
- `bind` → no flags
- `binde` → `{ repeating = true }`
- `bindl` → `{ locked = true }`
- `bindld` → `{ locked = true, description = "..." }`
- `bindle` → `{ locked = true, repeating = true }`
- `bindm` → `{ mouse = true }`
- `bindit`/`binditn` → `{ non_consuming = true }`
- `bindid` → `{ release = true }`
- `bindp` → `{ pass = true }`
- `bindd` → includes `description` in flags

### Dispatchers Conversion
- `exec` → `hl.dsp.exec_cmd("command")`
- `movefocus, l` → `hl.dsp.focus({ direction = "left" })`
- `movewindow, l` → `hl.dsp.window.move({ direction = "left" })`
- `killactive` → `hl.dsp.window.close()`
- `togglefloating` → `hl.dsp.window.float({ action = "toggle" })`
- `fullscreen, 0` → `hl.dsp.window.fullscreen({ mode = 0 })`
- `togglespecialworkspace` → `hl.dsp.workspace.toggle_special()`
- `global, quickshell:*` → `hl.dsp.exec_cmd("hyprctl dispatch global quickshell:...")`
- Mouse drag → `hl.dsp.window.drag()`
- Mouse resize → `hl.dsp.window.resize()`

### Rules Conversion
```lua
-- Old: windowrulev2 = float, class:^(kitty)$
-- New:
hl.window_rule({
    match = { window_class = "^kitty$" },
    float = true
})

-- Old: workspace = 1, monitor:eDP-1
-- New:
hl.workspace_rule({
    workspace = 1,
    monitor = "eDP-1"
})
```

## Important Notes

### Submap System
Your configuration uses submaps extensively, particularly the critical **`submap = global`** dispatch in your autostart. This is essential and must remain:

```lua
hl.on("hyprland.start", function()
    hl.exec_cmd("hyprctl dispatch submap global")
end)
```

**DO NOT REMOVE** - This enables all your keybinds.

### Custom Keybind Overrides
Your custom/keybinds.lua overrides several defaults:
- **Browser**: Zen Browser via Flatpak instead of default browser list
- **File Manager**: Thunar instead of default file manager list
- **Screenshot**: Improved hyprshot with fractional scaling fix
- **Screen Recording**: Direct script call to fix quickshell stop issues
- **Launcher**: Super+Space workaround for Super key search

### Virtual Machine Submap
Your VM submap system is preserved:
- Super+Alt+F1 enters `virtual-machine` submap (disables keybinds)
- Super+Alt+F1 again exits back to `global` submap (re-enables keybinds)

### Animation Curves
All custom animation curves are preserved:
- `emphasizedDecel` with bezier curve
- `menu_accel` for menu animations
- Custom workspace switching animations

## Files Location

All converted files are in:
- **Active config**: `~/.config/hypr/`
- **Git repo**: `~/hyprland-aves/.config/hypr/`

Original .conf files remain untouched for reference.

## Next Steps

1. **Backup current session** before restarting
2. **Test the configuration**: Log out and log back into Hyprland
3. **Verify keybinds work**: Test your most-used shortcuts
4. **Check quickshell integration**: Ensure IPC calls work properly
5. **Monitor for issues**: Check `~/.cache/hyprland/hyprland.log` if anything breaks

## Verification Command

```bash
Hyprland --verify-config -c ~/.config/hypr/hyprland.lua
```

Expected output: `config ok`

## Rollback Plan

If issues occur, restore original config:
```bash
cd ~/.config/hypr
# Rename Lua files
mv hyprland.lua hyprland.lua.backup
# The old .conf files are still present and can be used with Hyprland 0.54 or earlier
```

## Configuration Statistics

- **Total lines converted**: ~788 lines
- **Keybinds converted**: ~268 individual binds
- **Files converted**: 13 files
- **Environment variables**: 20+
- **Autostart applications**: 10+
- **Window rules**: 50+
- **Layer rules**: 30+

## Known Limitations

1. **Hyprbars plugin**: Plugin configuration is commented out as plugin configs may require different handling in Lua
2. **Gestures**: Some 4-finger gesture dispatchers are commented out pending syntax clarification

## Documentation References

- [Hyprland Wiki - Lua Configuration](https://wiki.hypr.land/configuring/core/binds/)
- [Hyprland Wiki - Binds](https://wiki.hypr.land/configuring/core/binds/)
- [Hyprland Wiki - Dispatchers](https://wiki.hypr.land/configuring/dispatchers/)

---

**Conversion completed**: December 14, 2024  
**Hyprland version**: 0.57.2+  
**Configuration format**: Lua (hyprlang deprecated)
