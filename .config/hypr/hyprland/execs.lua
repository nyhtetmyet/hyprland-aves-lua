-- Autostart applications and services
-- Bar, wallpaper
hl.on("hyprland.start", function()
    hl.exec_cmd("~/.config/hypr/hyprland/scripts/start_geoclue_agent.sh")
end)

hl.on("hyprland.start", function()
    hl.exec_cmd("qs -c ii")
end)

hl.on("hyprland.start", function()
    hl.exec_cmd("~/.config/hypr/custom/scripts/__restore_video_wallpaper.sh")
end)

-- Core components (authentication, lock screen, notification daemon)
hl.on("hyprland.start", function()
    hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
end)

hl.on("hyprland.start", function()
    hl.exec_cmd("hypridle")
end)

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --all")
end)

hl.on("hyprland.start", function()
    hl.exec_cmd("sleep 1 && dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
end)

-- Audio
hl.on("hyprland.start", function()
    hl.exec_cmd("easyeffects --hide-window --service-mode")
end)

-- Clipboard: history
hl.on("hyprland.start", function()
    hl.exec_cmd("wl-paste --type text --watch bash -c 'cliphist store && qs -c ii ipc call cliphistService update'")
end)

hl.on("hyprland.start", function()
    hl.exec_cmd("wl-paste --type image --watch bash -c 'cliphist store && qs -c ii ipc call cliphistService update'")
end)

-- Cursor
hl.on("hyprland.start", function()
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Classic 24")
end)

-- For fedora to setup polkit
hl.on("hyprland.start", function()
    hl.exec_cmd("/usr/libexec/kf6/polkit-kde-authentication-agent-1")
end)
