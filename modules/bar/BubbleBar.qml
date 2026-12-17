import QtQuick
import "../.."

Rectangle { id: root
    property var type: Theme.bublBarTyp
    // Everything marked CHNG is theme-dependent. Remember to also update Bubble.qml

    property color coldark: Theme.colBg
    Behavior on coldark { ColorAnimation { duration: Theme.animMs } }
    property color collight: Theme.colBorder
    Behavior on collight { ColorAnimation { duration: Theme.animMs } }

    property real shadowAmnt: 1
    property real padAmnt: 1

    readonly property real activeCreamWid: cream.active? Theme.creamWidth : 0
    readonly property real fullBordr: Theme.bubblePad*padAmnt + Theme.borderWidth + activeCreamWid

    // CHNG
    property bool invert:
        type === Theme.BublDarkBordr ||
        type === Theme.BublDark ||
        type === Theme.BublOutline ||
        type === Theme.BublFlatDark

    implicitWidth: content.childrenRect.width + fullBordr*2
    implicitHeight: content.childrenRect.height + fullBordr*2

    radius: Theme.barRound

    color: invert? coldark : collight
    property color fg: invert? collight : coldark

    // Hard shadow
    Loader {
        z: -1
        // CHNG
        active:
            type !== Theme.BublFlat &&
            type !== Theme.BublFlatDark &&
            type !== Theme.BublFlatBorder &&
            shadowAmnt != 0
        sourceComponent: Rectangle {
            y: Theme.bubbleShadow*shadowAmnt
            width: root.width
            height: root.height
            radius: root.radius*0.9
            color: root.fg
        }
    }
    border.color: fg
    border.width: type === Theme.BublFlat? 0 : Theme.barBorder

    // Thin cream border
    Loader {
        id: cream
        // CHNG
        active: root.type === Theme.BublDarkBordr || root.type === Theme.BublFill
        sourceComponent: Rectangle {
            x: Theme.borderWidth
            y: Theme.borderWidth
            width: root.width - Theme.borderWidth*2
            height: root.height - Theme.borderWidth*2
            radius: Math.max(0, root.radius - Theme.borderWidth)
            color: Theme.colTransparent
            border.color: root.invert? Qt.rgba(
                (root.collight.r + root.coldark.r)/2,
                (root.collight.g + root.coldark.g)/2,
                (root.collight.b + root.coldark.b)/2,
                (root.collight.a + root.coldark.a)/2
            ) : Qt.lighter(root.collight, Theme.lighten*1.1)

            border.width: Theme.creamWidth
        }
    }

    property Item item
    Item {
        id: content
        anchors.fill: parent
        anchors.margins: root.fullBordr

        Component.onCompleted: {
            if (root.item) {
                root.item.parent = content
            }
        }
    }
}
