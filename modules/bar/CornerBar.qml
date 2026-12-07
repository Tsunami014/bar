import QtQuick
import Quickshell
import "../.."
import "../base/"

PanelWindow { id: root
    property int corner: Qt.TopLeftCorner
    readonly property bool atRight: corner === Qt.TopRightCorner || corner === Qt.BottomRightCorner
    readonly property bool atBottom: corner === Qt.BottomLeftCorner || corner === Qt.BottomRightCorner

    anchors { left: !atRight; right: atRight; top: !atBottom; bottom: atBottom }
    color: Theme.colTransparent
    implicitWidth: Theme.barRound
    implicitHeight: Theme.barRound

    Corner {
        anchors.fill: parent
        rx: root.atRight ? 1 : 0
        ry: root.atBottom ? 1 : 0
    }
}
