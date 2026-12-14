-- Custom keybinds
-- See https://wiki.hyprland.org/Configuring/Binds/

local qsConfig = "ii"

--
-- User
-- Edit shell config
hl.bind("CTRL + SUPER + Slash", hl.dsp.exec_cmd("xdg-open ~/.config/illogical-impulse/config.json"), {
    description = "Edit shell config"
})

-- Edit extra keybinds
hl.bind("CTRL + SUPER + ALT + Slash", hl.dsp.exec_cmd("xdg-open ~/.config/hypr/custom/keybinds.conf"), {
    description = "Edit extra keybinds"
})

--
-- Apps
-- (Original binds are commented out in the conf file)

-- Browser to Zen (overrides main config)
hl.bind("SUPER + W", hl.dsp.exec_cmd("flatpak run app.zen_browser.zen"), {
    description = "Browser"
})

-- File manager to Thunar (overrides main config)
hl.bind("SUPER + E", hl.dsp.exec_cmd("thunar"), {
    description = "File manager"
})

-- Fullscreen screenshot (no selection, no regions)
hl.bind("SUPER + Print", hl.dsp.exec_cmd("grim - | wl-copy && notify-send 'Screenshot' 'Full screen captured to clipboard'"), {
    description = "Fullscreen screenshot"
})

-- Improved Region Snip for Fractional Scaling (overrides main config)
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m region -o ~/Pictures/screenshots -- --scale 1"), {
    description = "Screen snip"
})

-- Screen recording (toggle start/stop) - bypasses quickshell to fix stop not working (overrides main config)
hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd("~/.config/quickshell/ii/scripts/videos/record.sh --sound"), {
    locked = true,
    description = "Screen recording"
})

-- Workaround for Super key search not working with bindid
-- Use Super+Space to open search/launcher (since Super alone doesn't work)
hl.bind("SUPER + Space", hl.dsp.exec_cmd("hyprctl dispatch global quickshell:searchToggleRelease || fuzzel"), {
    description = "Open search/launcher"
})
