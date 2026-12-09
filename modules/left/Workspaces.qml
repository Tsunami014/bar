import QtQuick
import QtQuick.Layouts
import Quickshell
import qs // For Niri
import "../.."
import "../base/"

Bubble { id: wrect
    Layout.fillWidth: true
    property int dotSze: Theme.fontSize*1.25
    property int smlDotSze: Theme.fontSize*0.9
    property int vPad: 3

    type: Theme.BublDarkBordr
    col: Theme.colSecondary
    padding: 3
    radius: Theme.borderRadius*1.2
    implicitHeight: lay.implicitHeight + fullBordr*2 + vPad*2

    function colourForId(id, lighten) {
        const p = Theme.colBackground.length > 0 ? Theme.colBackground : [Theme.colPrimary]
        return Qt.lighter(p[(id >= 0 ? id : 0) % p.length], lighten)
    }

    item: ColumnLayout {
        id: lay
        anchors.centerIn: parent
        spacing: 5

        Repeater {
            model: Niri.workspaces

            Bubble { id: dot
                visible: (Niri.workspaces.count == 1) || (model.index > 1 && model.index < Niri.workspaces.count)

                Layout.preferredWidth: model.isActive ? wrect.dotSze : wrect.smlDotSze
                Layout.preferredHeight: Layout.preferredWidth
                Layout.alignment: Qt.AlignHCenter

                type: model.isActive? Theme.BublOutline : Theme.BublFlat
                padding: 0
                shadowDrop: model.isActive ? 2 : 1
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
