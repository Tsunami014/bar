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

    SolidBar { id: leftBar
        edge: Edges.Left
        insetStart: topBar.thickness
        insetEnd: bottomBar.thickness
    }
    ExpandBar { id: rightBar
        edge: Edges.Right
        expandedThickness: Theme.align(Theme.fontSize*2 + Theme.barPadding*2)
        growPadding: Theme.snap(Theme.barPadding/2)
        expanded: Right {
            rev: rightBar.rev
            anchors.fill: parent
            anchors.topMargin: Theme.barPadding
            anchors.bottomMargin: Theme.barPadding
        }
    }
    ExpandBar { id: topBar
        edge: Edges.Top
        rev.pinned: true // Start open
        expandedThickness: Theme.align(Theme.fontSize*2.5 + Theme.barPadding*2)
        growPadding: Theme.snap(Theme.barPadding/2)
        expanded: Top {
            anchors.fill: parent
            anchors.leftMargin: Theme.barSpacing + leftBar.thickness
            anchors.rightMargin: Theme.barSpacing + rightBar.thickness
            rev: topBar.rev
        }
    }
    SolidBar { id: bottomBar
        edge: Edges.Bottom
        thickness: Theme.align(Theme.fontSize*2 + Theme.barPadding*2)
        endPadding: Theme.barBaseSze
        Bottom { anchors.fill: parent }
    }

    ScreenFrame {}
}
