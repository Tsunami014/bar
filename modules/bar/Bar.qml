import QtQuick
import Quickshell
import "../.."

PanelWindow { id: root
    property int edge: Edges.Left
    property real thickness: Theme.barBaseSze
    property real overhang: 0  // extra transparent window past the bar, reserves nothing
    property bool reserve: true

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
    exclusiveZone: reserve ? thickness : 0
    implicitWidth: vertical ? thickness + overhang : 0
    implicitHeight: vertical ? 0 : thickness + overhang
}
