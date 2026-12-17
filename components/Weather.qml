pragma Singleton
import Quickshell
import Quickshell.Io

Singleton { id: root
// -- API --
    property string ico: w && w.icon ? w.icon : "󰼯"

    property var info: [
        { type: 'text', bold: true, centre: true,
            conts: ok
                ? w.desc + (w.city ? " · " + w.city : "")
                : (w ? "Weather error" : "No weather data"),
        },
        { type: 'sep' },
        ...(ok ? [
            { type: 'double', left: "Feels like", right: w.feels + w.tunit },
            { type: 'double', left: "Humidity",   right: w.humidity + "%" },
            { type: 'double', left: "High / Low", right: w.high + "° / " + w.low + "°" },
            { type: 'double', left: "Rain",       right: w.rain + "%" },
            { type: 'double', left: "Wind",       right: w.wind + " " + w.wunit },
            { type: 'hr' },
            { type: 'double', left: "Updated", right: String(w.updated) }
        ] : (w ? [{ type: 'text', conts: String(w.error) }] : [])),
        { type: 'sep' },
        { type: 'button',
            conts: refreshcmd.running ? "Refreshing..." : "Refresh",
            pressed: refresh, lit: !refreshcmd.running,
        },
    ]

    property string fullval: ok ? (w.temp + w.tunit) : "-"


// -- Public --
    readonly property string desc: ok? w.desc : (w ? "Weather error" : "No weather data")
    Process { id: refreshcmd; command: ["weather-daemon", "-once"] }
    function refresh() { refreshcmd.running = true }


// -- Internals --
    //! Raw weather data
    property var w: null
    readonly property bool ok: w !== null && !w.error

    FileView {
        path: Quickshell.env("HOME") + "/.cache/weather.json"
        watchChanges: true
        printErrors: false
        onFileChanged: reload()
        onLoadFailed: root.w = null
        onLoaded: {
            const raw = text().trim()
            if (!raw) return
            try {
                root.w = JSON.parse(raw)
            } catch (e) {
                console.warn("weather: bad JSON", e)
            }
        }
    }
}
