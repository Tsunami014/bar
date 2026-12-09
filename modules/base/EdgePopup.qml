import QtQuick
import Quickshell
import "../.."

MOBase {
    id: marea

    property int edge: Edges.Left
    property MOBase barArea: null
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

    group: "popup-" + edge

    Item {
        id: outerItems
        property int margin: 5
        anchors {
            fill: parent
            topMargin: margin + (marea.edge === Edges.Top ? marea.attachPad : Theme.barBorder)
            bottomMargin: margin + (marea.edge === Edges.Bottom ? marea.attachPad : Theme.barBorder)
            leftMargin: margin + (marea.edge === Edges.Left ? marea.attachPad : Theme.barBorder)
            rightMargin: margin + (marea.edge === Edges.Right ? marea.attachPad : Theme.barBorder)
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
        active: marea.expand
        sourceComponent: PopupWindow {
            id: pop
            anchor {
                item: marea
                gravity: marea.outward
                adjustment: PopupAdjustment.Slide
                rect {
                    // the middle of the side of the item that faces away from the bar
                    x: marea.edge === Edges.Left ? marea.width : marea.edge === Edges.Right ? 0 : marea.width/2
                    y: marea.edge === Edges.Top ? marea.height : marea.edge === Edges.Bottom ? 0 : marea.height/2
                }
            }
            mask: Region { item: popRect }
            implicitWidth: Theme.align((innerItems.wanted || 1) + outerItems.margin*2 + (marea.vertical
                ? marea.attachPad + Theme.barBorder
                : Theme.barRound*2))
            implicitHeight: Theme.align((innerItems.hwanted || 1) + outerItems.margin*2 + (marea.vertical
                ? Theme.barRound*2
                : marea.attachPad + Theme.barBorder))
            visible: true
            color: Theme.colTransparent

            Rectangle {
                id: popRect
                anchors {
                    fill: parent
                    topMargin: marea.vertical ? marea.endInset : 0
                    bottomMargin: marea.vertical ? marea.endInset : 0
                    leftMargin: marea.vertical ? 0 : marea.endInset
                    rightMargin: marea.vertical ? 0 : marea.endInset
                }
                // only the corners on the far side from the bar are rounded
                topLeftRadius: marea.edge === Edges.Right || marea.edge === Edges.Bottom ? Theme.smallRadius : 0
                topRightRadius: marea.edge === Edges.Left || marea.edge === Edges.Bottom ? Theme.smallRadius : 0
                bottomLeftRadius: marea.edge === Edges.Right || marea.edge === Edges.Top ? Theme.smallRadius : 0
                bottomRightRadius: marea.edge === Edges.Left || marea.edge === Edges.Top ? Theme.smallRadius : 0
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
                    left: marea.edge === Edges.Left || !marea.vertical ? parent.left : undefined
                    right: marea.edge === Edges.Right || !marea.vertical ? parent.right : undefined
                    top: marea.edge === Edges.Top || marea.vertical ? parent.top : undefined
                    bottom: marea.edge === Edges.Bottom || marea.vertical ? parent.bottom : undefined
                }
                implicitWidth: marea.vertical ? Math.max(Theme.barBorder, marea.attachPad) : 0
                implicitHeight: marea.vertical ? 0 : Math.max(Theme.barBorder, marea.attachPad)
                color: Theme.colBg
            }
            // The two inward corners where the popup meets the bar.
            // The first is at the top (or the left, on a top/bottom bar), the second at the other end.
            Corner {
                anchors {
                    left: marea.edge === Edges.Left || !marea.vertical ? parent.left : undefined
                    right: marea.edge === Edges.Right ? parent.right : undefined
                    top: marea.edge === Edges.Top || marea.vertical ? parent.top : undefined
                    bottom: marea.edge === Edges.Bottom ? parent.bottom : undefined
                    leftMargin: marea.edge === Edges.Left ? marea.attachPad : 0
                    rightMargin: marea.edge === Edges.Right ? marea.attachPad : 0
                    topMargin: marea.edge === Edges.Top ? marea.attachPad : 0
                    bottomMargin: marea.edge === Edges.Bottom ? marea.attachPad : 0
                }
                rx: marea.vertical ? (marea.edge === Edges.Right ? 1 : 0) : 1
                ry: marea.vertical ? 1 : (marea.edge === Edges.Bottom ? 1 : 0)
            }
            Corner {
                anchors {
                    left: marea.edge === Edges.Left ? parent.left : undefined
                    right: marea.edge === Edges.Right || !marea.vertical ? parent.right : undefined
                    top: marea.edge === Edges.Top ? parent.top : undefined
                    bottom: marea.edge === Edges.Bottom || marea.vertical ? parent.bottom : undefined
                    leftMargin: marea.edge === Edges.Left ? marea.attachPad : 0
                    rightMargin: marea.edge === Edges.Right ? marea.attachPad : 0
                    topMargin: marea.edge === Edges.Top ? marea.attachPad : 0
                    bottomMargin: marea.edge === Edges.Bottom ? marea.attachPad : 0
                }
                rx: marea.vertical ? (marea.edge === Edges.Right ? 1 : 0) : 0
                ry: marea.vertical ? 0 : (marea.edge === Edges.Bottom ? 1 : 0)
            }
            MouseOverlay { area: marea }
            MouseOverlay { area: marea.barArea }
        }
    }
    default property alias contentIts: innerItems.data
}
