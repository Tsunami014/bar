import QtQuick
import Quickshell
import "FloatSides"
import ".."
import "../components"
import "../modules/bar"
import "../modules/mouse"

Scope { id: root
    ThemeOverrides {
        borderRadius: 25
        smallRadius: 25
        capsuleRound: 0.5
    }

    readonly property real gap: Theme.align(8)   // space between a bubble and the screen edge
    readonly property real inner: Theme.barPadding + Theme.barBorder
    readonly property real leftW: Theme.align(Theme.fontSize*2.2 + inner*2)
    readonly property real rightW: Theme.align(Theme.fontSize*2.5 + inner*2)
    readonly property real peek: Theme.align(Theme.fontSize)  // visible part when contracted

    Bar { id: leftBar
        edge: Edges.Left
        thickness: root.gap + root.leftW
        color: Theme.colTransparent
        mask: Region { item: leftBubble }

        BubbleBar { id: leftBubble
            x: root.gap
            y: root.gap
            width: root.leftW
            height: parent.height - root.gap*2

            Left {
                anchors {
                    fill: parent
                    margins: root.inner
                    topMargin: Theme.barRound/2
                    bottomMargin: Theme.barRound/2
                }
            }
        }
    }

    PeekBar { id: rightBar
        edge: Edges.Right
        panelW: root.rightW
        gap: root.gap
        peek: root.peek

        BubbleBar {
            width: root.rightW
            height: parent.height
            collight: Cmds.anyOn && !rightBar.open ? Theme.colPalette : Theme.colBorder
            clip: true

            Right {
                rev: rightBar.rev
                x: root.inner
                y: root.gap - rightBar.zoneY + Theme.barRound/2
                width: root.rightW - root.inner*2
                height: rightBar.height - root.gap*2 - Theme.barRound
                enabled: rightBar.open
                opacity: rightBar.open ? 1 : 0
                Behavior on opacity { NumberAnimation { duration: Theme.animMs } }
            }
        }
    }
}
