import QtQuick
import QtQuick.Layouts
import Quickshell
import "../.."
import "../../components"
import "../../modules"
import "../../modules/mouse"
import "../../modules/top"

TopZones { id: root
    property Reveal rev
    leftZone: WinTitle {
        maxWidth: root.leftRoom
        font.pixelSize: Theme.fontSize*1.2
        font.family: Theme.monoFontFamily
    }
    centreZone: Tray { edge: Edges.Top; rev: root.rev; group: "top-tray" }
    rightZone: Workspaces { edge: Edges.Top }
}
