import QtQuick
import QtQuick.Layouts
import Quickshell
import ".."
import "../.."
import "../base/"

BotCol { id: root
    property var src
    property var info: src.info ?? []

    property color col: Theme.colFg
    property bool full: false  // set by BotPanel
    property bool strongTitle: false

    readonly property Region region: Region { item: root }

    Bubble {
        col: root.col
        Layout.alignment: Qt.AlignBottom
        item: ColumnLayout {
            spacing: Theme.barSpacing
            Loader {
                visible: root.full
                active: root.full
                sourceComponent: InfoRender { col: root.col; items: root.info }
            }
            Text {
                id: bottxtit
                Layout.alignment: Qt.AlignHCenter
                horizontalAlignment: Text.AlignHCenter
                text: ` ${root.src.ico}  ${root.src.fullval} `
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSize*1.2
                color: root.col
                font.bold: true
            }
        }
    }
}
