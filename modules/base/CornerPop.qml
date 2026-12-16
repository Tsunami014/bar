import QtQuick
import Quickshell
import "../.."

PopupWindow { id: root
    property Item at
    property real px: 0
    property real py: 0
    property int grav: Edges.Left | Edges.Top
    property int rx: 0
    property int ry: 0
    property bool show: false // Set by whoever uses it, instead of visible
    property real fade: 1

    // A visible popup isn't re-placed when only its anchor point moves, so when
    // px/py change it is closed and reopened once they have stopped changing.
    property bool settled: true
    onPxChanged: unsettle()
    onPyChanged: unsettle()
    function unsettle() { settled = false; settle.restart() }
    Timer { id: settle; interval: 100; onTriggered: root.settled = true }

    visible: show && settled

    anchor {
        item: root.at
        rect { x: root.px; y: root.py }
        gravity: root.grav
        adjustment: PopupAdjustment.None
    }
    implicitWidth: Theme.barRound
    implicitHeight: Theme.barRound
    color: Theme.colTransparent
    mask: Region {} // Pass-through

    Corner { anchors.fill: parent; rx: root.rx; ry: root.ry; opacity: root.fade }
}
