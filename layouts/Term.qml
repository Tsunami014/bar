import QtQuick
import Quickshell
import "TermSides"
import ".."
import "../modules/bar"

Scope {
    ThemeOverrides {
        chipBblTyp: Theme.BublDark
        fontSize: 14
        barPadding: Theme.borderRadius
        borderRadius: 2
        smallRadius: 1
        barRound: 4
        capsuleRound: 0.1
    }

    SolidBar { id: bottomBar
        edge: Edges.Bottom
        thickness: Theme.align(Theme.fontSize*2 + Theme.barPadding*2)
        endPadding: Theme.barBaseSze
        Bottom { anchors.fill: parent }
    }
    ExpandBar { id: topBar
        edge: Edges.Top
        area.touchdblstick: true
        area.prioritiseHover: true
        expandedThickness: Theme.align(Theme.fontSize*2.5 + Theme.barPadding*2)
        growPadding: Theme.snap(Theme.barPadding/2)
        expanded: Top {
            anchors.fill: parent
            anchors.leftMargin: Theme.barBaseSze*1.5
            anchors.rightMargin: Theme.barBaseSze*1.5
            area: topBar.area
        }
    }
    After { windows: [bottomBar, topBar]; Scope {
        SolidBar { id: leftBar; edge: Edges.Left }
        ExpandBar { id: rightBar
            edge: Edges.Right
            expandedThickness: Theme.align(Theme.fontSize*1.5 + Theme.barPadding*2)
            growPadding: Theme.snap(Theme.barPadding/2)
            expanded: Right {
                anchors.fill: parent
                anchors.topMargin: Theme.barPadding
                anchors.bottomMargin: Theme.barPadding
                area: rightBar.area
            }
        }
    }}

    ScreenFrame {}
}
