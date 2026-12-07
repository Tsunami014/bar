import QtQuick
import "../../.."
import "../../../components"
import "../../../modules/base"
import "../../../modules/bottom"

Item { id: root
    anchors.fill: parent
    property MOBase area
    property real insetStart: 0
    property real insetEnd: 0
    readonly property var maskRegions: panel.maskRegions

    BotPanel { id: panel
        area: root.area
        full: root.area.forcexpand
        anchors.bottom: parent.bottom
        x: Theme.snap((parent.width - width + root.insetEnd - root.insetStart) / 2)

        BotModule { src: Weather; col: Theme.colYellow; strongTitle: true }
        BotModule { src: Cpu;     col: Theme.colGreen }
        BotModule { src: Memory;  col: Theme.colBlue }
        BotModule { src: Disk;    col: Theme.colPurple }
    }
}
