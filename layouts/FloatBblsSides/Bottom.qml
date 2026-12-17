import QtQuick
import QtQuick.Layouts
import Quickshell
import "../.."
import "../../components"
import "../../modules"
import "../../modules/bar"
import "../../modules/mouse"

ColumnLayout { id: root
    property Reveal rev

    component Chp: Chip {
        group: "bottom"
        rev: root.rev
        edge: Edges.Left
        txtSize: 1
    }

    component Slidr: SrcSlider {
        live: root.rev.expand
        Layout.fillWidth: false
        implicitWidth: Theme.fontSize*2
        Layout.fillHeight: true
        Layout.preferredHeight: implicitHeight
        Layout.maximumHeight: implicitHeight
        Layout.minimumHeight: Theme.fontSize*4
    }

    Section {
        Layout.fillHeight: true
        Layout.maximumHeight: implicitHeight
        Slidr { src: Brightness; col: Theme.colRed; handlecol: Theme.colOrange }
        Item { Layout.preferredHeight: Theme.barSpacing }
        Slidr { src: Volume; col: Theme.colIndigo; handlecol: Theme.colBlue }
    }

    Item { Layout.fillHeight: true }

    Section {
        Chp { src: Disk; col: Theme.colPurple }
        Chp { src: Weather; col: Theme.colYellow }
    }

    Item { Layout.fillHeight: true }

    Section {
        Btns.LockBtn { Layout.fillWidth: true; txtSize: 1 }
        Btns.IdleBtn { Layout.fillWidth: true; txtSize: 1 }
    }

    Item { Layout.fillHeight: true }

    Section {
        Btns.RotBtn { Layout.fillWidth: true; txtSize: 1 }
        Btns.PopKbdBtn { Layout.fillWidth: true; txtSize: 1 }
        Btns.TouchDbgBtn { Layout.fillWidth: true; txtSize: 1 }
    }
}
