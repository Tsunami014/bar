import QtQuick
import QtQuick.Layouts
import Quickshell
import "../.."
import "../../components"
import "../../modules"
import "../../modules/mouse"
import "../../modules/top"

RowLayout { id: root
    spacing: Theme.barSpacing
    property Reveal rev

    WinTitle {
        Layout.fillWidth: true
        Layout.preferredWidth: 0
        font.pixelSize: Theme.fontSize*1.2
        font.family: Theme.monoFontFamily
    }
    Tray { edge: Edges.Top; rev: root.rev }
    Item { Layout.preferredWidth: Theme.barSpacing*4 }
    WorkspacesBubl { edge: Edges.Top }
    HackLine { Layout.preferredWidth: 0 }
}
