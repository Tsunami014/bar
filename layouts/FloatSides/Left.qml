import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../modules"
import "../../modules/base"

ColumnLayout { id: root
    spacing: 6
    property string grpref: "left-"

    component Small: Chip {
        property bool circ: true
        text: circ && hovering? src.fullval : ""
        ico: circ && hovering? "" : src.ico
        txtSize: circ && hovering? 0.8 : 1.1
        group: grpref
        padAmnt: 0.5
        Layout.preferredHeight: circ? width : -1
    }
    component Stat: Small {
        info: [
            { type: 'text', bold: true, centre: true, conts: src.ico + "  " + src.fullval },
            { type: 'sep' },
            ...(src.info ?? [])
        ]
    }

    Btns.ExeBtn {
        type: Theme.BublFill
        Layout.fillWidth: true
        implicitHeight: width
    }
    Small { src: Clock; col: Theme.colOrange; text: Clock.format("hh\nmm"); circ: false }

    Item { Layout.fillHeight: true }

    Tray {
        Layout.fillWidth: true
        group: grpref
        type: Theme.chipBblTyp
        itemPad: 0.5
    }

    Item { Layout.fillHeight: true }

    WorkspacesBubl { ws.activeType: Theme.chipBblTyp }

    Item { Layout.fillHeight: true }

    Stat { src: Wifi;    col: Theme.colPurple }
    Stat { src: BlueTth; col: Theme.colIndigo }
    Stat { src: Cpu;     col: Theme.colGreen }
    Stat { src: Memory;  col: Theme.colBlue }
    Stat { src: Weather; col: Theme.colYellow }

    Item { Layout.fillHeight: true }

    Small { src: Battery }
    ThemeButton {
        ico: true
        txtSize: 1.1
        padAmnt: 0.5
        Layout.fillWidth: true
    }
}
