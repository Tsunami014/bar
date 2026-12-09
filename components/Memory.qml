pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton { id: root
// -- API --
    property string ico: ""

    property var info: [
        { type: 'text', conts: "Top processes", centre: true },
        { type: 'sep' },
        ...topProcs,
        { type: 'hr' },
        { type: 'double', left: "Used",  right: usedGb.toFixed(1) + " GiB" },
        { type: 'double', left: "Total", right: totalGb.toFixed(1) + " GiB" },
    ]

    property int value: 0
    property string fullval: (ready ? value : "-") + "%"
    property bool ready: false

// -- Internals --
    property real usedGb: 0
    property real totalGb: 0
    property var topProcs: []
    property var tmp: []
    property int maxProcs: 5

    function fmtKib(k) {
        return k >= 1048576 ? (k / 1048576).toFixed(1) + " GiB"
                            : Math.round(k / 1024) + " MiB"
    }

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

    Process {
        id: scan
        command: ["nice", "-n", "19", "sh", "-c",
            `awk '/^Name:/ { n = substr($0, 7) }
                  /^VmRSS:/ { a[n] += $2 }
                  END { for (k in a) print a[k], k; print "@END" }' /proc/[0-9]*/status 2>/dev/null`]
        stdout: SplitParser {
            onRead: data => {
                if (data === "@END") {
                    if (root.tmp.length > 0) {
                        root.topProcs = root.tmp
                            .sort((a, b) => b.kib - a.kib)
                            .slice(0, root.maxProcs)
                            .map(x => ({ type: 'double', left: x.label, right: root.fmtKib(x.kib) }))
                    }
                    root.tmp = []
                    return
                }
                const i = data.indexOf(" ")
                root.tmp.push({ kib: parseInt(data.slice(0, i)), label: data.slice(i + 1) })
            }
        }
    }

    Timer {
        interval: 2000
        running: true; repeat: true; triggeredOnStart: true
        onTriggered: meminfo.reload()
    }
    Timer {
        interval: 10000
        running: true; repeat: true; triggeredOnStart: true
        onTriggered: scan.running = true
    }
}
