import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../modules"

ColumnLayout { id: root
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
