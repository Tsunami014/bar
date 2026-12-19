import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.SystemTray
import ".."
import "base"
import "mouse"

GridLayout { id: root
    property int edge: Edges.Left
    readonly property bool horizontal: edge === Edges.Top || edge === Edges.Bottom
    property bool delay: true // Whether to delay the popup hover open

    visible: SystemTray.items.values.length > 0

    property Reveal rev: null
    property string group: ""

    columns: horizontal ? 1000 : 1  // 1000 = "never wrap"
    rowSpacing: 5
    columnSpacing: 5

    Layout.fillWidth: !horizontal
    Layout.fillHeight: horizontal
    Layout.alignment: horizontal ? Qt.AlignVCenter : Qt.AlignHCenter

    property var type: Theme.BublOutline
    property real itemPad: 1
    property real attachPad: Theme.barPadding

    Repeater {
        model: SystemTray.items

        Bubble {
            id: b
            Layout.fillWidth: !root.horizontal
            Layout.fillHeight: root.horizontal
            Layout.preferredWidth: root.horizontal ? height : -1  // square, -1 = use the default
            Layout.alignment: root.horizontal ? Qt.AlignVCenter : Qt.AlignHCenter
            type: root.type
            padAmnt: root.itemPad
            col: modelData.status == Status.NeedsAttention ? Theme.colTertiary :
                modelData.status == Status.Active ? Theme.colPrimary : Theme.colSecondary
            Layout.preferredHeight: root.horizontal ? -1 : width
            item: Item {
                anchors.fill: parent
                implicitWidth: Theme.fontSize*1.2
                implicitHeight: Theme.fontSize*1.2
                Image {
                    anchors.fill: parent
                    source: modelData.icon
                    sourceSize: Qt.size(Theme.fontSize*2*Theme.dpr, Theme.fontSize*2*Theme.dpr)
                    fillMode: Image.PreserveAspectFit
                }
            }
            Hit {
                rev: midrev
                onPressed: touch => { if (touch) modelData.activate() }
            }
            WheelHandler { onWheel: e => modelData.scroll(e.angleDelta.y, false) }
            Reveal { id: midrev
                group: root.group
                allowhover: delay? 1 : 2
                link: root.rev
            }
            Loader {
                id: menuLoader
                anchors.fill: parent
                active: modelData.hasMenu && midrev.expand
                sourceComponent: TrayPop { item: modelData; col: b.col; edge: root.edge; rev: midrev; attachPad: root.attachPad }
            }
        }
    }
}
