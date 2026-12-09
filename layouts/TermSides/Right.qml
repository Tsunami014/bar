import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../modules"
import "../../modules/base"

ColumnLayout { id: root
    property MOBase area
    anchors {
        left: parent.left; right: parent.right
        top: top.bottom; bottom: bottom.top
        topMargin: Theme.barSpacing
        bottomMargin: Theme.barSpacing
    }
    spacing: Theme.barSpacing

    SrcSlider { src: Brightness
        col: Theme.colRed
        handlecol: Theme.colOrange
        MouseOverlay { area: root.area }
    }
    SrcSlider { src: Clock
        col: Theme.colGreen
        handlecol: Theme.colYellow
        MouseOverlay { area: root.area }
    }
    SrcSlider { src: Volume
        col: Theme.colIndigo
        handlecol: Theme.colBlue
        MouseOverlay { area: root.area }
    }
}
