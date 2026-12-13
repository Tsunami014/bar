pragma Singleton
import Quickshell

Singleton { id: root
    readonly property var exe: ["sh", "-c", "$EXECUTE"]

    readonly property var killIdleStart: ["pkill", "-STOP", "-x", "swayidle"]
    readonly property var killIdleStop:  ["pkill", "-CONT", "-x", "swayidle"]
    readonly property var noAutoRot: ["sh", "-c",
        `f="/tmp/NOAUTOROTATE-$USER"; touch "$f"; sleep infinity & p=$!; trap 'rm -f "$f"; kill $p' EXIT; trap 'exit 0' TERM INT HUP; wait $p`]
    readonly property var popupKbd: ["sh", "-c", "pgrep wvkbd-mobintl >/dev/null || wvkbd-mobintl --bg 000000C0 -H 350 -L 200"]
    readonly property var touchDebug: ["sh", "-c", "qs -p ~/.config/quickshell/bar/touchdebug"]

    readonly property var left: ["niri", "msg", "action", "focus-column-or-monitor-left"]
    readonly property var right: ["niri", "msg", "action", "focus-column-or-monitor-right"]
}
