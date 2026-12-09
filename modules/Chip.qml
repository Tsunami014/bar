import QtQuick
import QtQuick.Layouts
import "base/"
import "left/"
import ".."

Bubble { id: root
    property var src
    property var info: src.info ?? []

    // The bubble
    property string ico: src.ico ?? ""
    property string text: ""  // extra line under the icon
    property double txtSize: text ? 1.3 : 1.5
    property var click: src.open ?? null  // run on click, if the component can open something
    type: Theme.BublFill
    col: src.col ?? Theme.colFg
    Layout.fillWidth: true
    Layout.alignment: Qt.AlignHCenter

    item: Text {
        anchors.centerIn: parent
        horizontalAlignment: Text.AlignHCenter
        text: root.ico + (root.text ? "\n" + root.text : "")
        color: root.fg
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSize*root.txtSize
        font.bold: true
    }

    LeftPopup { id: pop
        prioritiseHover: true
        touchdblstick: true
        onExpandChanged: if (expand && root.src.refresh) root.src.refresh()
        InfoRender { col: root.col; items: root.info }
    }
    ClickArea {
        enabled: root.click !== null
        touch: false
        onPressed: root.click()
    }
}
