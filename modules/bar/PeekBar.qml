import QtQuick
import Quickshell
import "../.."
import "../mouse"

// Shows `peek` px of itself, opens to `panelW` + `gap`.
Bar { id: root
    property Reveal rev: Reveal {}
    property real panelW: 0
    property real gap: 0
    property real peek: Theme.align(Theme.fontSize)
    default property alias content: zone.data
    reserveSize: Theme.align(peek/3)

    readonly property bool open: rev.expand
    readonly property bool atRight: edge === Edges.Right
    readonly property real third: Theme.snap(height/3)
    readonly property real zoneY: zone.y

    thickness: peek
    overhang: panelW + gap - peek
    yields: true
    color: Theme.colTransparent
    mask: Region { item: zone }

    Item { id: zone
        x: root.atRight ? parent.width - width : 0
        y: root.open ? root.gap : root.third
        width: root.open ? root.panelW + root.gap : root.peek
        height: root.open ? root.height - root.gap*2 : root.third
        Behavior on width { NumberAnimation { duration: Theme.animMs; easing.type: Easing.OutCubic } }
        Behavior on y { NumberAnimation { duration: Theme.animMs; easing.type: Easing.OutCubic } }
        Behavior on height { NumberAnimation { duration: Theme.animMs; easing.type: Easing.OutCubic } }

        Hit { rev: root.rev; cursorShape: undefined }
    }
}
