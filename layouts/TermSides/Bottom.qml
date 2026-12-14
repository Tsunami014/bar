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

    Btns.ExeBtn {
        Layout.fillHeight: true
        implicitWidth: height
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

    Btns.LockBtn { Layout.fillHeight: true }
    Btns.IdleBtn { Layout.fillHeight: true }

    Item { width: Theme.barSpacing*4 }

    Btns.RotBtn { Layout.fillHeight: true }
    Btns.PopKbdBtn { Layout.fillHeight: true }
    Btns.TouchDbgBtn { Layout.fillHeight: true }
}
