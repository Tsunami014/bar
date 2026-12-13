import QtQuick
import Quickshell
import "../.."
import "../mouse"

Hover { id: root
    property int edge: Edges.Left
    // How far the bar's own padding reaches under the popup, where the two join
    property real attachPad: Theme.barPadding

    readonly property bool vertical: edge === Edges.Left || edge === Edges.Right  // the bar runs up/down
    // the popup opens towards this side of the item it is attached to
    readonly property int outward:
        edge === Edges.Left ? Edges.Right :
        edge === Edges.Right ? Edges.Left :
        edge === Edges.Top ? Edges.Bottom : Edges.Top
    // the popup stops this far short of each end (along the bar) so the bar's corners fit
    readonly property real endInset: Math.max(0, Theme.barRound - Theme.barBorder)

    Item {
        id: outerItems
        property int margin: 5
        anchors {
            fill: parent
            topMargin: margin + (root.edge === Edges.Top ? root.attachPad : Theme.barBorder)
            bottomMargin: margin + (root.edge === Edges.Bottom ? root.attachPad : Theme.barBorder)
            leftMargin: margin + (root.edge === Edges.Left ? root.attachPad : Theme.barBorder)
            rightMargin: margin + (root.edge === Edges.Right ? root.attachPad : Theme.barBorder)
        }
        visible: false
        Item { id: innerItems
            readonly property real wanted: {
                let w = 0
                for (const c of children) w = Math.max(w, c.implicitWidth > 0 ? c.implicitWidth : c.width)
                return w
            }
            readonly property real hwanted: {
                let h = 0
                for (const c of children) h = Math.max(h, c.implicitHeight > 0 ? c.implicitHeight : c.height)
                return h
            }
        }
    }
    Loader {
        id: loader
        anchors.fill: parent
        active: root.rev.expand
        sourceComponent: PopupWindow {
            id: pop
            anchor {
                item: root
                gravity: root.outward
                adjustment: PopupAdjustment.Slide
                rect {
                    // the middle of the side of the item that faces away from the bar
                    x: root.edge === Edges.Left ? root.width : root.edge === Edges.Right ? 0 : root.width/2
                    y: root.edge === Edges.Top ? root.height : root.edge === Edges.Bottom ? 0 : root.height/2
                }
            }
            mask: Region { item: popRect }
            implicitWidth: Theme.align((innerItems.wanted || 1) + outerItems.margin*2 + (root.vertical
                ? root.attachPad + Theme.barBorder
                : Theme.barRound*2))
            implicitHeight: Theme.align((innerItems.hwanted || 1) + outerItems.margin*2 + (root.vertical
                ? Theme.barRound*2
                : root.attachPad + Theme.barBorder))
            visible: true
            color: Theme.colTransparent

            Rectangle {
                id: popRect
                anchors {
                    fill: parent
                    topMargin: root.vertical ? root.endInset : 0
                    bottomMargin: root.vertical ? root.endInset : 0
                    leftMargin: root.vertical ? 0 : root.endInset
                    rightMargin: root.vertical ? 0 : root.endInset
                }
                // only the corners on the far side from the bar are rounded
                topLeftRadius: root.edge === Edges.Right || root.edge === Edges.Bottom ? Theme.smallRadius : 0
                topRightRadius: root.edge === Edges.Left || root.edge === Edges.Bottom ? Theme.smallRadius : 0
                bottomLeftRadius: root.edge === Edges.Right || root.edge === Edges.Top ? Theme.smallRadius : 0
                bottomRightRadius: root.edge === Edges.Left || root.edge === Edges.Top ? Theme.smallRadius : 0
                color: Theme.colBg
                border.color: Theme.colBorder
                border.width: Theme.barBorder
                Component.onCompleted: {
                    outerItems.parent = popRect
                    outerItems.visible = true
                }
            }
            // covers the popup's border where it meets the bar
            Rectangle {
                anchors {
                    left: root.edge === Edges.Left || !root.vertical ? parent.left : undefined
                    right: root.edge === Edges.Right || !root.vertical ? parent.right : undefined
                    top: root.edge === Edges.Top || root.vertical ? parent.top : undefined
                    bottom: root.edge === Edges.Bottom || root.vertical ? parent.bottom : undefined
                }
                implicitWidth: root.vertical ? Math.max(Theme.barBorder, root.attachPad) : 0
                implicitHeight: root.vertical ? 0 : Math.max(Theme.barBorder, root.attachPad)
                color: Theme.colBg
            }
            // The two inward corners where the popup meets the bar.
            // The first is at the top (or the left, on a top/bottom bar), the second at the other end.
            Corner {
                anchors {
                    left: root.edge === Edges.Left || !root.vertical ? parent.left : undefined
                    right: root.edge === Edges.Right ? parent.right : undefined
                    top: root.edge === Edges.Top || root.vertical ? parent.top : undefined
                    bottom: root.edge === Edges.Bottom ? parent.bottom : undefined
                    leftMargin: root.edge === Edges.Left ? root.attachPad : 0
                    rightMargin: root.edge === Edges.Right ? root.attachPad : 0
                    topMargin: root.edge === Edges.Top ? root.attachPad : 0
                    bottomMargin: root.edge === Edges.Bottom ? root.attachPad : 0
                }
                rx: root.vertical ? (root.edge === Edges.Right ? 1 : 0) : 1
                ry: root.vertical ? 1 : (root.edge === Edges.Bottom ? 1 : 0)
            }
            Corner {
                anchors {
                    left: root.edge === Edges.Left ? parent.left : undefined
                    right: root.edge === Edges.Right || !root.vertical ? parent.right : undefined
                    top: root.edge === Edges.Top ? parent.top : undefined
                    bottom: root.edge === Edges.Bottom || root.vertical ? parent.bottom : undefined
                    leftMargin: root.edge === Edges.Left ? root.attachPad : 0
                    rightMargin: root.edge === Edges.Right ? root.attachPad : 0
                    topMargin: root.edge === Edges.Top ? root.attachPad : 0
                    bottomMargin: root.edge === Edges.Bottom ? root.attachPad : 0
                }
                rx: root.vertical ? (root.edge === Edges.Right ? 1 : 0) : 0
                ry: root.vertical ? 0 : (root.edge === Edges.Bottom ? 1 : 0)
            }
            Hover { rev: root.rev }
        }
    }
    default property alias contentIts: innerItems.data
}
