import QtQuick
import Quickshell
import "TopBarSides"
import ".."
import "../modules/bar"

Scope {
    ThemeOverrides {
        chipBblTyp: Theme.BublDark
        fontSize: 14
        bubblePad: 2
        barPadding: 6
        borderRadius: 8
        smallRadius: 8
        barRound: 12
        capsuleRound: 0.3
    }
    component FullBordr: Border {
        insetStart: 0; insetEnd: 0
    }

    FullBordr { edge: Edges.Top }
    SolidBar {
        edge: Edges.Top
        thickness: Theme.align(Theme.fontSize*2 + Theme.barPadding*2 + Theme.bubbleShadow)
        endPadding: Theme.barPadding
        Top { anchors.fill: parent }
    }

    FullBordr {
        edge: Edges.Bottom
        yields: false // So the position updates
        margins.bottom: botBar.thickness-1
    }
    ExpandBar { id: botBar
        edge: Edges.Bottom
        reserveSize: collapsedThickness  // open over windows, don't push them
        expandedThickness: Theme.align(Theme.fontSize*2.5 + Theme.barPadding*2)
        growPadding: Theme.snap(Theme.barPadding/2)
        expanded: Bottom { rev: botBar.rev }
    }
}
