import QtQuick
import Quickshell
import "../.."

PanelWindow { id: root
    property int edge: Edges.Left
    property real thickness: Theme.barBaseSze
    property real overhang: 0  // extra transparent window past the bar, reserves nothing
    property bool reserve: true
    property bool yields: false
    readonly property bool split: yields && reserve

    // Space other bars take at the start and end
    property real insetStart: 0
    property real insetEnd: 0

    readonly property bool vertical: edge === Edges.Left || edge === Edges.Right

    anchors {
        left: edge === Edges.Left || !vertical
        right: edge === Edges.Right || !vertical
        top: edge === Edges.Top || vertical
        bottom: edge === Edges.Bottom || vertical
    }
    exclusiveZone: reserve && !yields ? thickness : 0
    implicitWidth: vertical ? thickness + overhang : 0
    implicitHeight: vertical ? 0 : thickness + overhang

    margins {
        left:   split && edge === Edges.Left   ? -thickness : 0
        right:  split && edge === Edges.Right  ? -thickness : 0
        top:    split && edge === Edges.Top    ? -thickness : 0
        bottom: split && edge === Edges.Bottom ? -thickness : 0
    }

    LazyLoader {
        active: root.split
        PanelWindow {
            anchors {
                left: root.edge === Edges.Left || !root.vertical
                right: root.edge === Edges.Right || !root.vertical
                top: root.edge === Edges.Top || root.vertical
                bottom: root.edge === Edges.Bottom || root.vertical
            }
            exclusiveZone: root.thickness
            implicitWidth: root.vertical ? root.thickness : 0
            implicitHeight: root.vertical ? 0 : root.thickness
            color: "transparent"
            mask: Region {}
        }
    }
}
