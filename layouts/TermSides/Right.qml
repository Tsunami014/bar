import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../modules"
import "../../modules/base"
import "../../modules/left"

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
        col: Theme.colOrange
        MouseOverlay { area: root.area }
    }
    SrcSlider { src: Clock
        col: Theme.colGreen
        MouseOverlay { area: root.area }
    }
    SrcSlider { src: Volume
        col: Theme.colIndigo
        MouseOverlay { area: root.area }
    }
}
