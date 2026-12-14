import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../modules"
import "../../modules/base"

ColumnLayout {
    spacing: Theme.barSpacing

    Btns.ExeBtn {
        type: Theme.BublFill
        Layout.fillWidth: true
        implicitHeight: width
    }
    Chip { src: Clock; col: Theme.colOrange
        text: Clock.format("hh\nmm")
    }
    Chip { src: Wifi; col: Theme.colPurple }
    Chip { src: BlueTth; col: Theme.colIndigo }

    Item { Layout.fillHeight: true }

    Tray {}

    Item { Layout.fillHeight: true }

    Workspaces {}
    Chip { src: Battery }
    ThemeButton {
        Layout.fillWidth: true
    }
}
