import QtQuick
import Quickshell
import "MainSides"
import ".."
import "../modules/bar"

Scope {
    SolidBar { id: leftBar
        edge: Edges.Left
        thickness: Theme.align(Theme.fontSize*2.5 + Theme.barPadding*2)
        endPadding: Theme.snap(Theme.barBaseSze*1.5)
        Left { anchors.fill: parent }
    }
    ExpandBar { id: rightBar
        edge: Edges.Right
        yields: true
        expanded: Right { rev: rightBar.rev }
    }
    ExpandBar { id: topBar
        edge: Edges.Top
        insetStart: leftBar.thickness
        rev.allowhover: 0
        expandedThickness: Theme.align(Theme.fontSize*1.5 + Theme.barPadding*2)
        growPadding: Theme.snap(Theme.barPadding/2)
        expanded: Top {
            anchors.fill: parent
            insetStart: topBar.insetStart
        }
    }
    ExpandBar { id: bottomBar
        edge: Edges.Bottom
        insetStart: leftBar.thickness
        expanded: Bottom {
            rev: bottomBar.rev
            insetStart: bottomBar.insetStart
        }
    }

    ScreenFrame {}
}
