import QtQuick
import QtQuick.Layouts
import QtQuick.Window
import Quickshell
import Quickshell.Wayland
import ".."
import "base"

Bubble { id: root
    col: Theme.colPalette
    type: Theme.chipBblTyp

    property bool ico: false // Icon (False) or label (True)
    property double txtSize: 0.6
    property double popTxtSize: 0.8
    readonly property int popFontSize: Math.round(Theme.fontSize * popTxtSize)

    item: Text {
        anchors.centerIn: parent
        horizontalAlignment: Text.AlignHCenter

        text: root.ico? "󰏘" : Theme.paletteName
        color: root.fg
        font.family: Theme.fontFamily
        font.pixelSize: Math.round(Theme.fontSize * root.txtSize)
        font.bold: true
    }

    readonly property int optionHeight: Math.round(Theme.fontSize * 1.8 * popTxtSize)
    readonly property int popPad: Theme.barBorder + 3  // border, then a small gap
    readonly property real popRadius: Math.min(Theme.borderRadius, optionHeight/2 + popPad)
    readonly property real optRadius: Math.max(Theme.smallRadius, popRadius - popPad)
    readonly property int popHeight: hits.height + popPad * 2

    property int edge: Edges.Left
    readonly property bool vertical: edge === Edges.Left || edge === Edges.Right  // the bar runs up/down

    readonly property real popOff: Theme.popupGap > 0 ? Theme.barPadding + Theme.barBorder + Theme.popupGap : 0

    property int hoverIndex: -1
    property real popTop: 0
    property real popLeft: 0
    property real popWidth: 0

    TextMetrics { id: metrics
        font.family: Theme.fontFamily
        font.pixelSize: root.popFontSize
        font.bold: true
    }

    function updatePopTop() {
        var wp = root.mapToItem(null, 0, 0)
        if (vertical) {
            var top = root.height / 2 - popHeight / 2
            if (root.Window.height > 0) {
                top = Math.min(top, root.Window.height - wp.y - popHeight)
                top = Math.max(top, -wp.y)
            }
            popTop = top
            popLeft = edge === Edges.Left ? root.width : 0  // on the right the window grows leftwards from here
        } else {
            var widest = 0
            for (var i = 0; i < Theme.palettes.length; i++) {
                metrics.text = Theme.palettes[i].name
                widest = Math.max(widest, metrics.advanceWidth)
            }
            popWidth = Math.ceil(widest) + 16 + popPad * 2  // 16 is the padding in each option
            var left = root.width / 2 - popWidth / 2
            if (root.Window.width > 0) {
                left = Math.min(left, root.Window.width - wp.x - popWidth)
                left = Math.max(left, -wp.x)
            }
            popLeft = left
            popTop = edge === Edges.Top ? root.height : -popHeight
        }
    }

    // Invisible column (as mouse tracking only works on the window first clicked on, not the popup)
    Column {
        id: hits
        x: root.edge === Edges.Left ? root.width + root.popOff + root.popPad
         : root.edge === Edges.Right ? -root.popOff - root.popPad - 2  // 2 is the width of each item
         : root.popLeft + root.popPad
        y: root.popTop + root.popPad
        opacity: 0
        Repeater {
            model: Theme.palettes.length
            delegate: Item {
                required property int index
                readonly property int optIndex: index
                width: 2
                height: root.optionHeight
            }
        }
    }

    function indexAt(mx, my) {
        var p = ma.mapToItem(hits, mx, my)
        if (root.edge === Edges.Left && p.x < 0) return -1
        if (root.edge === Edges.Right && p.x > hits.width) return -1
        var it = hits.childAt(1, p.y)
        return it ? it.optIndex : -1
    }

    MouseArea {
        id: ma
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        cursorShape: Qt.PointingHandCursor
        preventStealing: true

        property bool armed: false
        readonly property bool open: armed && pressed && (pressedButtons & Qt.LeftButton)

        onPressed: mouse => {
            root.updatePopTop()
            armed = (mouse.button === Qt.LeftButton)
            root.hoverIndex = (mouse.button === Qt.LeftButton) ? root.indexAt(mouse.x, mouse.y) : -1
        }
        onPositionChanged: mouse => {
            if (open) root.hoverIndex = root.indexAt(mouse.x, mouse.y)
        }
        onReleased: mouse => {
            if (mouse.button === Qt.LeftButton && root.hoverIndex >= 0)
                Theme.setPalette(root.hoverIndex)
            root.hoverIndex = -1
            armed = false
        }
        onClicked: mouse => {
            if (mouse.button === Qt.RightButton) Theme.resetPalette()
        }
        onCanceled: { root.hoverIndex = -1; armed = false }
        onOpenChanged: if (!open) root.hoverIndex = -1
    }

    Loader {
        active: ma.open
        sourceComponent: PopupWindow {
            anchor {
                item: root
                edges: Edges.Top | Edges.Left
                gravity: root.edge === Edges.Right ? Edges.Bottom | Edges.Left   // right bar: ends at the point's x, grows left
                       : root.edge === Edges.Bottom ? Edges.Top | Edges.Right    // bottom bar: ends at the point's y, grows up
                       : Edges.Bottom | Edges.Right
                adjustment: PopupAdjustment.None
                rect {
                    x: root.edge === Edges.Left ? root.width + root.popOff
                     : root.edge === Edges.Right ? -root.popOff : root.popLeft
                    y: root.vertical ? root.popTop : root.edge === Edges.Top ? root.height : 0
                    width: 1
                    height: 1
                }
            }
            implicitWidth: Math.max(1, list.implicitWidth + root.popPad * 2)
            implicitHeight: root.popHeight
            visible: true
            color: Theme.colTransparent
            // Purely visual
            mask: Region {}

            Rectangle {
                anchors.fill: parent
                radius: root.popRadius
                color: Theme.colBg
                border.color: Theme.colBorder
                border.width: Theme.barBorder

                // implicitWidth = widest option
                ColumnLayout {
                    id: list
                    anchors.centerIn: parent
                    spacing: 0
                    Repeater {
                        model: Theme.palettes.length
                        delegate: Rectangle {
                            id: opt
                            required property int index
                            readonly property bool hovered: root.hoverIndex === index
                            readonly property bool selected: Theme.paletteIndex === index
                            readonly property color optCol: Theme.palettes[index].button

                            Layout.fillWidth: true
                            Layout.preferredHeight: root.optionHeight
                            implicitWidth: label.implicitWidth + 16
                            radius: root.optRadius
                            color: hovered ? optCol : selected ? Qt.rgba(optCol.r, optCol.g, optCol.b, 0.25) : "transparent"
                            border.width: hovered || selected ? Theme.borderWidth : 0
                            border.color: hovered ? Qt.darker(optCol, Theme.lighten*2) : optCol

                            Text {
                                id: label
                                anchors.centerIn: parent
                                text: Theme.palettes[opt.index].name
                                // color: opt.optCol
                                color: opt.hovered? Theme.colBg : opt.optCol
                                font.family: Theme.fontFamily
                                font.pixelSize: root.popFontSize
                                font.bold: true
                            }
                        }
                    }
                }
            }
        }
    }
}
