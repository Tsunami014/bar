import QtQuick
import QtQuick.Layouts
import Quickshell.Services.SystemTray
import "../.."
import "../base/"

ColumnLayout { id: root
    Layout.fillWidth: true
    Layout.alignment: Qt.AlignHCenter

    property var type: Theme.BublOutline

    Repeater {
        model: SystemTray.items

        Bubble {
            id: b
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignHCenter
            type: root.type
            col: modelData.status == Status.NeedsAttention ? Theme.colTertiary :
                modelData.status == Status.Active ? Theme.colPrimary : Theme.colSecondary
            item: Image {
                anchors { left: parent.left; right: parent.right }
                source: modelData.icon
                fillMode: Image.PreserveAspectFit
            }
            Loader {
                id: menuLoader
                anchors.fill: parent
                active: modelData.hasMenu
                sourceComponent: TrayPop {}
            }
            MouseOverlay {
                anchors.fill: parent
                area: menuLoader.item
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
