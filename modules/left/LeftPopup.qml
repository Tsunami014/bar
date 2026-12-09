import QtQuick
import Quickshell
import "../base"
import "../.."

MOBase {
    id: marea
    group: "left"

    Item {
        id: outerItems
        property int margin: 5
        anchors {
            fill: parent
            topMargin: margin + Theme.barBorder
            bottomMargin: margin + Theme.barBorder
            leftMargin: margin + Theme.barPadding
            rightMargin: margin + Theme.barBorder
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
                gravity: Edges.Right
                adjustment: PopupAdjustment.Slide
                rect {
                    x: marea.width
                    y: marea.height/2
                }
            }
            mask: Region { item: popRect }
            implicitWidth: Theme.align((innerItems.wanted || 1) + outerItems.margin*2 + Theme.barPadding + Theme.barBorder)
            implicitHeight: Theme.align((innerItems.hwanted || 1) + outerItems.margin*2 + Theme.barRound*2)
            visible: true
            color: Theme.colTransparent

            Rectangle {
                id: popRect
                anchors {
                    fill: parent
                    topMargin: Math.max(0, Theme.barRound - Theme.barBorder)
                    bottomMargin: Math.max(0, Theme.barRound - Theme.barBorder)
                }
                topRightRadius: Theme.smallRadius
                bottomRightRadius: Theme.smallRadius
                color: Theme.colBg
                border.color: Theme.colBorder
                border.width: Theme.barBorder
                Component.onCompleted: {
                    outerItems.parent = popRect
                    outerItems.visible = true
                }
            }
            Rectangle {
                anchors {
                    top: parent.top
                    bottom: parent.bottom
                    left: parent.left
                }
                width: Math.max(Theme.barBorder, Theme.barPadding)
                color: Theme.colBg
            }
            Corner {
                anchors {
                    top: parent.top
                    left: parent.left
                    leftMargin: Theme.barPadding
                }
                ry: 1
            }
            Corner {
                anchors {
                    bottom: parent.bottom
                    left: parent.left
                    leftMargin: Theme.barPadding
                }
            }
            MouseOverlay { area: marea }
        }
    }
    default property alias contentIts: innerItems.data
}
