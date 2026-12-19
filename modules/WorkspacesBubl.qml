import QtQuick
import QtQuick.Layouts
import Quickshell
import ".."
import "base"

Bubble { id: root
    property int edge: Edges.Left
    readonly property bool horizontal: edge === Edges.Top || edge === Edges.Bottom
    property int vPad: 3

    Layout.fillWidth: !horizontal
    Layout.fillHeight: horizontal

    type: Theme.BublDarkBordr
    col: Theme.colSecondary
    padAmnt: horizontal ? 0.2 : 0.66
    radius: Theme.borderRadius*1.2
    implicitWidth: ws.implicitWidth + fullBordr*2 + (horizontal ? vPad*2 : 0)
    implicitHeight: horizontal ? 0 : ws.implicitHeight + fullBordr*2 + vPad*2

    item: Workspaces { id: ws; edge: root.edge
        anchors.centerIn: parent
        height: horizontal && parent ? parent.height : implicitHeight
    }
    property alias ws: ws
}
