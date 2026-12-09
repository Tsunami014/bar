pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton { id: root
// -- API --
    property string ico: ""

    property var info: [
        { type: 'text', conts: "Top processes", centre: true },
        { type: 'sep' },
        ...topProcs,
        { type: 'hr' },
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
    property real scanTotal: 0
    property real prevTotal: 0
    property bool hasPrev: false
    property var prevAgg: ({})
    property var curAgg: ({})
    property string tempPath: ""
    property int maxProcs: 5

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


    Process {
        id: scan
        command: ["nice", "-n", "19", "sh", "-c",
            `awk 'FILENAME == "/proc/stat" {
                    if (FNR == 1) { t = 0; for (i = 2; i <= 8; i++) t += $i; print "@T", t }
                    next
                }
                {
                    if (!match($0, /^[0-9]+ \\(.*\\) /)) next
                    s = index($0, "(") + 1
                    n = substr($0, s, RLENGTH - 1 - s)
                    split(substr($0, RLENGTH + 1), f, " ")
                    a[n] += f[12] + f[13]
                } END { for (k in a) print a[k], k; print "@END" }' /proc/stat /proc/[0-9]*/stat 2>/dev/null`]

        stdout: SplitParser {
            onRead: data => {
                if (data.startsWith("@T ")) {
                    root.scanTotal = parseInt(data.slice(3))
                } else if (data === "@END") {
                    const d = root.scanTotal - root.prevTotal
                    const c = root.curAgg, p = root.prevAgg
                    if (root.hasPrev && d > 0) {
                        root.topProcs = Object.keys(c)
                            .map(n => ({ label: n, pct: Math.round(100 * Math.max(0, c[n] - (p[n] ?? c[n])) / d) }))
                            .filter(x => x.pct > 0)
                            .sort((x, y) => y.pct - x.pct)
                            .slice(0, root.maxProcs)
                            .map(x => ({ type: 'double', left: x.label, right: x.pct + "%" }))
                    }
                    root.prevTotal = root.scanTotal
                    root.prevAgg = c
                    root.curAgg = {}
                    root.hasPrev = true
                } else {
                    const i = data.indexOf(" ")
                    root.curAgg[data.slice(i + 1)] = parseInt(data.slice(0, i))
                }
            }
        }
    }

    Timer {
        property int runs: 0
        interval: 1000
        running: true; repeat: true; triggeredOnStart: true
        onTriggered: {
            scan.running = true
            interval = ++runs < 2 ? 1000 : 10000
        }
    }
}
