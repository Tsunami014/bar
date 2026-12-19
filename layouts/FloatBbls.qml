import QtQuick
import Quickshell
import "FloatBblsSides"
import ".."
import "../modules/bar"

Scope { id: root
    ThemeOverrides {
        fontSize: 18
        borderRadius: 25
        smallRadius: 25
        capsuleRound: 0.5
        chipBblTyp: Theme.BublFlatBorder
        cmdBtnTyp: Theme.BublFlatBorder
        popupGap: 8
        sliderTrackTyp: Theme.BublDark
        sliderFillTyp: Theme.BublFlat
        sliderHandleTyp: Theme.BublFlatBorder
        bublBarTyp: Theme.BublDarkBordr
    }

    Bar { id: rightBar
        edge: Edges.Right
        thickness: mainArea.visibleW
        color: Theme.colTransparent
        mask: Region { item: mainArea }

        Right { id: mainArea
            y: Theme.barSpacing
            height: parent.height - Theme.barSpacing*2
        }
    }
}
