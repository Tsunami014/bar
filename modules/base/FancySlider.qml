import QtQuick
import QtQuick.Controls
import Quickshell.Io
import "../.."

Slider {
    id: slider
    property color col: "#FFF"
    property color fillcol: col
    property color handlecol: col

    property bool ready: false
    property Process change: null

    property string text: ""
    property int _rawval: Math.round(slider.value)
    property int val: Math.max(0, Math.min(100, _rawval))

    readonly property bool horiz: orientation === Qt.Horizontal
    property int radius: (horiz ? height : width) * Theme.capsuleRound

    property bool handleHovered: false
    readonly property bool dragging: dragArea.pressed
    property bool recentlyChanged: false
    property int changeShowTime: 750
    readonly property bool showValue: handleHovered || dragging || recentlyChanged

    signal dragged(int nval)
    property bool overrideOnDrag: false

    function flashValue() {
        recentlyChanged = true
        changeTimer.restart()
    }
    onValChanged: {
        if (!ready) return
        flashValue()
    }
    onReadyChanged: if (ready) flashValue()
    Component.onCompleted: if (ready) flashValue()
    Timer {
        id: changeTimer
        interval: slider.changeShowTime
        onTriggered: slider.recentlyChanged = false
    }

    from: 0
    to: 100

    background: Bubble {
        id: bg
        type: Theme.BublDarkBordr
        col: slider.col
        padAmnt: 0
        shadowAmnt: 0.5
        radius: slider.radius

        Rectangle {
            // Fill reaches the handle's centre, so it lines up across the whole travel
            width: slider.horiz
                ? slider.handle.width / 2 + (bg.width - slider.handle.width) * slider.position
                : bg.width
            height: slider.horiz
                ? bg.height
                : slider.handle.height / 2 + (bg.height - slider.handle.height) * slider.position
            // fills from the left (horizontal) or from the bottom (vertical)
            anchors.left: slider.horiz ? parent.left : undefined
            anchors.bottom: slider.horiz ? undefined : parent.bottom
            color: Theme.colTransparent
            clip: true
            // Filled portion
            Bubble {
                width: bg.width
                height: bg.height
                anchors.left: slider.horiz ? parent.left : undefined
                anchors.bottom: slider.horiz ? undefined : parent.bottom
                type: Theme.BublFill
                col: slider.fillcol
                padAmnt: 0
                shadowAmnt: 0
                radius: bg.radius
            }
        }
    }

    handle: Bubble { id: hnd
        width: slider.horiz ? parent.height : parent.width
        radius: slider.radius
        height: width
        // Handle travels the full track: start edge at 0, end edge at 100
        anchors.left: slider.horiz ? parent.left : undefined
        anchors.bottom: slider.horiz ? undefined : parent.bottom
        anchors.leftMargin: slider.horiz ? (parent.width - width) * slider.position : 0
        anchors.bottomMargin: slider.horiz ? 0 : (parent.height - height) * slider.position
        type: Theme.BublFill
        col: slider.handlecol
        padAmnt: 0
        shadowAmnt: 0.5
        HoverHandler {
            blocking: false
            acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad | PointerDevice.Stylus
            onHoveredChanged: slider.handleHovered = hovered
        }
        item: Text {
            text: slider.text
            anchors.centerIn: parent
            horizontalAlignment: Text.AlignHCenter
            color: hnd.fg
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSize
            font.bold: true
        }
    }
    // Custom drag handler
    MouseArea {
        id: dragArea
        anchors.fill: parent
        preventStealing: true
        property real grabOffset: 0

        // handle centre sits hh/2 .. length-hh/2
        readonly property real hh: slider.horiz ? slider.handle.width : slider.handle.height
        readonly property real length: slider.horiz ? slider.width : slider.height
        readonly property real travel: Math.max(1, length - hh)

        function along(mouse) { return slider.horiz ? mouse.x : slider.height - mouse.y }

        function apply(c) {
            const pos = Math.max(0, Math.min(1, (c - grabOffset - hh / 2) / travel))
            const nval = slider.from + pos * (slider.to - slider.from)
            if (overrideOnDrag) slider.value = nval
            slider.dragged(nval)
            slider.moved()
        }
        onPressed: mouse => {
            const h = slider.handle
            const c = along(mouse)
            const start = slider.horiz ? h.x : h.y
            const onHandle = slider.horiz
                ? mouse.x >= start && mouse.x <= start + h.width
                : mouse.y >= start && mouse.y <= start + h.height
            grabOffset = onHandle ? c - (hh / 2 + slider.position * travel) : 0
            if (!onHandle) apply(c)
        }
        onPositionChanged: mouse => { if (pressed) apply(along(mouse)) }
    }
}
