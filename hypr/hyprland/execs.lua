local vars = require("variables")
local fn   = require("utils.functions")

hl.on("hyprland.start", function()
    -- Keyring and auth
    hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
    hl.exec_cmd("systemctl --user start plasma-polkit-agent")

    -- Input method
    hl.exec_cmd("fcitx5 -d")

    -- Keep clipboard contents alive after the source program exits.
    -- Wayland ties the selection to the owning client, so closing the app you
    -- copied from empties the clipboard entirely; Remmina then advertises that
    -- emptiness over RDP and Windows pastes a blank string until rdpclip.exe is
    -- restarted. Must start before the cliphist watchers below.
    -- Locally patched build: pauses while Remmina is focused (see
    -- remmina-clip-guard), otherwise it overwrites text copied inside Windows.
    hl.exec_cmd("~/.local/bin/wl-clip-persist-pausable --clipboard regular --ignore-event-on-error")
    hl.exec_cmd("~/.local/bin/remmina-clip-guard")

    -- Clipboard history
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Auto delete trash 30 days old
    hl.exec_cmd("trash-empty 30")

    -- Cursors
    hl.exec_cmd("hyprctl setcursor " .. vars.cursorTheme .. " " .. vars.cursorSize)
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme " .. vars.cursorTheme)
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-size " .. vars.cursorSize)

    -- Forward bluetooth media commands to MPRIS
    hl.exec_cmd("mpris-proxy")

    -- Network tray indicator
    hl.exec_cmd("nm-applet --indicator")

    -- OpenRGB
    hl.exec_cmd("/usr/bin/openrgb --startminimized --profile dark --server --noautoconnect")


    -- Start shell
    hl.exec_cmd("caelestia shell -d")
end)

-- Resizer listeners
local function apply_resizer_rules(win)
    local float_center = {
        hl.dsp.window.float({ action = "on", window = win }),
        hl.dsp.window.center({ window = win }),
    }
    local pip_actions = fn.move_actions(win) or {}

    -- Bitwarden
    fn.resizer(win, "Bitwarden", 20, 54, float_center, true, "class")                                       -- Native app
    fn.resizer(win, "^Extension: %(Bitwarden Password Manager%) %- Bitwarden", 20, 54, float_center, false) -- Firefox
    fn.resizer(win, "nngceckbapebfimnlniiiahkandclblb", 20, 54, float_center, true, "class")                -- Chromium

    -- Picture in picture
    fn.resizer(win, "Picture[- ]in[- ][Pp]icture", 0, 0, pip_actions, false)
end

hl.on("window.title", apply_resizer_rules)
hl.on("window.open", apply_resizer_rules)
