pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Io

Singleton { id: root
// -- API --
    property string ico: (
        value <= 5 ? "" :
        value <= 10 ? "" :
        value <= 20 ? "" :
        value <= 30 ? "" :
        value <= 40 ? "" :
        value <= 48 ? "" :
        value <= 52 ? "" :
        value <= 60 ? "" :
        value <= 70 ? "" :
        value <= 80 ? "" :
        value <= 90 ? "" :
        value <= 95 ? "" :
        "")

    property var info: [
        { type: "double", left: "Brightness", right: root.fullval },
    ]

    property int value: 100
    property string fullval: (ready ? value : "-") + "%"
    property bool ready: false

    function set(pct) {
        root.value = Math.round(pct)
        root.pending = root.value
        if (!writer.running) flush()
    }


// -- Public --
    function refresh() { if (dir) curFile.reload() }


// -- Internals --
    property string dir: ""  // /sys/class/backlight/<device>, found once
    property int cur: -1
    property int max: 0

    function update() {
        if (max <= 0 || cur < 0) return
        if (writer.running || pending >= 0) return  // don't fight a write in flight
        value = Math.round(100 * cur / max)
        ready = true
    }

    // Find the device once
    Process {
        running: true
        command: ["sh", "-c", `
            for d in /sys/class/backlight/*; do
                [ -r "$d/brightness" ] && { echo "$d"; break; }
            done 2>/dev/null`]
        stdout: SplitParser { onRead: d => root.dir = d.trim() }
    }
    // Read in-process, no fork. max_brightness never changes, so it is read once
    FileView {
        id: maxFile
        path: root.dir ? root.dir + "/max_brightness" : ""
        onLoaded: { root.max = parseInt(text()); root.update() }
    }
    FileView {
        id: curFile
        path: root.dir ? root.dir + "/brightness" : ""
        onLoaded: { root.cur = parseInt(text()); root.update() }
    }

    property int pending: -1
    Process { id: writer
        onRunningChanged: {
            if (running) return
            if (root.pending >= 0) root.flush()
            else root.refresh()
        }
    }
    function flush() {
        writer.command = ["brightnessctl", "set", root.pending + "%"]
        root.pending = -1
        writer.running = true
    }
}
