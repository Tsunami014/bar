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
