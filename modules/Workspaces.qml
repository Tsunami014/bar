import QtQuick
import QtQuick.Layouts
import Quickshell
import qs // For Niri
import ".."
import "base"

Bubble { id: wrect
    property int edge: Edges.Left
    readonly property bool horizontal: edge === Edges.Top || edge === Edges.Bottom

    Layout.fillWidth: !horizontal
    Layout.fillHeight: horizontal

    property int dotSze: Theme.fontSize*1.25
    property int smlDotSze: Theme.fontSize*0.9
    property int vPad: 3  // extra space at each end, along the bar

    // Across a bar, the dots shrink to fit whatever room the bar has
    readonly property real fit: horizontal
        ? Math.min(1, Math.max(0, height - fullBordr*2) / dotSze)
        : 1

    type: Theme.BublDarkBordr
    col: Theme.colSecondary
    padAmnt: horizontal ? 0.2 : 0.66
    radius: Theme.borderRadius*1.2
    implicitWidth: lay.implicitWidth + fullBordr*2 + (horizontal ? vPad*2 : 0)
    implicitHeight: horizontal ? 0 : lay.implicitHeight + fullBordr*2 + vPad*2

    function colourForId(id, lighten) {
        const p = Theme.colBackground.length > 0 ? Theme.colBackground : [Theme.colPrimary]
        return Qt.lighter(p[(id >= 0 ? id : 0) % p.length], lighten)
    }

    item: GridLayout {
        id: lay
        anchors.centerIn: parent
        columns: wrect.horizontal ? 1000 : 1  // 1000 = "never wrap"
        rowSpacing: 5
        columnSpacing: 5

        Repeater {
            model: Niri.workspaces

            Bubble { id: dot
                visible: (Niri.workspaces.count == 1) || (model.index > 1 && model.index < Niri.workspaces.count)

                Layout.preferredWidth: (model.isActive ? wrect.dotSze : wrect.smlDotSze) * wrect.fit
                Layout.preferredHeight: Layout.preferredWidth
                Layout.alignment: wrect.horizontal ? Qt.AlignVCenter : Qt.AlignHCenter

                type: model.isActive? Theme.BublOutline : Theme.BublFlat
                padAmnt: 0
                shadowAmnt: model.isActive ? 0.5 : 0.25
                radius: width * Theme.capsuleRound
                col: wrect.colourForId(model.index-2, model.isActive ? 1.1 : 1.2)

                Behavior on Layout.preferredWidth {
                    NumberAnimation { duration: 120; easing.type: Easing.OutCubic }
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: Niri.focusWorkspaceById(model.id)
                }
            }
        }
    }
}
