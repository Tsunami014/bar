import QtQuick
import Quickshell
import "FloatSides"
import ".."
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

    Reveal { id: rightRev }
    Bar { id: rightBar
        edge: Edges.Right
        thickness: root.peek
        overhang: root.rightW + root.gap - root.peek
        yields: true
        color: Theme.colTransparent
        mask: Region { item: zone }

        Item { id: zone
            readonly property bool open: rightRev.expand

            x: open ? 0 : parent.width - root.peek
            y: open ? root.gap : Theme.snap(parent.height/3)
            width: parent.width - x
            height: open ? parent.height - root.gap*2 : Theme.snap(parent.height/3)

            Behavior on x { NumberAnimation { duration: Theme.animMs; easing.type: Easing.OutCubic } }
            Behavior on y { NumberAnimation { duration: Theme.animMs; easing.type: Easing.OutCubic } }
            Behavior on height { NumberAnimation { duration: Theme.animMs; easing.type: Easing.OutCubic } }

            Hit { rev: rightRev; cursorShape: undefined }

            BubbleBar {
                width: root.rightW
                height: parent.height
                clip: true

                Right { id: rightContent
                    rev: rightRev
                    x: root.inner
                    y: root.gap - zone.y + Theme.barRound/2
                    width: root.rightW - root.inner*2
                    height: rightBar.height - root.gap*2 - Theme.barRound
                    enabled: zone.open
                    opacity: zone.open ? 1 : 0
                    Behavior on opacity { NumberAnimation { duration: Theme.animMs } }
                }
            }
        }
    }
}
