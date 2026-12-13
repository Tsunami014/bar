import QtQuick
import "base"
import "mouse"
import ".."

Bubble { id: root
    property string text: ""
    property double txtSize: 1
    property bool bold: false

    padAmnt: 0.5

    item: Text {
        anchors.centerIn: parent
        text: root.text
        color: root.fg
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSize*root.txtSize
        font.bold: root.bold
    }

    signal pressed()
    Hit { onPressed: root.pressed() }
}
