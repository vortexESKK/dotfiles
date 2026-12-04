-- Naoeoxyz + LeyzS | Hyprland 0.57.2
-- Configuração nativa Lua

local terminal = "kitty"
local browser = "firefox"
local menu = "rofi -show drun"

-- Monitor interno e monitores conectados: detecção automática.
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Aparência
hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 20,
        border_size = 2,
        col = {
            active_border = "rgba(A3C9FEFF)",
            inactive_border = "rgba(8D9199AA)",
        },
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 10,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = "rgba(1a1a1aee)",
        },
        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.1696,
        },
    },

    input = {
        kb_layout = "br",
        kb_variant = "",
        kb_model = "pc105",
        follow_mouse = 1,
        sensitivity = 0,
        accel_profile = "flat",
        touchpad = {
            natural_scroll = false,
        },
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo = false,
    },
})

-- Animações Naoeoxyz
hl.curve("md3_decel", {
    type = "bezier",
    points = { { 0.2, 0 }, { 0, 1 } },
})

hl.curve("md3_accel", {
    type = "bezier",
    points = { { 0.3, 0 }, { 0.8, 0.15 } },
})

hl.curve("menu_decel", {
    type = "bezier",
    points = { { 0.1, 1 }, { 0, 1 } },
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 3,
    bezier = "md3_decel",
    style = "popin 60%",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 3,
    bezier = "md3_decel",
    style = "popin 60%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 3,
    bezier = "md3_accel",
    style = "popin 60%",
})

hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 3, bezier = "md3_decel" })
hl.animation({ leaf = "layers", enabled = true, speed = 3, bezier = "menu_decel", style = "slide" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 7, bezier = "menu_decel", style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3, bezier = "md3_decel", style = "slidevert" })

-- Inicialização
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("dunst")
    hl.exec_cmd("bash /home/vortex/.cache/matugen/hyprland-colors.sh")
    hl.exec_cmd("bash /home/vortex/.local/bin/start-infinite-desktop.sh")
end)

-- Atalhos solicitados
hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind("SUPER + ALT + B", hl.dsp.exec_cmd(browser))
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd(terminal))
hl.bind("ALT + SPACE", hl.dsp.exec_cmd(menu))
hl.bind("SUPER + ALT + O", hl.dsp.exec_cmd("$HOME/.local/bin/toggle-waybar"))

-- Atalhos básicos
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + E", hl.dsp.exec_cmd("thunar"))
hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + S", hl.dsp.window.float({ action = "toggle" }))

-- Super+F: maximizar na área útil, respeitando barras e gaps
hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = "maximized" }))

-- Mover e redimensionar janelas floating
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Super+F: maximizar na área útil, respeitando barras e gaps

-- Mover e redimensionar janelas floating
hl.bind("SUPER + J", hl.dsp.layout("togglesplit"))
hl.bind("SUPER + M", hl.dsp.exit())
hl.bind("Print", hl.dsp.exec_cmd(
    "~/.local/bin/screenshot-area.sh"
))

-- Workspaces 1 a 10
for i = 1, 10 do
    local key = tostring(i % 10)
    hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Navegação
hl.bind("SUPER + LEFT", hl.dsp.exec_cmd("python3 /home/vortex/scripts/navigate_windows.py left"))
hl.bind("SUPER + RIGHT", hl.dsp.exec_cmd("python3 /home/vortex/scripts/navigate_windows.py right"))
hl.bind("SUPER + UP", hl.dsp.exec_cmd("python3 /home/vortex/scripts/navigate_windows.py up"))
hl.bind("SUPER + DOWN", hl.dsp.exec_cmd("python3 /home/vortex/scripts/navigate_windows.py down"))

hl.bind("SUPER + D", hl.dsp.exec_cmd("python3 /home/vortex/scripts/floating_tile_toggle.py"))

hl.bind("SUPER + Z", hl.dsp.focus({ workspace = "-1" }))
hl.bind("SUPER + X", hl.dsp.focus({ workspace = "+1" }))
hl.bind("SUPER + SHIFT + Z", hl.dsp.window.move({ workspace = "-1" }))
hl.bind("SUPER + SHIFT + X", hl.dsp.window.move({ workspace = "+1" }))

hl.bind("SUPER + ALT + LEFT", hl.dsp.exec_cmd("python3 /home/vortex/scripts/move_window_tiled.py left"))
hl.bind("SUPER + ALT + RIGHT", hl.dsp.exec_cmd("python3 /home/vortex/scripts/move_window_tiled.py right"))
hl.bind("SUPER + ALT + UP", hl.dsp.exec_cmd("python3 /home/vortex/scripts/move_window_tiled.py up"))
hl.bind("SUPER + ALT + DOWN", hl.dsp.exec_cmd("python3 /home/vortex/scripts/move_window_tiled.py down"))

hl.bind("SUPER + SHIFT + LEFT", hl.dsp.exec_cmd("python3 /home/vortex/scripts/move_window.py left"), { repeating = true })
hl.bind("SUPER + SHIFT + RIGHT", hl.dsp.exec_cmd("python3 /home/vortex/scripts/move_window.py right"), { repeating = true })
hl.bind("SUPER + SHIFT + UP", hl.dsp.exec_cmd("python3 /home/vortex/scripts/move_window.py up"), { repeating = true })
hl.bind("SUPER + SHIFT + DOWN", hl.dsp.exec_cmd("python3 /home/vortex/scripts/move_window.py down"), { repeating = true })

hl.bind("SUPER + CTRL + LEFT", hl.dsp.exec_cmd("python3 /home/vortex/scripts/resize_window.py left"), { repeating = true })
hl.bind("SUPER + CTRL + RIGHT", hl.dsp.exec_cmd("python3 /home/vortex/scripts/resize_window.py right"), { repeating = true })
hl.bind("SUPER + CTRL + UP", hl.dsp.exec_cmd("python3 /home/vortex/scripts/resize_window.py up"), { repeating = true })
hl.bind("SUPER + CTRL + DOWN", hl.dsp.exec_cmd("python3 /home/vortex/scripts/resize_window.py down"), { repeating = true })

-- Áudio e brilho
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"))
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))

-- Regras de janelas
hl.window_rule({
    name = "suppress-maximize",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name = "float-steam",
    match = { class = "^steam$" },
    float = true,
})

hl.window_rule({
    name = "float-pavucontrol",
    match = { class = "^(pavucontrol|org.pulseaudio.pavucontrol)$" },
    float = true,
    center = true,
    size = "45% 60%",
})

hl.window_rule({
    name = "float-network-editor",
    match = { class = "^nm-connection-editor$" },
    float = true,
    center = true,
})

hl.window_rule({
    name = "picture-in-picture",
    match = { title = "^[Pp]icture[- ]?[Ii]n[- ]?[Pp]icture.*$" },
    float = true,
    pin = true,
    keep_aspect_ratio = true,
    size = "25% 25%",
})


-- Mover e redimensionar janelas floating

hl.bind("SUPER + W", hl.dsp.exec_cmd("quickshell -c hyprquickpaper"))






-- BEGIN NATIVE WALLPAPER FOCUS
_G.wallpaper_focus_last_state = nil
_G.wallpaper_focus_timer = nil

_G.wallpaper_focus_update = function()
    local ws = hl.get_active_workspace()
    if not ws then return end

    local paused = ws.has_fullscreen == true

    for _, win in ipairs(hl.get_workspace_windows(ws)) do
        if win.fullscreen and win.fullscreen > 0 then
            paused = true
            break
        end

        if win.floating ~= true then
            paused = true
            break
        end
    end

    local runtime = os.getenv("XDG_RUNTIME_DIR")
    if not runtime then return end

    local socket = runtime .. "/mpvpaper-ipc.sock"
    local payload = paused
        and '{"command":["set_property","pause",true]}'
        or  '{"command":["set_property","pause",false]}'

    local command = "printf '%s\\n' '" .. payload ..
        "' | socat -T 1 - UNIX-CONNECT:'" .. socket ..
        "' >/dev/null 2>&1"

    -- Reaplica o estado continuamente para acompanhar novos mpvpaper.
    hl.exec_cmd(command)
    _G.wallpaper_focus_last_state = paused
end

_G.wallpaper_focus_timer = hl.timer(
    function()
        _G.wallpaper_focus_update()
    end,
    { timeout = 400, type = "repeat" }
)

_G.wallpaper_focus_update()
-- END NATIVE WALLPAPER FOCUS
