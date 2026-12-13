import QtQuick
import QtQuick.Layouts
import Quickshell
import "../.."
import "../../components"
import "../../modules"

RowLayout {
    spacing: Theme.barSpacing
    property string grpref: "bot-"

    component CompChip: Chip { text: src.fullval }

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
    component ChipA: CompChip { group: grpref+"a" }
    ChipA { src: Battery; edge: Edges.Bottom }
    ChipA { src: Weather; edge: Edges.Bottom; col: Theme.colRed }

    Item { Layout.fillWidth: true }

    component ChipB: CompChip { group: grpref+"b" }
    ChipB { src: Clock; edge: Edges.Bottom; col: Theme.colOrange
        text: Clock.format("hh:mm AP"); ico: ""
    }
    ChipB { src: Wifi; edge: Edges.Bottom; col: Theme.colYellow }
    ChipB { src: BlueTth; edge: Edges.Bottom; col: Theme.colGreen }

    Item { Layout.fillWidth: true }

    component ChipC: CompChip { group: grpref+"c" }
    ChipC { src: Cpu; edge: Edges.Bottom; col: Theme.colBlue }
    ChipC { src: Memory; edge: Edges.Bottom; col: Theme.colIndigo }
    ChipC { src: Disk; edge: Edges.Bottom; col: Theme.colPurple }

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
