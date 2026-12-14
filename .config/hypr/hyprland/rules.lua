-- Window, Workspace, and Layer Rules

-- ######## Window rules ########

-- Disable blur for xwayland context menus
hl.window_rule({
    name = "xwayland-empty-blur",
    match = { class = "^()$", title = "^()$" },
    no_blur = true,
})

-- Disable blur for every window
hl.window_rule({
    name = "all-windows-no-blur",
    match = { class = ".*" },
    no_blur = true,
})

-- Floating windows
hl.window_rule({
    name = "open-file-center",
    match = { title = "^(Open File)(.*)$" },
    center = true,
    float = true,
})

hl.window_rule({
    name = "select-file-center",
    match = { title = "^(Select a File)(.*)$" },
    center = true,
    float = true,
})

hl.window_rule({
    name = "choose-wallpaper",
    match = { title = "^(Choose wallpaper)(.*)$" },
    center = true,
    float = true,
    size = "(monitor_w*.60) (monitor_h*.65)",
})

hl.window_rule({
    name = "open-folder-center",
    match = { title = "^(Open Folder)(.*)$" },
    center = true,
    float = true,
})

hl.window_rule({
    name = "save-as-center",
    match = { title = "^(Save As)(.*)$" },
    center = true,
    float = true,
})

hl.window_rule({
    name = "library-center",
    match = { title = "^(Library)(.*)$" },
    center = true,
    float = true,
})

hl.window_rule({
    name = "file-upload-center",
    match = { title = "^(File Upload)(.*)$" },
    center = true,
    float = true,
})

hl.window_rule({
    name = "wants-to-save",
    match = { title = "^(.*)(wants to save)$" },
    center = true,
    float = true,
})

hl.window_rule({
    name = "wants-to-open",
    match = { title = "^(.*)(wants to open)$" },
    center = true,
    float = true,
})

hl.window_rule({
    name = "blueberry-float",
    match = { class = "^(blueberry\\.py)$" },
    float = true,
})

hl.window_rule({
    name = "guifetch-float",
    match = { class = "^(guifetch)$" },
    float = true,
})

hl.window_rule({
    name = "pavucontrol-float",
    match = { class = "^(pavucontrol)$" },
    float = true,
    size = "(monitor_w*.45) (monitor_h*.45)",
    center = true,
})

hl.window_rule({
    name = "pavucontrol-org-float",
    match = { class = "^(org.pulseaudio.pavucontrol)$" },
    float = true,
    size = "(monitor_w*.45) (monitor_h*.45)",
    center = true,
})

hl.window_rule({
    name = "nm-connection-editor-float",
    match = { class = "^(nm-connection-editor)$" },
    float = true,
    size = "(monitor_w*.45) (monitor_h*.45)",
    center = true,
})

hl.window_rule({
    name = "plasmawindowed-float",
    match = { class = ".*plasmawindowed.*" },
    float = true,
})

hl.window_rule({
    name = "kcm-float",
    match = { class = "kcm_.*" },
    float = true,
})

hl.window_rule({
    name = "bluedevilwizard-float",
    match = { class = ".*bluedevilwizard" },
    float = true,
})

hl.window_rule({
    name = "welcome-float",
    match = { title = ".*Welcome" },
    float = true,
})

hl.window_rule({
    name = "ii-settings-float",
    match = { title = "^(illogical-impulse Settings)$" },
    float = true,
})

hl.window_rule({
    name = "shell-conflicts-float",
    match = { title = ".*Shell conflicts.*" },
    float = true,
})

hl.window_rule({
    name = "portal-kde-float",
    match = { class = "org.freedesktop.impl.portal.desktop.kde" },
    float = true,
    size = "(monitor_w*.60) (monitor_h*.65)",
})

hl.window_rule({
    name = "zotero-float",
    match = { class = "^(Zotero)$" },
    float = true,
    size = "(monitor_w*.45) (monitor_h*.45)",
})

-- Move
-- kde-material-you-colors spawns a window when changing dark/light theme. This is to make sure it doesn't interfere at all.
hl.window_rule({
    name = "plasma-changeicons-hide",
    match = { class = "^(plasma-changeicons)$" },
    float = true,
    no_initial_focus = true,
    move = "999999 999999",
})

-- stupid dolphin copy
hl.window_rule({
    name = "dolphin-copy-move",
    match = { title = "^(Copying — Dolphin)$" },
    move = "40 80",
})

-- Tiling
hl.window_rule({
    name = "warp-tile",
    match = { class = "^dev\\.warp\\.Warp$" },
    tile = true,
})

-- Picture-in-Picture
hl.window_rule({
    name = "pip-float",
    match = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" },
    float = true,
    keep_aspect_ratio = true,
    move = "(monitor_w*.73) (monitor_h*.72)",
    size = "(monitor_w*.25) (monitor_h*.25)",
    pin = true,
})

-- --- Tearing ---
hl.window_rule({
    name = "exe-tearing",
    match = { title = ".*\\.exe" },
    immediate = true,
})

hl.window_rule({
    name = "minecraft-tearing",
    match = { title = ".*minecraft.*" },
    immediate = true,
})

hl.window_rule({
    name = "steam-app-tearing",
    match = { class = "^(steam_app).*" },
    immediate = true,
})

-- Fix Jetbrain IDEs focus/rerendering problem
hl.window_rule({
    name = "jetbrains-fix",
    match = { class = "^jetbrains-.*$", float = true, title = "^$|^\\s$|^win\\d+$" },
    no_initial_focus = true,
})

-- No shadow for tiled windows (matches windows that are not floating).
hl.window_rule({
    name = "tiled-no-shadow",
    match = { float = false },
    no_shadow = true,
})

-- ######## Workspace rules ########
hl.workspace_rule({
    workspace = "special:special",
    gaps_out = 30,
})

-- ######## Layer rules ########
hl.layer_rule({
    name = "all-xray",
    match = { namespace = ".*" },
    xray = true,
})

-- layerrule = match:namespace .*, no_anim on
hl.layer_rule({
    name = "walker-noanim",
    match = { namespace = "walker" },
    no_anim = true,
})

hl.layer_rule({
    name = "selection-noanim",
    match = { namespace = "selection" },
    no_anim = true,
})

hl.layer_rule({
    name = "overview-noanim",
    match = { namespace = "overview" },
    no_anim = true,
})

hl.layer_rule({
    name = "anyrun-noanim",
    match = { namespace = "anyrun" },
    no_anim = true,
})

hl.layer_rule({
    name = "indicator-noanim",
    match = { namespace = "indicator.*" },
    no_anim = true,
})

hl.layer_rule({
    name = "osk-noanim",
    match = { namespace = "osk" },
    no_anim = true,
})

hl.layer_rule({
    name = "hyprpicker-noanim",
    match = { namespace = "hyprpicker" },
    no_anim = true,
})

hl.layer_rule({
    name = "noanim-noanim",
    match = { namespace = "noanim" },
    no_anim = true,
})

hl.layer_rule({
    name = "gtk-layer-shell-blur",
    match = { namespace = "gtk-layer-shell" },
    blur = true,
    ignore_alpha = 0,
})

hl.layer_rule({
    name = "launcher-blur",
    match = { namespace = "launcher" },
    blur = true,
    ignore_alpha = 0.5,
})

hl.layer_rule({
    name = "notifications-blur",
    match = { namespace = "notifications" },
    blur = true,
    ignore_alpha = 0.69,
})

hl.layer_rule({
    name = "logout-dialog-blur",
    match = { namespace = "logout_dialog" },
    blur = true,
})

-- ags
hl.layer_rule({
    name = "sideleft-anim",
    match = { namespace = "sideleft.*" },
    animation = "slide left",
})

hl.layer_rule({
    name = "sideright-anim",
    match = { namespace = "sideright.*" },
    animation = "slide right",
})

hl.layer_rule({
    name = "session-blur",
    match = { namespace = "session[0-9]*" },
    blur = true,
})

hl.layer_rule({
    name = "bar-blur",
    match = { namespace = "bar[0-9]*" },
    blur = true,
    ignore_alpha = 0.6,
})

hl.layer_rule({
    name = "barcorner-blur",
    match = { namespace = "barcorner.*" },
    blur = true,
    ignore_alpha = 0.6,
})

hl.layer_rule({
    name = "dock-blur",
    match = { namespace = "dock[0-9]*" },
    blur = true,
    ignore_alpha = 0.6,
})

hl.layer_rule({
    name = "indicator-blur",
    match = { namespace = "indicator.*" },
    blur = true,
    ignore_alpha = 0.6,
})

hl.layer_rule({
    name = "overview-blur",
    match = { namespace = "overview[0-9]*" },
    blur = true,
    ignore_alpha = 0.6,
})

hl.layer_rule({
    name = "cheatsheet-blur",
    match = { namespace = "cheatsheet[0-9]*" },
    blur = true,
    ignore_alpha = 0.6,
})

hl.layer_rule({
    name = "sideright-blur",
    match = { namespace = "sideright[0-9]*" },
    blur = true,
    ignore_alpha = 0.6,
})

hl.layer_rule({
    name = "sideleft-blur",
    match = { namespace = "sideleft[0-9]*" },
    blur = true,
    ignore_alpha = 0.6,
})

hl.layer_rule({
    name = "osk-blur",
    match = { namespace = "osk[0-9]*" },
    blur = true,
    ignore_alpha = 0.6,
})

-- Quickshell
-- Quickshell: illogical-impulse
hl.layer_rule({
    name = "quickshell-blur-popups",
    match = { namespace = "quickshell:.*" },
    blur_popups = true,
})

hl.layer_rule({
    name = "quickshell-blur",
    match = { namespace = "quickshell:.*" },
    blur = true,
    ignore_alpha = 0.79,
})

hl.layer_rule({
    name = "quickshell-bar-anim",
    match = { namespace = "quickshell:bar" },
    animation = "slide",
})

hl.layer_rule({
    name = "quickshell-actionCenter-noanim",
    match = { namespace = "quickshell:actionCenter" },
    no_anim = true,
})

hl.layer_rule({
    name = "quickshell-cheatsheet-anim",
    match = { namespace = "quickshell:cheatsheet" },
    animation = "slide bottom",
})

hl.layer_rule({
    name = "quickshell-dock-anim",
    match = { namespace = "quickshell:dock" },
    animation = "slide bottom",
})

hl.layer_rule({
    name = "quickshell-screenCorners-anim",
    match = { namespace = "quickshell:screenCorners" },
    animation = "popin 120%",
})

hl.layer_rule({
    name = "quickshell-lockWindowPusher-noanim",
    match = { namespace = "quickshell:lockWindowPusher" },
    no_anim = true,
})

hl.layer_rule({
    name = "quickshell-notificationPopup-anim",
    match = { namespace = "quickshell:notificationPopup" },
    animation = "fade",
})

hl.layer_rule({
    name = "quickshell-overlay-noanim",
    match = { namespace = "quickshell:overlay" },
    no_anim = true,
    ignore_alpha = 1,
})

hl.layer_rule({
    name = "quickshell-overview-noanim",
    match = { namespace = "quickshell:overview" },
    no_anim = true,
})

hl.layer_rule({
    name = "quickshell-osk-anim",
    match = { namespace = "quickshell:osk" },
    animation = "slide bottom",
})

hl.layer_rule({
    name = "quickshell-polkit-noanim",
    match = { namespace = "quickshell:polkit" },
    no_anim = true,
})

hl.layer_rule({
    name = "quickshell-popup-xray",
    match = { namespace = "quickshell:popup" },
    xray = false,
    ignore_alpha = 1,
})

hl.layer_rule({
    name = "quickshell-mediaControls-ignore",
    match = { namespace = "quickshell:mediaControls" },
    ignore_alpha = 1,
})

hl.layer_rule({
    name = "quickshell-reloadPopup-anim",
    match = { namespace = "quickshell:reloadPopup" },
    animation = "slide",
})

hl.layer_rule({
    name = "quickshell-regionSelector-noanim",
    match = { namespace = "quickshell:regionSelector" },
    no_anim = true,
})

hl.layer_rule({
    name = "quickshell-screenshot-noanim",
    match = { namespace = "quickshell:screenshot" },
    no_anim = true,
})

hl.layer_rule({
    name = "quickshell-session-blur-noanim",
    match = { namespace = "quickshell:session" },
    blur = true,
    no_anim = true,
    ignore_alpha = 0,
})

hl.layer_rule({
    name = "quickshell-sidebarRight-anim",
    match = { namespace = "quickshell:sidebarRight" },
    animation = "slide right",
})

hl.layer_rule({
    name = "quickshell-sidebarLeft-anim",
    match = { namespace = "quickshell:sidebarLeft" },
    animation = "slide left",
})

hl.layer_rule({
    name = "quickshell-verticalBar-anim",
    match = { namespace = "quickshell:verticalBar" },
    animation = "slide",
})

hl.layer_rule({
    name = "quickshell-osk-order",
    match = { namespace = "quickshell:osk" },
    order = -1,
})

-- Quickshell: waffles
hl.layer_rule({
    name = "quickshell-wallpaperSelector-anim",
    match = { namespace = "quickshell:wallpaperSelector" },
    animation = "slide top",
})

hl.layer_rule({
    name = "quickshell-wNotificationCenter-noanim",
    match = { namespace = "quickshell:wNotificationCenter" },
    no_anim = true,
})

hl.layer_rule({
    name = "quickshell-wOnScreenDisplay-noanim",
    match = { namespace = "quickshell:wOnScreenDisplay" },
    no_anim = true,
})

hl.layer_rule({
    name = "quickshell-wStartMenu-noanim",
    match = { namespace = "quickshell:wStartMenu" },
    no_anim = true,
})

hl.layer_rule({
    name = "quickshell-wTaskView-ignore-noanim",
    match = { namespace = "quickshell:wTaskView" },
    ignore_alpha = 0,
    no_anim = true,
})

-- Launchers need to be FAST
hl.layer_rule({
    name = "gtk4-layer-shell-noanim",
    match = { namespace = "gtk4-layer-shell" },
    no_anim = true,
})
