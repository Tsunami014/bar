import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.SystemTray
import ".."
import "base"

GridLayout { id: root
    property int edge: Edges.Left
    property MOBase barArea: null
    readonly property bool horizontal: edge === Edges.Top || edge === Edges.Bottom

    columns: horizontal ? 1000 : 1  // 1000 = "never wrap"
    rowSpacing: 5
    columnSpacing: 5

    Layout.fillWidth: !horizontal
    Layout.fillHeight: horizontal
    Layout.alignment: horizontal ? Qt.AlignVCenter : Qt.AlignHCenter

    property var type: Theme.BublOutline

    Repeater {
        model: SystemTray.items

        Bubble {
            id: b
            Layout.fillWidth: !root.horizontal
            Layout.fillHeight: root.horizontal
            Layout.preferredWidth: root.horizontal ? height : -1  // square, -1 = use the default
            Layout.alignment: root.horizontal ? Qt.AlignVCenter : Qt.AlignHCenter
            type: root.type
            col: modelData.status == Status.NeedsAttention ? Theme.colTertiary :
                modelData.status == Status.Active ? Theme.colPrimary : Theme.colSecondary
            item: Image {
                anchors {
                    left: parent.left
                    right: parent.right
                    top: root.horizontal ? parent.top : undefined
                    bottom: root.horizontal ? parent.bottom : undefined
                }
                source: modelData.icon
                fillMode: Image.PreserveAspectFit
            }
            Loader {
                id: menuLoader
                anchors.fill: parent
                active: modelData.hasMenu
                sourceComponent: TrayPop { edge: root.edge; barArea: root.barArea }
            }
            MouseOverlay {
                anchors.fill: parent
                area: root.barArea
                acceptedButtons: Qt.RightButton
                cursorShape: Qt.PointingHandCursor
                onPressed: mouse => {
                    if (mouse.source === Qt.MouseEventNotSynthesized)
                        modelData.activate()
                }
                onWheel: wheel => modelData.scroll(wheel.angleDelta.y, false)
                TapHandler {
                    onPressedChanged: {
                        var p = menuLoader.item
                        if (!pressed || !p) return
                        if (p.expand) p.forceShut()
                        else p.forcexpand = true
                    }
                }
            }
        }
    }
}
