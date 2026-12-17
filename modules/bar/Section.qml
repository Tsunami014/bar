import QtQuick
import QtQuick.Layouts
import "../.."

// One floating bar that holds a column of bubbles
BubbleBar { id: root
    default property alias content: lay.data
    readonly property real pad: Theme.barPadding + Theme.barBorder

    Layout.fillWidth: true
    implicitHeight: lay.implicitHeight + pad*2

    ColumnLayout { id: lay
        anchors { fill: parent; margins: root.pad }
        spacing: Theme.barSpacing
    }
}
