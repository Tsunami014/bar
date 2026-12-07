import QtQuick
import Quickshell
import "../.."
import "../base/"

// A thin bar that opens on hover or touch, showing `expanded`.
// Either the bar itself grows (set expandedThickness), or a window opens
// beside it (set overlayThickness). An overlay's content needs a
// `maskRegions` list: the parts that take clicks, the rest lets them through.
Bar { id: root
    color: Theme.colTransparent

    property alias area: marea
    property Component expanded
    property real collapsedThickness: Theme.barBaseSze
    property real expandedThickness: 0  // > 0: the bar itself grows to this while open
    property real growPadding: 0  // grow: space around the content, across the bar
    property real overlayThickness: 0  // > 0: content goes in a window this thick instead
    property bool keepOverlay: false  // keep that window around while closed
    property bool overlayHover: true  // hovering the content keeps the bar open

    thickness: expandedThickness > 0 && marea.expand ? expandedThickness : collapsedThickness

    Rectangle { id: strip
        color: Theme.colBg
        implicitWidth: root.thickness
        implicitHeight: root.thickness
        anchors {
            left: root.edge === Edges.Left || !root.vertical ? parent.left : undefined
            right: root.edge === Edges.Right || !root.vertical ? parent.right : undefined
            top: root.edge === Edges.Top || root.vertical ? parent.top : undefined
            bottom: root.edge === Edges.Bottom || root.vertical ? parent.bottom : undefined
        }

        MOBase { id: marea }

        // the bar itself grows to hold the content
        Loader {
            active: root.expandedThickness > 0 && marea.expand
            sourceComponent: root.expanded
            anchors {
                fill: parent
                leftMargin: root.vertical ? root.growPadding : 0
                rightMargin: root.vertical ? root.growPadding : 0
                topMargin: root.vertical ? 0 : root.growPadding
                bottomMargin: root.vertical ? 0 : root.growPadding
            }
        }
    }

    // a window beside the bar holds the content
    Loader {
        active: root.overlayThickness > 0 && (root.keepOverlay || marea.expand)
        sourceComponent: Item { BarOverlay { bar: root } }
    }
}
