import QtQuick
import QtQuick.Layouts
import Quickshell
import "base"
import ".."

Bubble { id: root
    property var src
    property var info: src.info ?? []

    property int edge: Edges.Left
    readonly property bool horizontal: edge === Edges.Top || edge === Edges.Bottom

    // The bubble
    property string ico: src.ico ?? ""
    property string text: ""  // extra line under the icon
    property double txtSize: horizontal ? 1.2 : text ? 1.3 : 1.5
    property var click: src.open ?? null  // run on click, if the component can open something
    type: Theme.chipBblTyp
    col: src.col ?? Theme.colFg
    Layout.fillWidth: !horizontal
    Layout.fillHeight: horizontal
    Layout.alignment: horizontal ? Qt.AlignVCenter : Qt.AlignHCenter

    item: Text {
        anchors.centerIn: parent
        horizontalAlignment: Text.AlignHCenter
        text: root.ico ? (
            root.text ? root.ico + (root.horizontal ? "  " : "\n") + root.text
            : root.ico
        ) : root.text
        color: root.fg
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSize*root.txtSize
        font.bold: true
    }

    EdgePopup { id: pop
        edge: root.edge
        prioritiseHover: true
        touchdblstick: true
        InfoRender { col: root.col; items: root.info }
    }
    ClickArea {
        enabled: root.click !== null
        touch: false
        onPressed: root.click()
    }
}
