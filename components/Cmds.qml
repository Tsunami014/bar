pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import ".."

Singleton { id: root
    // Commands
    readonly property var exe: ["sh", "-c", "$EXECUTE"]

    readonly property var left: ["niri", "msg", "action", "focus-column-or-monitor-left"]
    readonly property var right: ["niri", "msg", "action", "focus-column-or-monitor-right"]

    // processes
    readonly property bool idle: persist.idle
    readonly property bool rot: rotProc.running
    readonly property bool kbd: kbdProc.running
    readonly property bool dbg: dbgProc.running
    readonly property bool anyOn: idle || rot || kbd || dbg || Theme.expandLock

    function applyIdle() { Quickshell.execDetached(persist.idle ?
        ["pkill", "-STOP", "-x", "swayidle"] : ["pkill", "-CONT", "-x", "swayidle"]
    ) }
    function toggleIdle() { persist.idle = !persist.idle; applyIdle() }
    function toggleRot() { rotProc.running = !rotProc.running }
    function toggleKbd() { kbdProc.running = !kbdProc.running }
    function toggleDbg() { dbgProc.running = !dbgProc.running }

    PersistentProperties { id: persist
        reloadableId: "actions"
        property bool idle: false
        onLoaded: root.applyIdle()
    }
    Process { id: rotProc
        command: ["sh", "-c", `f="/tmp/NOAUTOROTATE-$USER"; touch "$f"; sleep infinity & p=$!; trap 'rm -f "$f"; kill $p' EXIT; trap 'exit 0' TERM INT HUP; wait $p`]
        Component.onDestruction: running = false }
    Process { id: kbdProc
        command: ["sh", "-c", "pgrep wvkbd-mobintl >/dev/null || wvkbd-mobintl --bg 000000C0 -H 350 -L 200"]
        Component.onDestruction: running = false }
    Process { id: dbgProc
        command: ["sh", "-c", "qs -p ~/.config/quickshell/bar/touchdebug"]
        Component.onDestruction: running = false }

    // clears a leftover file if the script was killed before cleaning up
    Component.onCompleted: Quickshell.execDetached(["sh", "-c", 'rm -f "/tmp/NOAUTOROTATE-$USER"'])
}
