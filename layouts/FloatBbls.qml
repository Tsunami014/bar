import QtQuick
import Quickshell
import "FloatBblsSides"
import ".."
import "../modules/bar"
import "../modules/mouse"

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

    readonly property real gap: Theme.align(8)
    readonly property real inner: Theme.barPadding + Theme.barBorder
    readonly property real mainW: Theme.align(Theme.fontSize*2 + inner*2)
    readonly property real popW: Theme.align(Theme.fontSize*2 + inner*2)
    readonly property real peek: Theme.align(Theme.fontSize)

    // Main bar, on the right
    Bar { id: mainBar
        edge: Edges.Right
        thickness: root.gap + root.mainW
        color: Theme.colTransparent
        mask: Region { item: mainArea }

        Right { id: mainArea
            width: root.mainW
            height: parent.height - root.gap*2
            y: root.gap
            spacing: root.gap
        }
    }

    // Popup bar, on the left
    Reveal { id: popRev }
    Bar { id: popBar
        edge: Edges.Left
        thickness: root.peek
        overhang: root.popW + root.gap - root.peek
        yields: true
        color: Theme.colTransparent
        mask: Region { item: zone }

        Item { id: zone
            readonly property bool open: popRev.expand
            readonly property real fillerY: Theme.snap(popBar.height/3)

            y: open ? root.gap : fillerY
            width: open ? root.popW + root.gap : root.peek
            height: open ? popBar.height - root.gap*2 : Theme.snap(popBar.height/3)

            Hit { rev: popRev; cursorShape: undefined }

            // Shown while closed
            BubbleBar {
                x: zone.open ? -width : root.peek - width
                y: zone.fillerY - zone.y
                width: root.popW
                height: Theme.snap(popBar.height/3)
                Behavior on x { NumberAnimation { duration: Theme.animMs; easing.type: Easing.OutCubic } }
            }

            Left {
                rev: popRev
                x: zone.open ? root.gap : -width
                Behavior on x { NumberAnimation { duration: Theme.animMs; easing.type: Easing.OutCubic } }
                y: root.gap - zone.y
                width: root.popW
                height: popBar.height - root.gap*2
                spacing: root.gap
                enabled: zone.open
            }
        }
    }
}
