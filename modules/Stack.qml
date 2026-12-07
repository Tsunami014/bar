import QtQuick
import QtQuick.Layouts
import ".."

Item { id: root
    anchors.fill: parent
    default property alias childr: col.data

    readonly property var contents: Array.from(col.children)
    readonly property var maskRegions: contents.map(c => c.region)

    property real unit: Math.max(0, height - contents.reduce((sum, c) => sum + c.implicitHeight, 0)) / (contents.length + 3)

    ColumnLayout { id: col
        anchors {
            top: parent.top
            topMargin: Theme.snap(root.unit * 2)
            left: parent.left
            right: parent.right
        }
        spacing: Theme.snap(root.unit)
    }
}
