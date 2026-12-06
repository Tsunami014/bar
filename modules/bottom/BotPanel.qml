import QtQuick
import QtQuick.Layouts
import "../.."
import "../base/"

Item { id: root
    property bool full: false
    property MOBase area: null
    default property alias modules: row.data

    readonly property var columns: Array.from(row.children)
    readonly property var maskRegions: columns.map(c => c.region)
    // collapsed columns all share the tallest height so their tops line up exactly
    readonly property real baseH: full ? 0 : Math.max(0, ...columns.map(c => c.ownH))

    implicitWidth: row.implicitWidth
    implicitHeight: row.implicitHeight

    function adopt() {
        const cs = columns
        cs.forEach((c, i) => {
            c.first = i === 0
            c.last = i === cs.length - 1
            c.area = Qt.binding(() => root.area)
            c.full = Qt.binding(() => root.full)
            c.minH = Qt.binding(() => root.baseH)
        })
    }
    Component.onCompleted: adopt()

    BotOutline { columns: root.columns; width: row.width; height: row.height }
    RowLayout { id: row; spacing: 0; onChildrenChanged: root.adopt() }
}
