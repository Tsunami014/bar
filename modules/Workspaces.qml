import QtQuick
import QtQuick.Layouts
import Quickshell
import qs // For Niri
import ".."
import "base"
import "mouse"

GridLayout { id: wrect
    property int edge: Edges.Left
    readonly property bool horizontal: edge === Edges.Top || edge === Edges.Bottom

    property int dotSze: Theme.fontSize*1.25
    property int smlDotSze: Theme.fontSize*0.9
    readonly property real fit: horizontal ? Math.min(1, height / dotSze) : 1

    property var activeType: Theme.BublOutline
    property var inactiveType: Theme.BublFlat

    Layout.fillWidth: !horizontal
    Layout.alignment: Qt.AlignHCenter   // without this it sits on the left
    columns: horizontal ? 1000 : 1
    rowSpacing: 5
    columnSpacing: 5

    function colourForId(id, lighten) {
        const p = Theme.colBackground.length > 0 ? Theme.colBackground : [Theme.colPrimary]
        return Qt.lighter(p[(id >= 0 ? id : 0) % p.length], lighten)
    }

    Repeater {
        model: Niri.workspaces

        Bubble { id: dot
            visible: (Niri.workspaces.count == 1) || (model.index > 1 && model.index < Niri.workspaces.count)

            Layout.preferredWidth: (model.isActive ? wrect.dotSze : wrect.smlDotSze) * wrect.fit
            Layout.preferredHeight: Layout.preferredWidth
            Layout.alignment: wrect.horizontal ? Qt.AlignVCenter : Qt.AlignHCenter

            type: model.isActive ? wrect.activeType : wrect.inactiveType
            padAmnt: 0
            shadowAmnt: model.isActive ? 0.5 : 0.25
            radius: width * Theme.capsuleRound
            col: wrect.colourForId(model.index-2, model.isActive ? 1.1 : 1.2)

            Behavior on Layout.preferredWidth {
                NumberAnimation { duration: Theme.animMs; easing.type: Easing.OutCubic }
            }

            Hit { onPressed: Niri.focusWorkspaceById(model.id) }
        }
    }
}
