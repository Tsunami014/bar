import QtQuick
import "../.."
import "../mouse"

Item { id: root
    property Reveal rev: null
    property real insetStart: 0
    property real insetEnd: 0
    readonly property bool full: rev?.pinned === true
    default property list<BotCol> modules

    readonly property var columns: Array.from(modules)
    readonly property real total: columns.reduce((s, c) => s + c.ownW, 0)
    // Centred on the screen, not just on this bar
    readonly property real startX: Theme.align((width - total + insetEnd - insetStart) / 2)
    // Collapsed columns all share the tallest height so their tops line up exactly
    readonly property real baseH: full ? 0 : Math.max(0, ...columns.map(c => c.ownH))

    function adopt() {
        const cs = columns
        cs.forEach((c, i) => {
            c.first = i === 0
            c.last = i === cs.length - 1
            c.full = Qt.binding(() => root.full)
            c.minH = Qt.binding(() => root.baseH)
            c.x0 = Qt.binding(() => i ? cs[i-1].x1 : root.startX)
            c.leftH = Qt.binding(() => i ? cs[i-1].implicitHeight : 0)
            c.rightH = Qt.binding(() => i < cs.length - 1 ? cs[i+1].implicitHeight : 0)
            c.bar = root  // last: this is what lets the window show
        })
    }
    Component.onCompleted: adopt()
}
