pragma Singleton
import Quickshell
import Quickshell.Io

Singleton { id: root
    //! Raw weather data
    property var w: null
    readonly property bool ok: w !== null && !w.error

    property string ico: w && w.icon ? w.icon : "󰼯"

    readonly property string summary: ok ? (w.temp + w.tunit) : "-"
    readonly property string title: ok
        ? w.desc + (w.city ? " · " + w.city : "")
        : (w ? "Weather error" : "No weather data")
    readonly property var rows: ok ? [
        { label: "Feels like", value: w.feels + w.tunit },
        { label: "Humidity",   value: w.humidity + "%" },
        { label: "High / Low", value: w.high + "° / " + w.low + "°" },
        { label: "Rain",       value: w.rain + "%" },
        { label: "Wind",       value: w.wind + " " + w.wunit }
    ] : (w ? [{ label: "", value: String(w.error) }] : [])
    readonly property var footer: ok && w.updated !== undefined
        ? [{ label: "Updated", value: String(w.updated) }] : []

    FileView {
        path: Quickshell.env("HOME") + "/.cache/weather.json"
        watchChanges: true
        blockLoading: true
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
