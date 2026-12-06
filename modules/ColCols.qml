import QtQuick
import QtQuick.Layouts
import ".."

ColumnLayout { id: root
    spacing: 8
    property color col: Theme.colFg

    function share() {
        for (const c of children)
            if (c.col !== undefined) c.col = Qt.binding(() => root.col)
    }
    Component.onCompleted: share()
    onChildrenChanged: share()
}
