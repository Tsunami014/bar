import QtQuick
import Quickshell
import "../.."

PanelWindow { id: root
    property int edge: Edges.Left
    property real thickness: Theme.barBaseSze
    property real reserveSize: thickness
    property real overhang: 0  // extra transparent window past the bar, reserves nothing
    property bool reserve: true
    property bool yields: false  // make room for other programs, e.g. the on-screen keyboard

    property real insetStart: 0
    property real insetEnd: 0

    readonly property bool vertical: edge === Edges.Left || edge === Edges.Right

    anchors {
        left: edge === Edges.Left || !vertical
        right: edge === Edges.Right || !vertical
        top: edge === Edges.Top || vertical
        bottom: edge === Edges.Bottom || vertical
    }
    exclusionMode: yields ? ExclusionMode.Normal : ExclusionMode.Ignore
    // a yielding bar is put inside all reserved space, so step back out over its own
    readonly property real edgeMargin: yields && reserve ? -reserveSize : 0
    implicitWidth: vertical ? thickness + overhang : 0
    implicitHeight: vertical ? 0 : thickness + overhang

    margins {
        left:   edge === Edges.Left   ? edgeMargin : vertical ? 0 : insetStart
        right:  edge === Edges.Right  ? edgeMargin : vertical ? 0 : insetEnd
        top:    edge === Edges.Top    ? edgeMargin : vertical ? insetStart : 0
        bottom: edge === Edges.Bottom ? edgeMargin : vertical ? insetEnd : 0
    }

    // An invisible window that only reserves the space
    LazyLoader {
        reloadableId: "reserver" // Makes it not have a heart attack when reloading
        active: root.reserve
        PanelWindow {
            anchors {
                left: root.edge === Edges.Left || !root.vertical
                right: root.edge === Edges.Right || !root.vertical
                top: root.edge === Edges.Top || root.vertical
                bottom: root.edge === Edges.Bottom || root.vertical
            }
            exclusiveZone: root.reserveSize
            implicitWidth: root.vertical ? root.thickness : 0
            implicitHeight: root.vertical ? 0 : root.thickness
            color: "transparent"
            mask: Region {}
        }
    }
}
