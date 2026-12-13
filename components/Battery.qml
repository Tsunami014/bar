pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.UPower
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
        { type: 'text', conts: chargeStatus + (timeTxt? "\n"+timeTxt : "") },
    ]

    property string fullval: (ready ? value : "-") + "%"
    property bool ready: dev?.ready ?? false
    property int value: Math.round((dev?.percentage ?? 0) * 100)


// -- Public --
    property bool charging: st === UPowerDeviceState.Charging || st === UPowerDeviceState.FullyCharged
    //! Charge status, e.g. "Full"
    property string chargeStatus: st === UPowerDeviceState.Charging ? "Charging"
        : st === UPowerDeviceState.Discharging ? "Discharging" : "Full"
    //! Extra text, e.g. how long until charged
    property string timeTxt: {
        const s = charging ? dev?.timeToFull : dev?.timeToEmpty   // seconds
        if (!s || s <= 0) return ""
        return Math.floor(s/3600) + ":" + String(Math.floor(s/60) % 60).padStart(2, "0")
            + (charging ? " until charged" : " remaining")
    }


// -- Internals --
    readonly property var dev: UPower.displayDevice
    readonly property int st: dev?.state ?? 0
}
