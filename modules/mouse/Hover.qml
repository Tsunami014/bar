import QtQuick

Item { id: root
    z: 999
    anchors.fill: parent

    property Reveal rev: null
    property bool hovering: false

    property bool on: hovering
    property Reveal counted: null // The Reveal that's holding the count
    function sync() {
        const want = on ? rev : null
        if (want === counted) return
        if (counted) counted.counts -= 1
        counted = want
        if (want) want.counts += 1
    }
    onOnChanged: sync()
    onRevChanged: sync()
    Component.onDestruction: if (counted) { counted.counts -= 1 }

    property var cursorShape: undefined
    HoverHandler {
        parent: root.parent
        cursorShape: root.cursorShape
        // Not including touch
        acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad | PointerDevice.Stylus
        onHoveredChanged: {
            if (!rev) { hovering = hovered; return }
            if (rev.allowhover == 0) return;
            if (rev.expand || rev.allowhover == 2) {
                hoverTimer.stop()
                hovering = hovered
            } else {
                if (hovered) {
                    if (!hoverTimer.running) hoverTimer.start()
                } else {
                    hoverTimer.stop()
                    hovering = false
                }
            }
        }
    }
    Connections {
        target: root.Window.window
        function onVisibleChanged() {
            if (!root.Window.window.visible) {
                root.hovering = false
                hoverTimer.stop()
            }
        }
    }
    Timer { id: hoverTimer
        interval: 500
        repeat: false
        onTriggered: { root.hovering = true }
    }
}
