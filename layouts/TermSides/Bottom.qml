import QtQuick
import QtQuick.Layouts
import Quickshell
import "../.."
import "../../components"
import "../../modules"

RowLayout {
    spacing: Theme.barSpacing

    CmdBtn {
        type: Theme.chipBblTyp
        Layout.fillHeight: true
        radius: Theme.borderRadius*1.2
        implicitWidth: parent.height
        col: Theme.colIndigo
        col2: Theme.colPurple
        cmd: ["sh", "-c", "$EXECUTE"]
    }
    ThemeButton {
        edge: Edges.Bottom
        Layout.fillHeight: true
        txtSize: 1
        popTxtSize: 1
    }
    Chip { src: Battery; edge: Edges.Bottom; text: Battery.fullval }
    Chip { src: Weather; edge: Edges.Bottom; col: Theme.colRed; text: Weather.fullval }

    Item { Layout.fillWidth: true }

    Chip { src: Clock; edge: Edges.Bottom; col: Theme.colOrange
        text: Clock.format("hh:mm AP"); ico: ""
    }
    Chip { src: Wifi; edge: Edges.Bottom; col: Theme.colYellow; text: Wifi.fullval }
    Chip { src: BlueTth; edge: Edges.Bottom; col: Theme.colGreen; text: BlueTth.fullval }

    Item { Layout.fillWidth: true }

    Chip { src: Cpu; edge: Edges.Bottom; col: Theme.colBlue; text: Cpu.fullval }
    Chip { src: Memory; edge: Edges.Bottom; col: Theme.colIndigo; text: Memory.fullval }
    Chip { src: Disk; edge: Edges.Bottom; col: Theme.colPurple; text: Disk.fullval }

    Item { Layout.fillWidth: true }

    Lock { Layout.fillHeight: true; type: Theme.BublDark
        text: run ? "" : ""; runcol: Theme.colPurple }
    TogglCmdBtn { Layout.fillHeight: true; type: Theme.BublDark
        text: run ? "󰛐" : ""; txtSize: 1.5; runcol: Theme.colOrange
        cmd: Cmds.killIdleStart; stopcmd: Cmds.killIdleStop }

    Item { width: Theme.barSpacing*4 }

    CmdBtn { Layout.fillHeight: true
        type: Theme.BublDark
        text: run ? "󰆡" : "󰢆"
        runcol: Theme.colYellow
        cmd: Cmds.noAutoRot
    }
    CmdBtn { Layout.fillHeight: true
        type: Theme.BublDark
        text: "󰌌"
        runcol: Theme.colBlue
        cmd: Cmds.popupKbd
    }
    CmdBtn { Layout.fillHeight: true
        type: Theme.BublDark
        text: "󰓾"
        runcol: Theme.colGreen
        cmd: Cmds.touchDebug
    }
}
