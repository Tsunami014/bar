import QtQuick
import QtQuick.Layouts
import "../../.."
import "../../../components"
import "../../../modules"
import "../../../modules/base"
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
        }
        Chip { src: Wifi; col: Theme.colPurple }
        Chip { src: BlueTth; col: Theme.colIndigo }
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
