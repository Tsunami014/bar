import QtQuick
import QtQuick.Layouts
import "../.."
import "../mouse"

// A bubble with always-visible content, plus content that slides open while hovered
BubbleBar { id: root
    default property alias always: topCol.data
    property alias hover: moreCol.data

    property bool replace: false  // hover content replaces the always content instead of joining it
    property bool hoverable: true  // false: never opens

    readonly property real pad: Theme.barPadding + Theme.barBorder
    property real padL: pad  // horizontal padding, so the bubble can reach offscreen
    property real padR: pad
    property real splitGap: Theme.barSpacing + 6   // gap between the always and hover content
    property real hoverSpacing: Theme.barSpacing

    property int openMs: Theme.animMs
    property int closeMs: 30  // closing is much faster than opening

    property Reveal rev: Reveal { id: r0
        Component.onCompleted: r0.linger.interval = root.closeMs  // Reveal waits 300ms by default
    }
    readonly property bool open: rev.expand

    // 0 = closed, 1 = open
    property real t: open ? 1 : 0
    Behavior on t {
        NumberAnimation { duration: root.open ? root.openMs : root.closeMs; easing.type: Easing.OutCubic }
    }

    Layout.fillWidth: true
    Layout.preferredHeight: lay.implicitHeight + pad*2

    ColumnLayout { id: lay
        anchors {
            left: parent.left; right: parent.right; top: parent.top
            topMargin: root.pad; leftMargin: root.padL; rightMargin: root.padR
        }
        spacing: 0

        Item {
            Layout.fillWidth: true
            Layout.preferredHeight: topCol.implicitHeight * (root.replace ? 1 - root.t : 1)
            clip: true
            ColumnLayout { id: topCol; width: parent.width; spacing: Theme.barSpacing }
        }
        Item {
            Layout.fillWidth: true
            Layout.preferredHeight: (moreCol.implicitHeight > 0 ? moreCol.implicitHeight + moreCol.y : 0) * root.t
            clip: true
            ColumnLayout { id: moreCol
                y: root.replace ? 0 : root.splitGap
                width: parent.width
                spacing: root.hoverSpacing
            }
        }
    }

    Hit { rev: root.hoverable ? root.rev : null; cursorShape: undefined }
}
