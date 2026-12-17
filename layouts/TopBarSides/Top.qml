import QtQuick
import QtQuick.Layouts
import Quickshell
import "../.."
import "../../components"
import "../../modules"

RowLayout {
    spacing: Theme.barSpacing*2
    component Chp: Chip {
        edge: Edges.Top
        group: "top"
        ico: ""
        txtSize: 1
    }

    Chp { src: Clock; col: Theme.colOrange
        text: Clock.format("ddd d MMM  h:mm AP")
    }
    Chp { src: Weather; col: Theme.colYellow
        text: Weather.ico + "  " + Weather.desc + "  " + Weather.fullval
    }

    Item { Layout.fillWidth: true }

    WorkspacesBubl {
        edge: Edges.Top
        height: parent.height
    }

    Item { Layout.fillWidth: true }

    Tray { edge: Edges.Top; group: "top" }

    Item { Layout.fillWidth: true }

    Chp { col: Theme.colBlue
        text: Cpu.ico + "  " + Cpu.fullval
            + "    " + Memory.ico + "  " + Memory.fullval
            + "    " + Disk.ico + "  " + Disk.fullval
        info: [
            { type: 'section', conts: Cpu.ico + "  CPU " + Cpu.fullval },
            ...Cpu.info,
            { type: 'section', conts: Memory.ico + "  Memory " + Memory.fullval },
            ...Memory.info,
            { type: 'section', conts: Disk.ico + "  Disk " + Disk.fullval },
            ...Disk.info,
        ]
    }
    Chp { col: Theme.colPurple
        text: Wifi.ico + "  " + (Wifi.linked ? Wifi.name : "Offline")
            + "    " + BlueTth.ico + "  " + BlueTth.fullval
        info: [
            { type: 'section', conts: Wifi.ico + "  WiFi" },
            ...Wifi.info,
            { type: 'section', conts: BlueTth.ico + "  Bluetooth" },
            ...BlueTth.info,
        ]
    }
    Chp { src: Battery
        text: Battery.ico + "  " + Battery.fullval
    }

    Item { Layout.fillWidth: true }

    ThemeButton { edge: Edges.Top; txtSize: 1; Layout.fillHeight: true }
    Btns.ExeBtn { Layout.fillWidth: false; Layout.preferredWidth: height }
}
