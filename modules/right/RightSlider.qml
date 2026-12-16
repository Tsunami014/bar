import QtQuick
import QtQuick.Layouts
import Quickshell
import "../.."
import "../base"
import "../mouse"

Item { id: root
    property var src
    property Reveal rev: null
    property alias slider: fslider
    readonly property real sliderH: Theme.barSliderLen + Theme.barPadding*2 + Theme.barBorder*2

    Layout.fillWidth: true
    implicitHeight: sliderH

    PopupWindow { id: pop
        anchor {
            item: root
            // popup's top right on the strip's inner edge: beside the bar, not on it
            rect { x: 0; y: 0 }
            gravity: Edges.Left | Edges.Bottom
            adjustment: PopupAdjustment.None
        }
        implicitWidth: Theme.align(Theme.fontSize*2 + Theme.barPadding + Theme.barBorder)
        implicitHeight: Theme.align(root.sliderH)
        color: Theme.colTransparent
        property real reveal: root.rev?.expand ? 1 : 0
        Behavior on reveal { NumberAnimation { duration: Theme.animMs; easing.type: Easing.OutCubic } }
        visible: reveal > 0

        Hover { rev: root.rev; on: hovering || fslider.dragging }
        Item { id: frame; anchors.fill: parent }

        Rectangle { id: body
            width: parent.width
            height: parent.height
            x: (1 - pop.reveal) * width
            color: Theme.colBg
            topLeftRadius: Theme.barRound*2
            bottomLeftRadius: Theme.barRound*2
            border.color: Theme.colBorder
            border.width: Theme.barBorder

            Rectangle { // Border hiding
                anchors { top: parent.top; bottom: parent.bottom; right: parent.right }
                color: Theme.colBg
                width: Theme.barBorder
            }
            FancySlider { id: fslider
                ready: root.src?.ready ?? false
                value: root.src?.value ?? 0
                onDragged: v => root.src?.set(v)
                text: showValue ? val : (root.src?.ico ?? "")
                orientation: Qt.Vertical
                anchors {
                    fill: parent
                    margins: Theme.barPadding + Theme.barBorder
                    rightMargin: 0
                }
            }
        }

        CornerPop { at: frame; show: pop.visible; fade: pop.reveal
            px: frame.width; py: Theme.barBorder
            grav: Edges.Left | Edges.Top
            rx: 1; ry: 1 }
        CornerPop { at: frame; show: pop.visible; fade: pop.reveal
            px: frame.width; py: frame.height - Theme.barBorder
            grav: Edges.Left | Edges.Bottom
            rx: 1 }
    }

    Timer {
        interval: 300
        repeat: true
        running: (root.rev?.expand ?? false) && !!root.src?.refresh && fslider.ready && !fslider.dragging
        onTriggered: root.src.refresh()
    }
}
