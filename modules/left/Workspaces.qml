import QtQuick
import QtQuick.Layouts
import Quickshell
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
    radius: width*0.45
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
            model: niri.workspaces

            Bubble { id: dot
                visible: (niri.workspaces.count == 1) || (model.index > 1 && model.index < niri.workspaces.count)

                Layout.preferredWidth: model.isActive ? wrect.dotSze : wrect.smlDotSze
                Layout.preferredHeight: Layout.preferredWidth
                Layout.alignment: Qt.AlignHCenter

                type: model.isActive? Theme.BublOutline : Theme.BublFlat
                padding: 0
                shadowDrop: model.isActive ? 2 : 1
                radius: width / 2
                col: wrect.colourForId(model.index-2, model.isActive ? 1.1 : 1.2)

                Behavior on Layout.preferredWidth {
                    NumberAnimation { duration: 120; easing.type: Easing.OutCubic }
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: niri.focusWorkspaceById(model.id)
                }
            }
        }
    }
}
