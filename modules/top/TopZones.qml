import QtQuick
import QtQuick.Layouts
import "../.."

Rectangle {
    color: Theme.colTransparent
    property real insetLeft: 0
    property real insetRight: 0

    property alias leftZone: tleft.data
    property alias centreZone: tcentre.data
    property alias rightZone: tright.data
    property alias leftFill: fillL.data
    property alias rightFill: fillR.data

    readonly property real fillLKeep: fillL.implicitWidth > 0
        ? fillL.implicitWidth + fillL.anchors.leftMargin + fillL.anchors.rightMargin : 0
    readonly property real fillRKeep: fillR.implicitWidth > 0
        ? fillR.implicitWidth + fillR.anchors.leftMargin + fillR.anchors.rightMargin : 0

    readonly property real leftRoom: Math.max(0,
        tcentre.x - tleft.x - fillLKeep - Theme.barSpacing)
    readonly property real centreRoom: Math.max(0, 2 * Math.min(
        width/2 + tcentre.anchors.horizontalCenterOffset - (tleft.x + tleft.width + fillLKeep),
        tright.x - fillRKeep - (width/2 + tcentre.anchors.horizontalCenterOffset)
    ) - Theme.barSpacing*2)

    RowLayout { id: tleft
        anchors {
            left: parent.left; leftMargin: Theme.barSpacing
            top: parent.top; bottom: parent.bottom; bottomMargin: Theme.barPadding/2
        }
        spacing: Theme.barSpacing
    }
    RowLayout { id: tcentre
        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.horizontalCenterOffset: Theme.snap((insetLeft - insetRight) / -2)
        height: parent.height - 6
        spacing: Theme.barSpacing*2
    }
    RowLayout { id: tright
        anchors {
            right: parent.right; rightMargin: Theme.barSpacing
            top: parent.top; bottom: parent.bottom; bottomMargin: Theme.barPadding/2
        }
        spacing: Theme.barSpacing
    }
    TopFillLay { id: fillL; anchors.left: tleft.right; anchors.right: tcentre.left }
    TopFillLay { id: fillR; anchors.left: tcentre.right; anchors.right: tright.left }
}
