
hl.on("hyprland.shutdown", function()
    hl.exec_cmd("systemctl --user stop hyprland-session.target")
end)

-- variables
hl.env("NIXOS_OZONE_WL", "1");
hl.env("DISABLE_QT5_COMPAT", "0");
hl.env("GDK_BACKEND", "wayland");
hl.env("ANKI_WAYLAND", "1");
hl.env("DIRENV_LOG_FORMAT", "");
hl.env("WLR_DRM_NO_ATOMIC", "1");
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1");
hl.env("QT_QPA_PLATFORM", "wayland");
hl.env("QT_QPA_PLATFORMTHEME", "gtk3");
hl.env("QT_STYLE_OVERRIDE", "Fusion");
hl.env("MOZ_ENABLE_WAYLAND", "1");
hl.env("WLR_NO_HARDWARE_CURSORS", "1");
hl.env("XDG_SESSION_TYPE", "wayland");
hl.env("SDL_VIDEODRIVER", "wayland");
hl.env("CLUTTER_BACKEND", "wayland");
hl.env("GTK_THEME", "Gruvbox-Dark");
hl.env("DOTNET_CLI_TELEMETRY_OPTOUT", "1");
hl.env("DEFAULT_BROWSER", "${pkgs.firefox}/bin/firefox");
hl.env("UV_PYTHON_DOWNLOAD", "never");

local mainMod = "SUPER"

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("Telegram"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("vesktop"))
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("thunar"))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pin())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "d" }))
hl.bind(mainMod .. " + 1", hl.dsp.focus({ workspace = 1 }))
hl.bind(mainMod .. " + 2", hl.dsp.focus({ workspace = 2 }))
hl.bind(mainMod .. " + 3", hl.dsp.focus({ workspace = 3 }))
hl.bind(mainMod .. " + 4", hl.dsp.focus({ workspace = 4 }))
hl.bind(mainMod .. " + 5", hl.dsp.focus({ workspace = 5 }))
hl.bind(mainMod .. " + 6", hl.dsp.focus({ workspace = 6 }))
hl.bind(mainMod .. " + 7", hl.dsp.focus({ workspace = 7 }))
hl.bind(mainMod .. " + 8", hl.dsp.focus({ workspace = 8 }))
hl.bind(mainMod .. " + 9", hl.dsp.focus({ workspace = 9 }))
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))
hl.bind(mainMod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = 1 }))
hl.bind(mainMod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = 2 }))
hl.bind(mainMod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = 3 }))
hl.bind(mainMod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = 4 }))
hl.bind(mainMod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = 5 }))
hl.bind(mainMod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = 6 }))
hl.bind(mainMod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = 7 }))
hl.bind(mainMod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = 8 }))
hl.bind(mainMod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = 9 }))
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))
hl.bind(mainMod .. " + CTRL + H", hl.dsp.window.resize({ x = -60, y = 0, relative = true }))
hl.bind(mainMod .. " + CTRL + J", hl.dsp.window.resize({ x = 0, y = 60, relative = true }))
hl.bind(mainMod .. " + CTRL + K", hl.dsp.window.resize({ x = 0, y = -60, relative = true }))
hl.bind(mainMod .. " + CTRL + L", hl.dsp.window.resize({ x = 60, y = 0, relative = true }))
hl.bind(mainMod .. " + O", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + O", hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind(mainMod .. " + Tab", hl.dsp.window.cycle_next({ next = true }))
hl.bind(mainMod .. " + Tab", hl.dsp.window.bring_to_top())
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m region -z  --clipboard-only"))
hl.bind(mainMod .. " + CTRL + W", hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("pkill -SIGUSR2 waybar"))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("rofi -show drun -show-icons"))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.exec_cmd("rofi -show window -show-icons"))
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("rofi -show power-menu -modi power-menu:rofi-power-menu"))
hl.bind("CTRL + SHIFT + M", hl.dsp.pass({ window = "class:^(discord)$" }))

hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s 10%+"), { repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"), { repeating = true })

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag())
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize())

hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.500000,
})

-- hl.window_rule({
--     match = { class = ".*" },
--     float = true,
--     size = "1280 720",
-- }) 

hl.window_rule({
    match = {
        title = "^(Open File)(.*)$",
    },
    float = true,
    size = "800 600",
})

hl.window_rule({
    match = {
        title = "^(Select a File)(.*)$",
    },
    float = true,
    size = "800 600",
})

hl.window_rule({
    match = {
        title = "^(Choose wallpaper)(.*)$",
    },
    float = true,
    size = "800 600",
})

hl.window_rule({
    match = {
        title = "^(Open Folder)(.*)$",
    },
    float = true,
    size = "800 600",
})

hl.window_rule({
    match = {
        title = "^(Save As)(.*)$",
    },
    float = true,
    size = "800 600",
})

hl.window_rule({
    match = {
        title = "^(Library)(.*)$",
    },
    float = true,
    size = "800 600",
})

hl.window_rule({
    match = {
        title = "^(File Upload)(.*)$",
    },
    float = true,
    size = "800 600",
})

hl.window_rule({
    match = {
        class = "thunar",
    },
    float = true,
    size = "1280 720",
})

hl.window_rule({
    match = {
        class = "org.gnome.Loupe",
    },
    float = true,
    size = "1280 720",
})

hl.window_rule({
    match = {
        title = "VLC media player"
    },
    float = true,
    center = true,
})

hl.window_rule({
    match = {
        title = "kitty",
    },
    float = true,
    size = "1280 720",
})

hl.window_rule({
    match = {
        title = "^(Picture-in-Picture)$",
    },
    pin = true,
    float = true,
    size = "640 360",
})

hl.window_rule({
    match = {
        title = "^(Discord Popout)$",
    },
    pin = true,
    float = true,
    size = "640 360",
})

hl.window_rule({
    match = {
        class = ".*",
    },
    suppress_event = "maximize",
})

hl.monitor({
    output = "HDMI-A-1",
    mode = "1920x1080@75",
    position = "0x0",
    scale = 1
})

hl.monitor({
    output = "HDMI-A-2",
    mode = "1280x1024@60",
    position = "-1280x0",
    scale = 1
})

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1
})

hl.config({
    animations = {
        enabled = false,
    },
    cursor = {
        enable_hyprcursor = true,
        no_hardware_cursors = true,
        no_warps = true,
        warp_on_change_workspace = true,
    },
    decoration = {
        blur = {
            enabled = false,
        },
        shadow = {
            enabled = true,
        },
        rounding = 0,
    },
    dwindle = {
        preserve_split = true,
    },
    general = {
        allow_tearing = false,
        border_size = 2,
        col = {
            active_border = "rgb(808080)",
            inactive_border = "rgba(595959aa)",
        },
        gaps_in = 4,
        gaps_out = 2,
        layout = "dwindle",
        resize_on_border = true,
    },
    input = {
        touchpad = {
            natural_scroll = true,
        },
        follow_mouse = 0,
        kb_layout = "us, ru",
        kb_options = "grp:alt_shift_toggle",
        sensitivity = 0,
    },
    master = {
        mfact = 0.500000,
        new_status = "master",
    },
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        focus_on_activate = true,
        force_default_wallpaper = 0,
    },
})

hl.on("hyprland.start", function()
    hl.exec_cmd("/nix/store/673jpmxvly15pxm0wnp6iwx5lny9lvrr-dbus-1.16.4/bin/dbus-update-activation-environment --systemd --all && systemctl --user stop hyprland-session.target && systemctl --user start hyprland-session.target")
    hl.exec_cmd("awww-daemon &")
    hl.exec_cmd("nm-applet --indicator &")
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24 &")
    hl.exec_cmd("waybar &")
    hl.exec_cmd("fcitx5 -d &")
    hl.exec_cmd("hyprlock")
end)

