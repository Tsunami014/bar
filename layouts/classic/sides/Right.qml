import "../../.."
import "../../../components"
import "../../../modules"
import "../../../modules/right"

Stack {
    RightSlider { src: Brightness
        slider.col: Theme.colYellow
        slider.fillcol: Theme.colRed
        slider.handlecol: Theme.colOrange
    }
    RightSlider { src: Volume
        slider.col: Theme.colIndigo
        slider.fillcol: Theme.colBlue
        slider.handlecol: Theme.colBlue
    }
}
