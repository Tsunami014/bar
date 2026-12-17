import QtQuick
import Quickshell
import "../.."
import "../base/"
import "../mouse"

PopupWindow { id: col
    property Item bar // set by BotPanel
    property bool first: false
    property bool last: false
    property real minH: 0
    property real x0: 0 // Where this column starts along the bar
    property real leftH: 0 // Neighbors heights
    property real rightH: 0
    property bool full
    property Reveal rev: null

    readonly property real pad: Theme.barSpacing
    readonly property real mid: pad/2 + Theme.barBorder
    readonly property real padL: first ? pad + Theme.barBorder : mid
    readonly property real padR: last ? pad + Theme.barBorder : mid
    readonly property real padT: Theme.barBorder + pad
    readonly property real padB: Theme.barBorder + 1
    readonly property real ownW: Theme.align(slot.width + padL + padR)
    readonly property real ownH: Theme.align(slot.height + padT + padB)
    readonly property real x1: x0 + ownW
    default property alias content: slot.data

    anchor {
        item: col.bar
        rect { x: col.x0; y: 0 }
        gravity: Edges.Top | Edges.Right
        adjustment: PopupAdjustment.None
    }
    implicitWidth: ownW
    implicitHeight: Math.max(ownH, minH)
    color: Theme.colTransparent
    property real reveal: rev?.expand ? 1 : 0
    Behavior on reveal { NumberAnimation { duration: Theme.animMs; easing.type: Easing.OutCubic } }
    visible: bar !== null && reveal > 0

    Item { id: sheet
        width: parent.width
        height: parent.height
        y: (1 - col.reveal) * height

        Rectangle {
            anchors.fill: parent
            color: Theme.colBg
            topLeftRadius: outline.leftStep ? Theme.borderRadius : 0
            topRightRadius: outline.rightStep ? Theme.borderRadius : 0
        }
        BotOutline { id: outline
            anchors.fill: parent
            leftH: col.leftH
            rightH: col.rightH
        }
        Item { id: slot
            anchors {
                bottom: parent.bottom; bottomMargin: col.padB
                left: parent.left; leftMargin: col.padL
            }
            width: childrenRect.width
            height: childrenRect.height
        }
    }
    Hit { rev: col.rev; cursorShape: undefined }

    // Anchoring to an item makes them above the parent
    Item { id: frame; anchors.fill: parent }

    CornerPop { at: frame
        show: col.visible && col.first; fade: col.reveal
        px: Theme.barBorder; py: frame.height
        grav: Edges.Top | Edges.Left
        rx: 1; ry: 1 }
    CornerPop { at: frame
        show: col.visible && col.last; fade: col.reveal
        px: frame.width - Theme.barBorder; py: frame.height
        grav: Edges.Top | Edges.Right
        ry: 1 }
}
