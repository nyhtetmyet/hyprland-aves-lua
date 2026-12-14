-- Hyprland Lua Configuration
-- Converted from hyprland.conf split-file structure
-- This file sources other files in `hyprland` and `custom` folders

-- Quickshell config variable
local qsConfig = "ii"

-- Critical startup: submap dispatch to enable keybinds
-- DO NOT REMOVE THIS OR YOU WON'T BE ABLE TO USE ANY KEYBIND
hl.on("hyprland.start", function()
    hl.exec_cmd("hyprctl dispatch submap global")
end)

-- Environment variables
dofile("/home/nyhtetmyet/.config/hypr/hyprland/env.lua")
dofile("/home/nyhtetmyet/.config/hypr/custom/env.lua")

-- Defaults
dofile("/home/nyhtetmyet/.config/hypr/hyprland/execs.lua")
dofile("/home/nyhtetmyet/.config/hypr/hyprland/general.lua")
dofile("/home/nyhtetmyet/.config/hypr/hyprland/rules.lua")
dofile("/home/nyhtetmyet/.config/hypr/hyprland/colors.lua")
dofile("/home/nyhtetmyet/.config/hypr/hyprland/keybinds.lua")

-- Custom
dofile("/home/nyhtetmyet/.config/hypr/custom/execs.lua")
dofile("/home/nyhtetmyet/.config/hypr/custom/general.lua")
dofile("/home/nyhtetmyet/.config/hypr/custom/rules.lua")
dofile("/home/nyhtetmyet/.config/hypr/custom/keybinds.lua")

-- nwg-displays support
dofile("/home/nyhtetmyet/.config/hypr/workspaces.lua")
dofile("/home/nyhtetmyet/.config/hypr/monitors.lua")

-- XWayland configuration
hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})
