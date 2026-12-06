import QtQuick
import Quickshell
import "../.."
import "../base/"

BotCol { id: root
    property var src
    property color col: Theme.colFg
    property bool full: false  // set by BotPanel
    property bool strongTitle: false

    readonly property Region region: Region { item: root }

    BotBubble { id: bubble
        col: root.col
        ico: root.src.ico
        bottomtxt: root.src.summary
        topit: DetailList {
            visible: root.full
            col: bubble.fg
            title: root.src.title ?? ""
            rows: root.src.rows ?? []
            footer: root.src.footer ?? []
            titleBold: root.strongTitle
            titleOpacity: root.strongTitle ? 1 : 0.6
            titleSize: root.strongTitle ? Theme.fontSize : Theme.fontSize - 2
        }
    }
}
