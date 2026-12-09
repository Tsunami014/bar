pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton { id: root
// -- API --
    property string ico: ""

    property var info: [
        ...(temp ? [{ type: 'double', left: "Temp", right: temp }] : []),
    ]

    property real value: 0
    property string fullval: (ready ? value : "-") + "%"
    property bool ready: false


// -- Public --
    property string temp: ""
    property var topProcs: []

// -- Internals --
    property real lastTotal: 0
    property real lastIdle: 0
    property string tempPath: ""

    // Totals: in-process read, no fork
    FileView {
        id: statFile
        path: "/proc/stat"
        onLoaded: {
            const p = text().split("\n", 1)[0].split(/\s+/)
            const idle = parseInt(p[4]) + parseInt(p[5])
            const total = p.slice(1, 8).reduce((a, b) => a + parseInt(b), 0)
            const dt = total - root.lastTotal
            if (root.lastTotal === 0) {
                // first sample
            } else if (dt >= 20) {  // ignore near-simultaneous reloads
                root.value = Math.round(100 * (1 - (idle - root.lastIdle) / dt))
                root.ready = true
            } else {
                return
            }
            root.lastTotal = total
            root.lastIdle = idle
        }
    }

    // Temperature: find the file once, then just read it
    Process {
        running: true
        command: ["sh", "-c", `
            for h in /sys/class/hwmon/hwmon*; do
                read n < "$h/name"
                case "$n" in coretemp|k10temp|zenpower|cpu_thermal) echo "$h/temp1_input"; break ;; esac
            done 2>/dev/null`]
        stdout: SplitParser { onRead: d => root.tempPath = d.trim() }
    }
    FileView {
        id: tempFile
        path: root.tempPath
        onLoaded: root.temp = Math.round(parseInt(text()) / 1000) + "°C"
    }

    Timer {
        interval: 300
        running: true; repeat: true; triggeredOnStart: true
        onTriggered: {
            statFile.reload()
            if (root.tempPath) tempFile.reload()
            interval = root.ready ? 2000 : 300
        }
    }
}
