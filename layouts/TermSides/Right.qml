import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../modules"
import "../../modules/mouse"

ColumnLayout { id: root
    spacing: Theme.barSpacing
    property Reveal rev
    component Slidr: SrcSlider { live: root.rev.expand }

    Slidr { src: Brightness
        col: Theme.colRed
        handlecol: Theme.colOrange
    }
    Slidr { src: Clock
        col: Theme.colGreen
        handlecol: Theme.colYellow
    }
    Slidr { src: Volume
        col: Theme.colIndigo
        handlecol: Theme.colBlue
    }
}
