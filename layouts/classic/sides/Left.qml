import QtQuick
import QtQuick.Layouts
import "../../.."
import "../../../components"
import "../../../modules"
import "../../../modules/left"

Rectangle {
    ColumnLayout {
        id: top
        anchors {
            left: parent.left; right: parent.right
            top: parent.top
        }
        spacing: Theme.barSpacing

        CmdBtn {
            type: Theme.BublFill
            Layout.fillWidth: true
            radius: width*0.4
            implicitHeight: parent.width
            col: Theme.colIndigo
            col2: Theme.colPurple
            cmd: ["sh", "-c", "$EXECUTE"]
        }
        Chip { src: Clock; col: Theme.colOrange
            text: Clock.format("hh\nmm")
            info: Clock.format("h:mm:ss AP\nddd d MMM yyyy\ndd/MM/yy\nt")
        }
        Chip { src: Wifi; col: Theme.colPurple }
        Chip { src: BlueTth; col: Theme.colIndigo
            pop: ColCols {
                TitleSwitch { title: "Bluetooth"; checked: BlueTth.enabled; onPressed: BlueTth.toggle() }
                TitleSwitch { title: "Scan"; checked: BlueTth.scanning; onPressed: BlueTth.toggleScan() }
                BlueTthDevices {}
                Button { Layout.fillWidth: true; text: "Settings"; txtSize: 0.8; onPressed: BlueTth.open() }
            }
        }
    }
    ColumnLayout {
        id: middle
        anchors {
            left: parent.left; right: parent.right
            top: top.bottom; bottom: bottom.top
            topMargin: Theme.barSpacing
            bottomMargin: Theme.barSpacing
        }
        spacing: Theme.barSpacing

        Tray {}
    }
    ColumnLayout {
        id: bottom
        anchors {
            left: parent.left; right: parent.right
            bottom: parent.bottom
        }
        spacing: Theme.barSpacing

        Workspaces {}
        Chip { src: Battery }
        ThemeButton {
            Layout.fillWidth: true
            type: Theme.BublFill
        }
    }
}
