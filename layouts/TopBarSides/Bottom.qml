import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../modules"
import "../../modules/mouse"

RowLayout { id: root
    property Reveal rev
    spacing: Theme.barSpacing

    component EndGap: Item { Layout.preferredWidth: Theme.barSpacing }
    component Gap: Item { Layout.preferredWidth: Theme.barSpacing*2 }
    component Slidr: SrcSlider {
        live: root.rev.expand
        orientation: Qt.Horizontal
        Layout.fillWidth: true
        Layout.fillHeight: false
        Layout.preferredHeight: Theme.fontSize*1.8
        Layout.preferredWidth: 0
        Layout.alignment: Qt.AlignVCenter
    }
    EndGap {}

    Btns.LockBtn { Layout.fillWidth: false; Layout.preferredWidth: height }
    Btns.IdleBtn { Layout.fillWidth: false; Layout.preferredWidth: height }

    Gap {}

    Slidr { src: Brightness; col: Theme.colRed; handlecol: Theme.colOrange }
    Gap {}
    Slidr { src: Wifi; col: Theme.colPurple; handlecol: Theme.colIndigo }
    Gap {}
    Slidr { src: Volume; col: Theme.colIndigo; handlecol: Theme.colBlue }

    Gap {}

    Btns.RotBtn { Layout.fillWidth: false; Layout.preferredWidth: height }
    Btns.PopKbdBtn { Layout.fillWidth: false; Layout.preferredWidth: height }
    Btns.TouchDbgBtn { Layout.fillWidth: false; Layout.preferredWidth: height }

    EndGap {}
}
