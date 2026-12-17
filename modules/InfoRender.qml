import Quickshell
import QtQuick
import QtQuick.Layouts
import ".."

ColumnLayout { id: root
    property var items
    property color col: Theme.colFg
    property var edge: Edges.Left
    property var defalign:
        edge === Edges.Left? Text.AlignLeft :
        edge === Edges.Right? Text.AlignRight :
        Text.AlignHCenter
    spacing: 0

    readonly property QtObject types: QtObject {
        property Component hr: Rectangle {
            readonly property real vMargin: Theme.barSpacing
            readonly property real hMargin: Theme.barSpacing
            height: 3
            radius: height * Theme.capsuleRound
            color: root.col
        }
        property Component section: RowLayout {
            readonly property real vMargin: Theme.barSpacing
            spacing: Theme.barSpacing

            component Line: Rectangle {
                Layout.fillWidth: true
                implicitWidth: Theme.fontSize*2
                implicitHeight: 4
                radius: height * Theme.capsuleRound
                color: root.col
            }

            Line {}
            Txt {
                text: entry.conts ?? ""
                col: root.col
                font.pixelSize: Theme.fontSize*1.2
            }
            Line {}
        }
        property Component sep: Item {
            readonly property real vMargin: Theme.barSpacing/2
        }
        property Component text: Txt {
            col: root.col
            text: entry.conts ?? ""
            font.bold: entry.bold ?? false
            horizontalAlignment: entry.centre ? Text.AlignHCenter : defalign
        }
        property Component double: RowLayout { id: dbl; readonly property var entry: parent.entry
            spacing: Theme.barSpacing

            Txt {
                text: dbl.entry.left ?? ""
                col: root.col
                font.bold: dbl.entry.leftbold ?? false
            }
            Item { Layout.fillWidth: true }
            Txt {
                text: dbl.entry.right ?? ""
                col: root.col
                font.bold: dbl.entry.rightbold ?? true
            }
        }
        property Component swtch: TitleSwitch { readonly property var entry: parent.entry
            readonly property real vMargin: 2
            col: root.col
            title: entry.conts ?? ""
            checked: entry.checked ?? false
            centre: entry.centre ?? true
            onPressed: { if (entry.pressed) entry.pressed() }
        }
        property Component button: Button { readonly property var entry: parent.entry
            readonly property real vMargin: 2
            col: root.col
            type: entry.lit ? Theme.BublFill : Theme.BublDarkBordr
            text: entry.conts ?? ""
            onPressed: { if (entry.pressed) entry.pressed() }
        }
        property Component custom: BoundComponent {
            property color col: root.col
            source: parent.entry.file
        }
    }

    Repeater {
        model: root.items?.length ?? 0
        delegate: Loader {
            required property int index
            readonly property var entry: root.items?.[index]
            sourceComponent: entry ? root.types[entry.type] : null
            Layout.fillWidth: true
            Layout.topMargin: item?.vMargin ?? 0
            Layout.bottomMargin: item?.vMargin ?? 0
            Layout.leftMargin: item?.hMargin ?? 0
            Layout.rightMargin: item?.hMargin ?? 0
        }
    }
}
