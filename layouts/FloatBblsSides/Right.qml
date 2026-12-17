import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.SystemTray
import "../.."
import "../../components"
import "../../modules"
import "../../modules/bar"

ColumnLayout { id: root
    property string grpref: "right-"

    component Small: Chip {
        property bool circ: true
        edge: Edges.Right
        text: circ && hovering ? src.fullval : ""
        ico: circ && hovering ? "" : src.ico
        txtSize: circ && hovering ? 0.8 : 1.1
        group: root.grpref
        padAmnt: 0.5
        Layout.preferredHeight: circ ? width : -1
    }
    component Stat: Small {
        group: root.grpref
        info: [
            { type: 'text', bold: true, centre: true, conts: src.ico + "  " + src.fullval },
            { type: 'sep' },
            ...(src.info ?? [])
        ]
    }

    Section {
        Small { src: Clock; col: Theme.colOrange; text: Clock.format("hh\nmm"); circ: false }
        Small { src: Battery }
    }

    Item { Layout.fillHeight: true }

    Section {
        Small { src: Wifi; col: Theme.colPurple }
        Small { src: BlueTth; col: Theme.colIndigo }
        Stat { src: Cpu;     col: Theme.colGreen }
        Stat { src: Memory;  col: Theme.colBlue }
    }

    Item { Layout.fillHeight: true }

    Section {
        visible: SystemTray.items.values.length > 0
        Tray {
            edge: Edges.Right
            type: Theme.chipBblTyp
            group: root.grpref+"a"
        }
    }

    Item { Layout.fillHeight: true }

    Section {
        Workspaces { type: Theme.BublFlatDark }
    }

    Item { Layout.fillHeight: true }

    Section {
        Btns.ExeBtn {
            Layout.fillWidth: true
            implicitHeight: width
        }
        ThemeButton {
            edge: Edges.Right
            ico: true
            txtSize: 1.1
            padAmnt: 0.5
            Layout.fillWidth: true
        }
    }
}
