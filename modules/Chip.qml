import QtQuick
import QtQuick.Layouts
import "base/"
import "left/"
import ".."

Bubble { id: root
    property var src

    // The bubble
    property string ico: src.ico ?? ""
    property string text: ""  // extra line under the icon
    property double txtSize: text ? 1.3 : 1.5
    property var click: src.open ?? null  // run on click, if the component can open something
    type: Theme.BublFill
    col: src.col ?? Theme.colFg
    Layout.fillWidth: true
    Layout.alignment: Qt.AlignHCenter

    // The popup can be built from options
    property var switches: src.switches ?? []   // [{title, on, run}]
    property string info: src.info ?? ""
    property var actions: src.actions ?? []     // [{text, run, lit}]
    property bool infoBold: switches.length === 0 && actions.length === 0
    // or can be entirely custom
    property Component pop

    item: Text {
        anchors.centerIn: parent
        horizontalAlignment: Text.AlignHCenter
        text: root.ico + (root.text ? "\n" + root.text : "")
        color: root.fg
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSize*root.txtSize
        font.bold: true
    }

    Component { id: rows
        ColCols {
            Repeater { model: root.switches.length
                TitleSwitch {
                    required property int index
                    centre: root.switches.length === 1
                    title: root.switches[index].title
                    checked: root.switches[index].on
                    onPressed: root.switches[index].run()
                }
            }
            Txt {
                visible: root.info !== ""
                Layout.fillWidth: true
                font.bold: root.infoBold
                text: root.info
            }
            Repeater { model: root.actions.length
                Button {
                    required property int index
                    Layout.fillWidth: true
                    type: root.actions[index].lit ? Theme.BublFill : Theme.BublDarkBordr
                    text: root.actions[index].text
                    onPressed: root.actions[index].run()
                }
            }
        }
    }

    LeftPopup {
        prioritiseHover: true
        touchdblstick: true
        onExpandChanged: if (expand && root.src.refresh) root.src.refresh()
        Loader {
            sourceComponent: root.pop ?? rows
            onLoaded: if (item.col !== undefined) item.col = Qt.binding(() => root.col)
        }
    }
    ClickArea {
        enabled: root.click !== null
        touch: false
        onPressed: root.click()
    }
}
