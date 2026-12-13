pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton { id: root
// -- API --
    property string ico: ""

    property var info: [
        { type: 'double', left: "", right: "Used / Total" },
        { type: 'sep' },
        ...mounts,
        { type: 'hr' },
        { type: 'double', left: "Free (/)", right: free },
    ]

    property int value: 0
    property string fullval: `${free} (${ready ? value : "-"}%)`
    property bool ready: false


// -- Internals --
    //! Amount free on /
    property string free: "-"

    property var mounts: []
    Process { id: diskProc
        running: true
        command: ["df","-h","--output=source,target,size,used,avail,pcent",
                  "-x","tmpfs","-x","devtmpfs","-x","efivarfs","-x","squashfs","-x","overlay"]
        environment: ({ LC_ALL: "C" })
        stdout: StdioCollector { onStreamFinished: root.apply(text) }
    }
    function apply(text) {
        const seen = new Set(), out = []
        for (const line of text.trim().split("\n").slice(1)) {
            const [src, target, size, used, avail, pct] = line.trim().split(/\s+/)
            if (!pct) continue
            if (target === "/") { free = avail; value = parseInt(pct) || 0; ready = true }
            if (seen.has(src) || out.length >= 4) continue
            seen.add(src)
            out.push({ type: "double", left: target, right: `${used} / ${size}` })
        }
        mounts = out
    }

    Timer {
        interval: 30000
        running: true
        repeat: true
        onTriggered: diskProc.running = true
    }
}
