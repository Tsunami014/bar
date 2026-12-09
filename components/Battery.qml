pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import ".."

Singleton { id: root
// -- API --
    property string ico: charging ? (
          value <= 10 ? "󰢟" :
          value <= 20 ? "󰢜" :
          value <= 30 ? "󰂆" :
          value <= 40 ? "󰂇" :
          value <= 50 ? "󰂈" :
          value <= 60 ? "󰢝" :
          value <= 70 ? "󰂉" :
          value <= 80 ? "󰢞" :
          value <= 90 ? "󰂊" :
          value < 100 ? "󰂋" :
          "󰂅") : (
          value <= 10 ? "󰂎" :
          value <= 20 ? "󰁺" :
          value <= 30 ? "󰁻" :
          value <= 40 ? "󰁼" :
          value <= 50 ? "󰁽" :
          value <= 60 ? "󰁾" :
          value <= 70 ? "󰁿" :
          value <= 80 ? "󰂀" :
          value <= 90 ? "󰂁" :
          value < 100 ? "󰂂" :
          "󰁹")

    property color col: charging ? (
        value <= 10 ? Theme.colRed :
        value <= 20 ? Theme.colOrange :
        value <= 35 ? Theme.colYellow :
        value <= 50 ? Theme.colIndigo :
        value <= 60 ? Theme.colPurple :
        Theme.colGreen
    ) : (
        value <= 15 ? Theme.colRed :
        value <= 40 ? Theme.colOrange :
        value <= 60 ? Theme.colYellow :
        Theme.colGreen
    )

    property var info: [
        { type: 'text', bold: true, conts: fullval },
        { type: 'text', conts: chargeStatus + (extraInfo? "\n"+extraInfo : "") },
    ]

    property int value: 0
    property string fullval: (ready ? value : "-") + "%"
    property bool ready: false


// -- Public --
    //! Charge status, e.g. "Full"
    property string chargeStatus: "?"
    //! Extra text, e.g. how long until charged
    property string extraInfo: ""
    property bool charging: false


// -- Internals --
    // Battery level
    Process {
        id: batteryProc
        running: true
        command: ["sh", "-c", "cat /sys/class/power_supply/BAT*/capacity | awk '{sum+=$1; count++} END {print sum/count}'"]
        stdout: SplitParser {
            onRead: data => {
                if (!data) return
                root.value = parseInt(data.trim()) || 0
                root.ready = true
            }
        }
    }
    // Battery charging status
    Process {
        id: batteryStatusProc
        running: true
        command: ["sh", "-c", "cat /sys/class/power_supply/BAT*/status | awk '{s[$1]++} END {if (s[\"Charging\"]) print \"Charging\"; else if (s[\"Discharging\"]) print \"Discharging\"; else print \"Full\"}'"]
        stdout: SplitParser {
            onRead: data => {
                if (!data) return
                root.chargeStatus = data.trim()
                root.charging = (root.chargeStatus === "Charging" || root.chargeStatus === "Full")
            }
        }
    }
    // Time left
    Process {
        id: batteryTLProc
        running: true
        command: ["sh", "-c", "acpi -b | grep 'charg' -m 1 | grep -P -o '(?<=%, ).+'"]
        stdout: SplitParser {
            onRead: data => {
                if (!data) return
                root.extraInfo = data.trim()
            }
        }
    }
    // Refresh
    Timer {
        interval: 5000
        running: true
        repeat: true
        onTriggered: {
            batteryProc.running = true
            batteryStatusProc.running = true
            batteryTLProc.running = true
        }
    }
}
