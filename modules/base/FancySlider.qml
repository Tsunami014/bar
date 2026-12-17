import QtQuick
import "../.."

Item { id: root
    property color col: "#FFF"
    property color fillcol: col
    property color handlecol: col

    property int orientation: Qt.Horizontal
    property real from: 0
    property real to: 100
    property real value: 0
    readonly property real position: to > from
        ? Math.max(0, Math.min(1, (value - from) / (to - from))) : 0

    property bool ready: false  // when it flips true, the value is flashed
    property string text: ""  // shown in the handle (when not showing the value)
    readonly property int val: Math.round(Math.max(0, Math.min(100, value)))

    property bool overrideOnDrag: false
    signal dragged(real nval)   // real, so a drag to 100 isn't truncated to 99

    readonly property bool horiz: orientation === Qt.Horizontal
    property int radius: (horiz ? height : width) * Theme.capsuleRound

    property bool handleHovered: false
    readonly property bool dragging: dragArea.pressed
    property bool recentlyChanged: false
    property int changeShowTime: 750
    readonly property bool showValue: handleHovered || dragging || recentlyChanged

    function flashValue() {
        recentlyChanged = true
        changeTimer.restart()
    }
    onValChanged: if (ready) flashValue()
    onReadyChanged: if (ready) flashValue()
    Component.onCompleted: if (ready) flashValue()
    Timer {
        id: changeTimer
        interval: root.changeShowTime
        onTriggered: root.recentlyChanged = false
    }

    implicitWidth: Math.max(bg.implicitWidth, hnd.implicitWidth)
    implicitHeight: Math.max(bg.implicitHeight, hnd.implicitHeight)

    readonly property real handleSize: horiz ? height : width
    readonly property real travel: Math.max(1, (horiz ? width : height) - handleSize)

    Bubble { id: bg
        anchors.fill: parent
        type: Theme.sliderTrackTyp
        col: root.fillcol
        radius: root.radius

        Item { id: clipper
            readonly property real len: root.handleSize / 2 + root.travel * root.position
            width: root.horiz ? len : bg.width
            height: root.horiz ? bg.height : len
            // Vertical fills grow upwards, and also cover the hard shadow below the track
            y: root.horiz ? 0 : bg.height - len + Theme.bubbleShadow
            clip: true
            Bubble {
                width: bg.width
                height: bg.height
                y: -clipper.y  // keep the fill still while the clip window moves
                type: Theme.sliderFillTyp
                col: root.fillcol
                radius: bg.radius
            }
        }
    }

    Bubble { id: hnd
        width: root.handleSize
        height: width
        radius: root.radius
        x: root.horiz ? root.travel * root.position : 0
        y: root.horiz ? 0 : root.travel * (1 - root.position)
        type: Theme.sliderHandleTyp
        col: root.handlecol
        padAmnt: 0
        shadowAmnt: 0.5
        HoverHandler {
            blocking: false
            acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad | PointerDevice.Stylus
            onHoveredChanged: root.handleHovered = hovered
        }
        item: Text {
            text: root.text
            anchors.centerIn: parent
            horizontalAlignment: Text.AlignHCenter
            color: hnd.fg
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSize
            font.bold: true
        }
    }

    MouseArea { id: dragArea
        anchors.fill: parent
        preventStealing: true
        cursorShape: Qt.OpenHandCursor
        property real grabOffset: 0  // where on the handle it was grabbed

        // distance along the bar, measured from the start (left, or bottom)
        function along(m) { return root.horiz ? m.x : root.height - m.y }

        function apply(c) {
            const pos = Math.max(0, Math.min(1, (c - grabOffset - root.handleSize / 2) / root.travel))
            const nval = root.from + pos * (root.to - root.from)
            if (root.overrideOnDrag) root.value = nval
            root.dragged(nval)
        }
        onPressed: m => {
            const c = along(m)
            const centre = root.handleSize / 2 + root.position * root.travel
            const onHandle = Math.abs(c - centre) <= root.handleSize / 2
            grabOffset = onHandle ? c - centre : 0  // grab the handle where it is; else jump to the click
            if (!onHandle) apply(c)
        }
        onPositionChanged: m => apply(along(m))
    }
}
