import QtQuick
import Quickshell
import "TermSides"
import ".."
import "../modules/bar"

Scope {
    ThemeOverrides {
        borderRadius: 2
        smallRadius: 1
        barRound: 4
        capsuleRound: 0.1
    }

    ExpandBar { id: rightBar
        edge: Edges.Right
        overhang: Theme.barRound
        overlayThickness: Theme.fontSize*2 + Theme.barPadding + Theme.barBorder
        expanded: Right {}
    }
    SolidBar { id: leftBar
        edge: Edges.Left
        thickness: Theme.align(Theme.fontSize*2.5 + Theme.barPadding*2)
        endPadding: Theme.snap(Theme.barBaseSze*1.5)
        Left { anchors.fill: parent; color: Theme.colBg }
    }
    After { windows: [rightBar, leftBar]; Scope {
        ExpandBar { id: bottomBar
            edge: Edges.Bottom
            insetStart: leftBar.exclusiveZone
            insetEnd: rightBar.exclusiveZone
            area.prioritiseHover: true
            area.touchDelay: 3000
            overlayThickness: Screen.desktopAvailableHeight / 2
            keepOverlay: true
            overlayHover: false  // its columns handle hovering themselves
            expanded: Bottom {
                area: bottomBar.area
                insetStart: bottomBar.insetStart
                insetEnd: bottomBar.insetEnd
            }
        }
        ExpandBar { id: topBar
            edge: Edges.Top
            insetStart: leftBar.exclusiveZone
            insetEnd: rightBar.exclusiveZone
            area.allowhover: 0
            expandedThickness: Theme.align(Theme.fontSize*1.5 + Theme.barPadding*2)
            growPadding: Theme.snap(Theme.barPadding/2)
            expanded: Top {
                anchors.fill: parent
                insetLeft: topBar.insetStart
                insetRight: topBar.insetEnd
                color: Theme.colBg
            }
        }
    }}

    ScreenFrame {}
}
