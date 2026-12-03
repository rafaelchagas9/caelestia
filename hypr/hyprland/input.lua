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
