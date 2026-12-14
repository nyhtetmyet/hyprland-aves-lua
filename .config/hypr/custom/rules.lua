-- You can put custom rules here
-- Window/layer rules: https://wiki.hyprland.org/Configuring/Window-Rules/
-- Workspace rules: https://wiki.hyprland.org/Configuring/Workspace-Rules/

-- ######## Window rules ########

-- Uncomment to apply global transparency to all windows:
-- hl.window_rule({
--     name = "global-transparency",
--     match = { class = ".*" },
--     opacity = "0.89 override 0.89 override",
-- })

-- Disable blur for all xwayland apps
-- hl.window_rule({
--     name = "xwayland-no-blur",
--     match = { xwayland = true },
--     no_blur = true,
-- })
