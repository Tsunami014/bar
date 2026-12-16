import QtQuick
import QtQuick.Layouts
import Quickshell // Edges
import "../.."
import "../../components"
import "../../modules"
import "../../modules/mouse"

ColumnLayout { id: root
    spacing: Theme.barSpacing
    property Reveal rev

    component Slidr: SrcSlider {
        live: root.rev.expand
        Layout.fillWidth: false
        implicitWidth: Theme.fontSize*2
        Layout.fillHeight: true
        Layout.preferredHeight: implicitHeight
        Layout.maximumHeight: implicitHeight
        Layout.minimumHeight: Theme.fontSize*4
    }

    Btns.LockBtn { Layout.fillWidth: true }
    Btns.IdleBtn { Layout.fillWidth: true }
    Chip { src: Disk; col: Theme.colPurple
        rev: root.rev
        edge: Edges.Right
        txtSize: 1.1
    }

    Item { Layout.fillHeight: true }

    Slidr {
        src: Brightness
        col: Theme.colRed
        handlecol: Theme.colOrange
    }

    Item { Layout.fillHeight: true }

    Slidr {
        src: Volume
        col: Theme.colIndigo
        handlecol: Theme.colBlue
    }

    Item { Layout.fillHeight: true }

    Btns.RotBtn { Layout.fillWidth: true }
    Btns.PopKbdBtn { Layout.fillWidth: true }
    Btns.TouchDbgBtn { Layout.fillWidth: true }
}
