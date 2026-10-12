local mainMod = "SUPER"
local terminal = "wezterm"

local function screenshot(target)
    return 'mkdir -p "$HOME/Pictures/Screenshots" && grimblast copysave ' .. target
        .. [[ "$HOME/Pictures/Screenshots/Screenshot from $(date '+%Y-%m-%d %H-%M-%S').png"]]
end

hl.monitor({
    output = "desc:Samsung Electric Company Odyssey G95SC H1AK500000",
    mode = "5120x1440@239.999",
    position = "auto",
    scale = "1.25",
    vrr = 2,
    bitdepth = 10,
    cm = "auto",
})
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

hl.env("XCURSOR_THEME", "XCursor-Pro-Red")
hl.env("XCURSOR_SIZE", "24")

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd DISPLAY HYPRLAND_INSTANCE_SIGNATURE WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE XCURSOR_THEME XCURSOR_SIZE && systemctl --user stop hyprland-session.target && systemctl --user start hyprland-session.target")
end)

hl.on("hyprland.shutdown", function()
    os.execute("systemctl --user stop hyprland-session.target && sleep 0.1")
end)

hl.config({
    general = {
        layout = "dwindle",
        gaps_in = 6,
        gaps_out = 12,
        border_size = 2,
        col = {
            active_border = { colors = { "rgba(7aa2f7ff)", "rgba(7dcfffff)" }, angle = 45 },
            inactive_border = "rgba(414868ff)",
        },
    },
    decoration = {
        rounding = 6,
        shadow = {
            enabled = true,
            range = 24,
            render_power = 3,
            offset = { 0, 4 },
            color = 0x801a1b26,
            color_inactive = 0x401a1b26,
        },
        blur = {
            enabled = true,
            size = 3,
            passes = 3,
            noise = 0.015,
        },
    },
    dwindle = {
        preserve_split = true,
    },
    input = {
        repeat_delay = 250,
        repeat_rate = 35,
        follow_mouse = 1,
        touchpad = {
            natural_scroll = true,
        },
    },
    cursor = {
        no_warps = false,
        warp_on_change_workspace = 1,
    },
    render = {
        cm_auto_hdr = 1,
    },
    misc = {
        background_color = 0xff1f2335,
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        force_default_wallpaper = 0,
    },
    ecosystem = {
        no_update_news = true,
        no_donation_nag = true,
    },
})

hl.layer_rule({
    name = "noctalia",
    match = { namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$" },
    no_anim = true,
    ignore_alpha = 0.5,
    blur = true,
    blur_popups = true,
})

hl.window_rule({
    name = "noctalia-settings",
    match = { class = "dev.noctalia.Noctalia" },
    float = true,
    size = { 1080, 920 },
})

hl.bind(mainMod .. " + space", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))

local directions = {
    h = "left", l = "right", k = "up", j = "down",
    left = "left", right = "right", up = "up", down = "down",
}
for key, dir in pairs(directions) do
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ direction = dir }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = dir }))
end

hl.bind(mainMod .. " + U", hl.dsp.window.resize({ x = -80, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + P", hl.dsp.window.resize({ x = 80, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + O", hl.dsp.window.resize({ x = 0, y = 25, relative = true }), { repeating = true })
hl.bind(mainMod .. " + I", hl.dsp.window.resize({ x = 0, y = -25, relative = true }), { repeating = true })

hl.bind(mainMod .. " + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function()
    for _, key in ipairs({ "h", "left" }) do
        hl.bind(key, hl.dsp.window.resize({ x = -80, y = 0, relative = true }), { repeating = true })
    end
    for _, key in ipairs({ "l", "right" }) do
        hl.bind(key, hl.dsp.window.resize({ x = 80, y = 0, relative = true }), { repeating = true })
    end
    for _, key in ipairs({ "k", "up" }) do
        hl.bind(key, hl.dsp.window.resize({ x = 0, y = 25, relative = true }), { repeating = true })
    end
    for _, key in ipairs({ "j", "down" }) do
        hl.bind(key, hl.dsp.window.resize({ x = 0, y = -25, relative = true }), { repeating = true })
    end
    for _, key in ipairs({ "escape", "Return", mainMod .. " + R" }) do
        hl.bind(key, hl.dsp.submap("reset"))
    end
end)

hl.bind(mainMod .. " + SHIFT + P", hl.dsp.submap("passthru"))
hl.define_submap("passthru", function()
    hl.bind(mainMod .. " + SHIFT + P", hl.dsp.submap("reset"))
end)

hl.bind(mainMod .. " + V", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + SHIFT + space", function()
    hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
    hl.dispatch(hl.dsp.window.center())
end)
hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "disable" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + M", hl.dsp.window.move({ workspace = "special:minimized", follow = false }))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exit())
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.force_renderer_reload())

hl.bind(mainMod .. " + S", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + A", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + D", hl.dsp.focus({ workspace = "previous" }))

for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + SHIFT + A", hl.dsp.workspace.move({ monitor = "l" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.workspace.move({ monitor = "r" }))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.workspace.move({ monitor = "u" }))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.workspace.move({ monitor = "d" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { repeating = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })

hl.bind("Print", hl.dsp.exec_cmd(screenshot("area")))
hl.bind("CTRL + Print", hl.dsp.exec_cmd(screenshot("output")))
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd(screenshot("active")))
