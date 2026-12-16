pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Bluetooth
import Quickshell.Io

Singleton { id: root
// -- API --
    property string ico: (
        !enabled? "󰂲" :
        connCount == 0? "" :
        "󰂱")

    Process { id: opencmd; command: ["blueman-manager"] }
    function open() { opencmd.running = true }

    property var info: [
        { type: 'swtch',
            conts: "Bluetooth", centre: false, checked: enabled, pressed: toggle,
        }, { type: 'swtch',
            conts: "Scan", centre: false, checked: scanning, pressed: toggleScan,
        },
        { type: 'sep' },
        { type: 'custom', file: Qt.resolvedUrl("../modules/base/BlueTthDevices.qml") },
        { type: 'sep' },
        { type: 'button', conts: "Settings", pressed: open },
    ]

    property string fullval: "x"+connCount


// -- Public --
    readonly property bool enabled: Bluetooth.defaultAdapter && Bluetooth.defaultAdapter.enabled
    //! Connected count
    readonly property int connCount: {
        let n = 0
        if (Bluetooth.devices && Bluetooth.devices.values)
            for (let i = 0; i < Bluetooth.devices.values.length; i++)
                if (Bluetooth.devices.values[i].connected) n++
        return n
    }

    function toggle() {
        if (!Bluetooth.defaultAdapter) return
        if (Bluetooth.defaultAdapter.enabled) {
            Bluetooth.defaultAdapter.enabled = false
        } else {
            rfkillUnblock.running = true
        }
    }

    readonly property bool scanning: scanProc.running
    function toggleScan() {
        if (enabled) scanProc.running = !scanProc.running
    }
    onEnabledChanged: if (!enabled) scanProc.running = false


// -- Internals --
    // Clears a soft rfkill block, then powers the adapter on once that's done
    Process {
        id: rfkillUnblock
        command: ["rfkill", "unblock", "bluetooth"]
        onExited: {
            if (Bluetooth.defaultAdapter)
                Bluetooth.defaultAdapter.enabled = true
        }
    }
    Process {
        id: scanProc
        command: ["bluetoothctl", "--timeout", "30", "scan", "on"]
    }
}
