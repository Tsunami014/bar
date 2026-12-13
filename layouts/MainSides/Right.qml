import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../modules"
import "../../modules/mouse"
import "../../modules/right"

ColumnLayout { id: root
    property Reveal rev: null
    component RS: RightSlider { rev: root.rev }

    Item { Layout.fillHeight: true }
    Item { Layout.fillHeight: true }
    RS { src: Brightness
        slider.col: Theme.colRed
        slider.handlecol: Theme.colOrange
    }
    Item { Layout.fillHeight: true }
    RS { src: Volume
        slider.col: Theme.colIndigo
        slider.handlecol: Theme.colBlue
    }
    Item { Layout.fillHeight: true }
    Item { Layout.fillHeight: true }
}
