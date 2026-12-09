pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton { id: root
// -- API --
    property string ico: ""

    property var info: [
        { type: 'double', left: "Used",  right: usedGb.toFixed(1) + " GiB" },
        { type: 'double', left: "Total", right: totalGb.toFixed(1) + " GiB" },
    ]

    property int value: 0
    property string fullval: (ready ? value : "-") + "%"
    property bool ready: false

// -- Internals --
    property real usedGb: 0
    property real totalGb: 0

    FileView {
        id: meminfo
        path: "/proc/meminfo"
        onLoaded: {
            const t = text()
            const total = parseInt(t.match(/MemTotal:\s+(\d+)/)[1])
            const avail = parseInt(t.match(/MemAvailable:\s+(\d+)/)[1])
            const used = total - avail
            root.value = Math.round(100 * used / total)
            root.totalGb = total / 1048576
            root.usedGb = used / 1048576
            root.ready = true
        }
    }
    Timer {
        interval: 2000
        running: true; repeat: true; triggeredOnStart: true
        onTriggered: meminfo.reload()
    }
}
