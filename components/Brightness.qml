pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Io
import "../.."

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
    function refresh() { reader.running = true }


// -- Internals --
    Process {
        id: reader
        command: ["brightnessctl", "-m"]            // name,class,cur,pct%,max
        stdout: SplitParser { onRead: data => {
            const v = parseInt((data.split(",")[3] ?? "").replace("%", ""))
            root.value = isNaN(v) ? 100 : v
            root.ready = true
        }}
    }
    Component.onCompleted: refresh()

    property int pending: -1
    Process { id: writer
        onRunningChanged: if (!running && root.pending >= 0) root.flush()
    }
    function flush() {
        writer.command = ["brightnessctl", "set", root.pending + "%"]
        root.pending = -1
        writer.running = true
    }
}
