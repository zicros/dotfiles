local M = {}

M.apps = {
    terminal = "alacritty",
    file_explorer = "nautilus",
    run = "wmenu-run",
    --run = "hyprland-run",
    volume_manager = "pulsemixer",
    screenshot = "grim -g \"$(slurp)\" -t png - | swappy -f -",
    media = {
        play_pause = "playerctl play-pause",
        next = "playerctl next",
        previous = "playerctl previous",
        mute_toggle = "pactl set-sink-mute @DEFAULT_SINK@ toggle",
        fast_forward = "playerctl position 10+",
        rewind = "playerctl position 10-",
    }
}

M.monitors = {
    primary_monitor = "DP-1",
    secondary_monitor = "HDMI-A-1"
}

M.key_mod = "SUPER" -- Windows key

-- hyprland-run
-- exit

return M
