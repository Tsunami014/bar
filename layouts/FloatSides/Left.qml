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
        group: grpref+"a"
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
    Small { src: Wifi; col: Theme.colPurple }
    Small { src: BlueTth; col: Theme.colIndigo }

    Item { Layout.fillHeight: true }

    TrayBubl { Layout.fillWidth: true; group: grpref+"a" }

    Item { Layout.fillHeight: true }

    Workspaces {
        type: Theme.BublOutline
    }

    Item { Layout.fillHeight: true }

    component StatB: Stat { group: grpref+"b" }
    StatB { src: Weather; col: Theme.colYellow }
    StatB { src: Cpu;     col: Theme.colGreen }
    StatB { src: Memory;  col: Theme.colBlue }

    Item { Layout.fillHeight: true }

    Small { src: Battery; group: grpref+"b" }
    ThemeButton {
        ico: true
        txtSize: 1.1
        padAmnt: 0.5
        Layout.fillWidth: true
    }
}
