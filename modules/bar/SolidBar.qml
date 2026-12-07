import QtQuick
import "../.."

Bar { id: root
    color: Theme.colBg
    property real crossPadding: Theme.barPadding
    property real endPadding: 0
    default property alias content: slot.data

    Item { id: slot
        anchors {
            fill: parent
            leftMargin: root.vertical ? root.crossPadding : root.endPadding
            rightMargin: root.vertical ? root.crossPadding : root.endPadding
            topMargin: root.vertical ? root.endPadding : root.crossPadding
            bottomMargin: root.vertical ? root.endPadding : root.crossPadding
        }
    }
}
