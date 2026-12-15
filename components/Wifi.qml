pragma Singleton
import Quickshell
import Quickshell.Io
import Quickshell.Networking
import QtQuick

Singleton { id: root
// -- API --
    property string ico: linked ? (
        value <= 20 ? "󰤯" :
        value <= 40 ? "󰤟" :
        value <= 60 ? "󰤢" :
        value <= 80 ? "󰤥" :
        "󰤨"
    ) : "󰤮"

    Process { id: opencmd; command: ["sh", "-c", "$TermSpawn nmtui"] }
    function open() { opencmd.running = true }

    property var info: [
        { type: 'swtch',
            conts: enabled ? (
                linked ? name + "\n" + value + "% value" : "No wifi connected"
            ): "Wifi disabled",
            checked: enabled, pressed: toggle,
        },
        ...extraInfo,
        { type: 'sep' },
        { type: 'button',
            conts: scanning ? "Scanning..." : "Rescan Wifi",
            pressed: rescan, lit: scanning,
        },
        { type: 'button', conts: "Settings", pressed: open },
    ]

    readonly property int value: linked ? Math.round(active.signalStrength * 100) : 0
    property string fullval: (ready ? value : "-") + "%"
    property bool ready: linked && active !== null


// -- Public --
    readonly property bool enabled: Networking.wifiEnabled
    function toggle() {
        Networking.wifiEnabled = !Networking.wifiEnabled
    }

    readonly property bool linked: Networking.wifiEnabled && active !== null
    readonly property string name: linked ? active.name : ""

    property var extraInfo: []
    readonly property bool scanning: wifiRescan.running

    function refresh() {
        if (!wifiScan.running && !wifiRescan.running) wifiScan.running = true
    }

    function rescan() {
        if (!wifiRescan.running && Networking.wifiEnabled) wifiRescan.running = true
    }


// -- Internals
    readonly property var device:
        Networking.devices.values.find(d => d.type === DeviceType.Wifi) ?? null
    readonly property var active:
        device ? (device.networks.values.find(n => n.connected) ?? null) : null

    function applyScan(text) {
        let info = []
        for (let line of text.trim().split("\n")) {
            // nmcli escapes literal colons as \:
            line = line.replace(/\\:/g, "§COLON§")
            const fields = line.split(":").map(f =>
                f.replace(/§COLON§/g, ":")
            )
            if (fields[0] == "*") {
                info = [
                    { type: 'double',
                        left: fields[1], right: "Ch " + fields[4],
                        rightbold: false,
                    }, { type: 'hr',
                    }, { type: 'double',
                        left: "Max rate", right: fields[5],
                    }, { type: 'double',
                        left: "Security", right: fields[8],
                    }
                ]
                break
            }
        }
        extraInfo = info
    }

    // Connection status changed
    onActiveChanged: {
        extraInfo = []
        if (active) refresh()
    }

    readonly property var listcmd:
        ["nmcli", "-t", "-f", "IN-USE,BSSID,SSID,MODE,CHAN,RATE,SIGNAL,BARS,SECURITY", "dev", "wifi", "list"]
    // Cached list
    Process {
        id: wifiScan
        command: [...listcmd, "--rescan", "no"]
        stdout: StdioCollector {
            onStreamFinished: root.applyScan(text)
        }
    }
    // Forced rescan
    Process {
        id: wifiRescan
        command: [...listcmd, "--rescan", "yes"]
        stdout: StdioCollector {
            onStreamFinished: root.applyScan(text)
        }
    }

    // Wifi toggled
    Connections {
        target: Networking
        function onWifiEnabledChanged() {
            root.extraInfo = []
            if (Networking.wifiEnabled) root.refresh()
        }
    }
}
