import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import "../.."
import "../base/"

Rectangle { id: root
    property var src
    readonly property Region region: Region { item: root }

    Layout.fillWidth: true
    Layout.alignment: Qt.AlignHCenter
    implicitHeight: Theme.barSliderLen + Theme.barPadding*2 + Theme.barBorder*2
    color: Theme.colBg
    topLeftRadius: Theme.barRound*2
    bottomLeftRadius: Theme.barRound*2
    border.color: Theme.colBorder
    border.width: Theme.barBorder

    Rectangle {
        anchors {
            top: parent.top
            bottom: parent.bottom
            right: parent.right
        }
        color: Theme.colBg
        width: Theme.barBorder
    }

    FancySlider {
        id: fslider
        ready: root.src?.ready ?? false
        value: root.src?.value ?? 0
        onDragged: v => root.src?.set(v)
        text: showValue ? val : (root.src?.ico ?? "")
        col: parent.col
        fillcol: parent.fillcol
        handlecol: parent.handlecol
        orientation: Qt.Vertical
        radius: width/2
        anchors {
            fill: parent
            margins: Theme.barPadding+Theme.barBorder
            rightMargin: 0
        }
    }
    property alias slider: fslider
    Timer {
        interval: 300
        repeat: true
        running: !!root.src?.refresh && fslider.ready && !fslider.dragging
        onTriggered: root.src.refresh()
    }

    Corner {
        anchors {
            bottom: parent.top
            right: parent.right
            bottomMargin: -Theme.barBorder
        }
        rx: 1
        ry: 1
    }
    Corner {
        anchors {
            top: parent.bottom
            right: parent.right
            topMargin: -Theme.barBorder
        }
        rx: 1
    }
}
