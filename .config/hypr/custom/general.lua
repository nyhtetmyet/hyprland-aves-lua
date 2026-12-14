-- Put general config stuff here
-- Here's a list of every variable: https://wiki.hyprland.org/Configuring/Variables/

-- monitor=,addreserved, 0, 0, 0, 0 # Custom reserved area

-- HDMI port: mirror display. To see device name, use `hyprctl monitors`

hl.env("GDK_SCALE", "1.175")
hl.env("QT_SCALE_FACTOR", "1.175")

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})
