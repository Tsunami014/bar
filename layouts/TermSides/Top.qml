import QtQuick
import QtQuick.Layouts
import Quickshell
import qs
import "../.."
import "../../components"
import "../../modules"
import "../../modules/mouse"
import "../../modules/top"

TopZones { id: root
    property Reveal rev
    leftZone: Text {
        property color col: Theme.colFg
        color: col
        property string title: Niri.focusedWindow?.title ?? ""
        property int mxlen: 50
        text: title.length > mxlen ? title.substring(0, mxlen) + "…" : title
        font.pixelSize: Theme.fontSize*1.2
        font.family: Theme.monoFontFamily
    }
    centreZone: Tray { edge: Edges.Top; rev: root.rev; group: "top-tray" }
    rightZone: Workspaces { edge: Edges.Top }
}
