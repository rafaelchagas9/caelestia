local vars = require("variables")

hl.config({
    input = {
        kb_layout          = "br",
        kb_variant         = "abnt2",
        numlock_by_default = true,
        repeat_delay       = 250,
        repeat_rate        = 35,
        accel_profile      = "flat",
        focus_on_close     = 1,

        touchpad           = {
            natural_scroll       = true,
            disable_while_typing = vars.touchpadDisableTyping,
            scroll_factor        = vars.touchpadScrollFactor,
        },
    },

    binds = {
        scroll_event_delay = 0,
    },

    cursor = {
        hotspot_padding = 1,
    },
})

-- Wacom One via OpenTabletDriver (Artist Mode): pin the pen to the 4K TV
-- instead of stretching across the whole 5760x2160 layout.
hl.device({
    name   = "opentabletdriver-virtual-artist-tablet",
    output = "HDMI-A-1",
})

-- SONiX keyboard's second USB interface (input1) reports KEY_UNKNOWN (240) as
-- permanently held. Hyprland 0.57's keybind engine counts it as a held key, so
-- modifier-only binds (tap Super -> launcher) never match. Real typing comes
-- from input0 ("sonix-usb-device"), so binds from this interface aren't needed.
hl.device({
    name     = "sonix-usb-device-keyboard",
    keybinds = false,
})
