-------------------------------
---- WALLPAPER BORDER COLORS ---
-------------------------------

-- Read colors written by ~/.config/hypr/wallpaper.sh into wallpaper-hyprland-custom.conf
local function load_wallpaper_colors()
    local active = "rgba(190,175,171,1)"
    local inactive = "rgba(9,10,10,1)"
    local path = (os.getenv("HOME") or "") .. "/.config/hypr/wallpaper-hyprland-custom.conf"
    local f = io.open(path, "r")
    if f then
        for line in f:lines() do
            local a = line:match("col%.active_border%s*=%s*(%S+)")
            if a then active = a end
            local i = line:match("col%.inactive_border%s*=%s*(%S+)")
            if i then inactive = i end
        end
        f:close()
    end
    return active, inactive
end

local active_border, inactive_border = load_wallpaper_colors()


------------------
---- MONITORS ----
------------------

hl.monitor({
    output    = "desc:HP Inc. HP 524pf VNG50506KQ",
    mode      = "1920x1080@100.00000",
    position  = "1280x0",
    scale     = 1.0,
    transform = 0,
    vrr       = 0,
})

hl.monitor({
    output   = "desc:Chimei Innolux Corporation 0x1614",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
    mirror   = "desc:HP Inc. HP 524pf VNG50506KQ",
})


--------------------
---- WORKSPACES ----
--------------------

hl.workspace_rule({ workspace = "1", monitor = "HDMI-A-1", default = true, persistent = true })
hl.workspace_rule({ workspace = "2", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "3", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "4", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "5", monitor = "HDMI-A-1" })

-- Smart gaps / no gaps when only
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- Dark theme preferences
hl.env("GTK_THEME", "Adwaita:dark")
hl.env("GTK2_RC_FILES", "/usr/share/themes/Adwaita-dark/gtk-2.0/gtkrc")
hl.env("QT_STYLE_OVERRIDE", "Adwaita-Dark")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")


-------------------
---- AUTOSTART ----
-------------------

-- exec-once equivalents
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("wl-paste --watch cliphist store")
    hl.exec_cmd("handy --start-hidden")
    hl.exec_cmd("hyprdynamicmonitors run")
    hl.exec_cmd("opencode serve --service")
    hl.exec_cmd("ydotoold")
    hl.exec_cmd("xwaylandvideobridge")
    hl.exec_cmd("swayosd-server")
    hl.exec_cmd("swaync")
end)

-- exec equivalents (run on load/reload)
hl.exec_cmd('gsettings set org.gnome.desktop.interface gtk-theme "YOUR_DARK_GTK3_THEME"')
hl.exec_cmd('gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"')


-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in           = 3,
        gaps_out          = 3,
        border_size       = 2,
        no_focus_fallback = false,
        col = {
            active_border   = active_border,
            inactive_border = inactive_border,
        },
    },

    decoration = {
        rounding = 6,
    },

    debug = {
        disable_logs = false,
        disable_time = false,
    },

    misc = {
        focus_on_activate          = true,
        disable_hyprland_logo      = true,
        disable_splash_rendering   = true,
        mouse_move_focuses_monitor = false,
        initial_workspace_tracking = 1,
    },

    input = {
        kb_layout                   = "us",
        follow_mouse                = 2,
        repeat_delay                = 250,
        repeat_rate                 = 30,
        float_switch_override_focus = 0,

        touchpad = {
            natural_scroll       = false,
            scroll_factor        = 0.25,
            disable_while_typing = true,
            clickfinger_behavior = true,
        },
    },

    xwayland = {
        force_zero_scaling = true,
    },

    binds = {
        allow_pin_fullscreen = true,
    },
})


--------------------
---- ANIMATIONS ----
--------------------

hl.animation({ leaf = "windowsIn",     enabled = false })
hl.animation({ leaf = "windowsMove",   enabled = false })
hl.animation({ leaf = "workspaces",    enabled = false })
hl.animation({ leaf = "windowsOut",    enabled = false })
hl.animation({ leaf = "fadeIn",        enabled = false })
hl.animation({ leaf = "fadeLayersIn",  enabled = false })
hl.animation({ leaf = "fadeLayersOut", enabled = false })
hl.animation({ leaf = "fadeOut",       enabled = false })
hl.animation({ leaf = "layersIn",      enabled = false })


-----------------
---- DEVICES ----
-----------------

hl.device({
    name          = "wch.cn-wireless-gaming-mouse",
    sensitivity   = 0.3,
    accel_profile = "flat",
})

hl.device({
    name          = "syna2ba6:00-06cb:cf00-touchpad",
    sensitivity   = 0.4,
    accel_profile = "flat",
})


---------------------
---- KEYBINDINGS ----
---------------------

local mod = "ALT"

-- Resizing windows
hl.bind(mod .. " + SHIFT + h", hl.dsp.window.resize({ x = -40, y = 0,   relative = true }))
hl.bind(mod .. " + SHIFT + l", hl.dsp.window.resize({ x = 40,  y = 0,   relative = true }))
hl.bind(mod .. " + SHIFT + k", hl.dsp.window.resize({ x = 0,   y = -40, relative = true }))
hl.bind(mod .. " + SHIFT + j", hl.dsp.window.resize({ x = 0,   y = 40,  relative = true }))

-- Moving windows
hl.bind(mod .. " + CTRL + h", hl.dsp.window.move({ direction = "left" }))
hl.bind(mod .. " + CTRL + l", hl.dsp.window.move({ direction = "right" }))
hl.bind(mod .. " + CTRL + k", hl.dsp.window.move({ direction = "up" }))
hl.bind(mod .. " + CTRL + j", hl.dsp.window.move({ direction = "down" }))

-- Quick binds for apps
hl.bind(mod .. " + SHIFT + s", hl.dsp.exec_cmd("kitty"))
hl.bind(mod .. " + SHIFT + a", hl.dsp.exec_cmd("zsh -ic '$DOTFILES_PATH/scripts/andcli-launcher.sh'"))
hl.bind(mod .. " + SHIFT + d", hl.dsp.exec_cmd("firefox"))

-- Window actions
hl.bind(mod .. " + q",         hl.dsp.window.close())
hl.bind(mod .. " + SHIFT + q", hl.dsp.exit())
hl.bind(mod .. " + v",         hl.dsp.window.float({ action = "toggle" }))

-- Fullscreen with ALT+f, ALT+SHIFT+f, and ALT+;, ALT+SHIFT+;
hl.bind(mod .. " + f",                 hl.dsp.window.fullscreen_state({ internal = 1, client = -1, action = "toggle" }))
hl.bind(mod .. " + SHIFT + f",         hl.dsp.window.fullscreen())
hl.bind(mod .. " + semicolon",         hl.dsp.window.fullscreen_state({ internal = 1, client = -1, action = "toggle" }))
hl.bind(mod .. " + SHIFT + semicolon", hl.dsp.window.fullscreen())

-- Launcher & wallpaper
hl.bind("SUPER + SUPER_L", hl.dsp.exec_cmd("rofi -show drun"), { release = true })
hl.bind(mod .. " + w",     hl.dsp.exec_cmd("~/.config/hypr/wallpaper.sh"))

-- Cycle windows & bring active to top
local cycleNext  = hl.dsp.window.cycle_next()
local cyclePrev  = hl.dsp.window.cycle_next({ next = false })
local bringToTop = hl.dsp.window.alter_zorder({ mode = "top" })

hl.bind(mod .. " + Tab", function()
    hl.dispatch(cycleNext)
    hl.dispatch(bringToTop)
end)
hl.bind(mod .. " + SHIFT + Tab", function()
    hl.dispatch(cyclePrev)
    hl.dispatch(bringToTop)
end)

-- Media & brightness keys
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("swayosd-client --output-volume +10"))
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("swayosd-client --output-volume -10"))
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"))
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("swayosd-client --brightness +8"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("swayosd-client --brightness -8"))
hl.bind("XF86AudioPlay",         hl.dsp.exec_cmd("swayosd-client --playerctl play-pause"))
hl.bind("XF86AudioPrev",         hl.dsp.exec_cmd("swayosd-client --playerctl prev"))
hl.bind("XF86AudioNext",         hl.dsp.exec_cmd("swayosd-client --playerctl next"))
hl.bind("F4",                    hl.dsp.exec_cmd("swayosd-client --input-volume mute-toggle"))

-- Switch workspaces and move windows to workspaces 1-5
for i = 1, 5 do
    hl.bind(mod .. " + " .. i,         hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

-- Hide application with ALT+CTRL+SHIFT+h
local toggleMagic = hl.dsp.workspace.toggle_special("magic")
local moveCurrent = hl.dsp.window.move({ workspace = "+0" })
local moveMagic   = hl.dsp.window.move({ workspace = "special:magic" })

hl.bind(mod .. " + CTRL + SHIFT + h", function()
    hl.dispatch(toggleMagic)
    hl.dispatch(moveCurrent)
    hl.dispatch(toggleMagic)
    hl.dispatch(moveMagic)
    hl.dispatch(toggleMagic)
end)

-- Clipboard history
hl.bind("SUPER + V", hl.dsp.exec_cmd("cliphist list | rofi -dmenu -display-columns 2 | cliphist decode | wl-copy"))

-- Vim bindings for moving focus
hl.bind(mod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + j", hl.dsp.focus({ direction = "down" }))
hl.bind(mod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + l", hl.dsp.focus({ direction = "right" }))

-- ALT+space to alternate between tiling and floating windows
local cycleTiled    = hl.dsp.window.cycle_next({ tiled = true })
local cycleFloating = hl.dsp.window.cycle_next({ floating = true })

hl.bind("ALT + space", function()
    local win = hl.get_active_window()
    if win and win.floating then
        hl.dispatch(cycleTiled)
    else
        hl.dispatch(cycleFloating)
    end
end)

-- Screenshots
hl.bind("Print",           hl.dsp.exec_cmd("hyprshot --mode region --clipboard-only --freeze"))
hl.bind("CTRL + SHIFT + x", hl.dsp.exec_cmd("hyprshot --mode region --clipboard-only --freeze"))
hl.bind("SHIFT + Print",   hl.dsp.exec_cmd("hyprshot --mode region --output-folder /home/ares/Pictures/screenshots/ --freeze"))

-- Handy transcription toggle
hl.bind("SHIFT + End", hl.dsp.exec_cmd("handy --toggle-transcription"))

-- Mouse move/resize
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })


---------------------
---- LAYER RULES ----
---------------------

hl.layer_rule({
    name         = "layerrule-1",
    match        = { namespace = "waybar" },
    blur         = true,
    ignore_alpha = 0.5,
})


----------------------
---- WINDOW RULES ----
----------------------

hl.window_rule({
    name             = "windowrule-1",
    match            = { class = "^(flameshot)$" },
    no_anim          = true,
    float            = true,
    move             = "0 0",
    pin              = true,
    no_initial_focus = true,
})

hl.window_rule({
    name             = "windowrule-2",
    match            = { class = "^(xwaylandvideobridge)$" },
    opacity          = "0.0 override",
    no_anim          = true,
    no_initial_focus = true,
    max_size         = "1 1",
    no_blur          = true,
    no_focus         = true,
})

hl.window_rule({
    name    = "windowrule-3",
    match   = { class = "Spotify" },
    opacity = "0.8 override 0.8 override",
})

hl.window_rule({
    name  = "windowrule-4",
    match = { class = "hyprland-share-picker" },
    float = true,
})

-- Float Firefox Picture-in-Picture overlay
hl.window_rule({
    name    = "windowrule-5",
    match   = { class = "^(firefox)$", initial_title = "^(Picture-in-Picture)$" },
    float   = true,
    pin     = true,
    no_blur = true,
    opacity = "1 0.8",
    size    = "426 240",
    move    = "825 150",
})

-- Unfocused opacity for Discord windows
hl.window_rule({
    name    = "windowrule-6",
    match   = { class = "^(discord)$" },
    opacity = "1 0.85",
})

-- Float Discord Popout overlay
hl.window_rule({
    name    = "windowrule-7",
    match   = { class = "^(discord)$", initial_title = "^(Discord Popout)$" },
    float   = true,
    pin     = true,
    no_blur = true,
    opacity = "1 0.8",
    move    = "925 50",
})

-- Bitwarden floating popup
hl.window_rule({
    name  = "windowrule-8",
    match = { class = "^(Bitwarden)$" },
    float = true,
    move  = "(monitor_w-window_w)/2 0",
    size  = "650 500",
})

-- Smart gaps: remove border/rounding when only tiled window
hl.window_rule({
    name        = "no-gaps-wtv1",
    match       = { float = false, workspace = "w[tv1]" },
    border_size = 0,
    rounding    = 0,
})

hl.window_rule({
    name        = "no-gaps-f1",
    match       = { float = false, workspace = "f[1]" },
    border_size = 0,
    rounding    = 0,
})
