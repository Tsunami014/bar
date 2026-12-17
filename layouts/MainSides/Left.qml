import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../modules"
import "../../modules/base"

ColumnLayout {
    spacing: Theme.barSpacing
    property string grpref: "left-"

    Btns.ExeBtn {
        type: Theme.BublFill
        Layout.fillWidth: true
        implicitHeight: width
    }
    component ChipA: Chip { group: grpref+"a" }
    ChipA { src: Clock; col: Theme.colOrange
        text: Clock.format("hh\nmm")
    }
    ChipA { src: Wifi; col: Theme.colPurple }
    ChipA { src: BlueTth; col: Theme.colIndigo }

    Item { Layout.fillHeight: true }
    Tray {}
    Item { Layout.fillHeight: true }

    component ChipB: Chip { group: grpref+"b" }
    WorkspacesBubl {}
    ChipB { src: Battery }
    ThemeButton {
        Layout.fillWidth: true
    }
}
