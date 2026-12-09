import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../modules"
import "../../modules/right"

ColumnLayout {
    Item { Layout.fillHeight: true }
    Item { Layout.fillHeight: true }
    RightSlider { src: Brightness
        slider.col: Theme.colYellow
        slider.fillcol: Theme.colRed
        slider.handlecol: Theme.colOrange
    }
    Item { Layout.fillHeight: true }
    RightSlider { src: Volume
        slider.col: Theme.colIndigo
        slider.fillcol: Theme.colBlue
        slider.handlecol: Theme.colBlue
    }
    Item { Layout.fillHeight: true }
    Item { Layout.fillHeight: true }
}
