import QtQuick
import Quickshell
import "../.."
import "../base/"

Bar { id: root
    required property var bar

    edge: bar.edge
    thickness: bar.overlayThickness
    reserve: false
    color: Theme.colTransparent

    mask: Region {
        regions: root.bar.area.expand && stage.item ? stage.item.maskRegions : []
    }

    MouseOverlay {
        area: root.bar.overlayHover ? root.bar.area : null
        anchors.fill: parent

        Loader { id: stage
            anchors.fill: parent
            active: root.bar.area.expand
            opacity: root.bar.area.opaque ? 1 : 0
            sourceComponent: root.bar.expanded
        }
    }
}
