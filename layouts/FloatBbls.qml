import QtQuick
import Quickshell
import "FloatBblsSides"
import ".."
import "../components"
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

    Bar { id: rightBar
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

    PeekBar { id: leftBar
        edge: Edges.Left
        panelW: root.popW
        gap: root.gap
        peek: root.peek

        // Shown while closed
        BubbleBar {
            x: leftBar.open ? -width : root.peek - width
            y: leftBar.third - parent.y
            collight: Cmds.anyOn ? Theme.colPalette : Theme.colBorder
            width: root.popW
            height: leftBar.third
            Behavior on x { NumberAnimation { duration: Theme.animMs; easing.type: Easing.OutCubic } }
        }

        Left {
            rev: leftBar.rev
            x: leftBar.open ? root.gap : -width
            Behavior on x { NumberAnimation { duration: Theme.animMs; easing.type: Easing.OutCubic } }
            y: root.gap - parent.y
            width: root.popW
            height: leftBar.height - root.gap*2
            spacing: root.gap
            enabled: leftBar.open
        }
    }

    Border {
        edge: Edges.Bottom
        yields: false // For more accuracy
        insetStart: botBar.insetStart + botBar.thickness/2
        insetEnd: botBar.insetEnd + botBar.thickness/2
        margins.bottom: botBar.thickness
    }
    ExpandBar { id: botBar
        edge: Edges.Bottom
        round: true
        insetStart: leftBar.thickness
        insetEnd: rightBar.thickness
        expanded: Bottom {
            rev: botBar.rev
            insetStart: botBar.insetStart
            insetEnd: botBar.insetEnd
        }
    }
}
