import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../modules"

ColumnLayout { id: root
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
    }
    SrcSlider { src: Clock
        col: Theme.colGreen
        handlecol: Theme.colYellow
    }
    SrcSlider { src: Volume
        col: Theme.colIndigo
        handlecol: Theme.colBlue
    }
}
