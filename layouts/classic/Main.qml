import Quickshell
import "bars"

Scope {
    RightBar { id: rightBar }
    LeftBar { id: leftBar }
    BotBar { insetLeft: leftBar.exclusiveZone; insetRight: rightBar.exclusiveZone }
    TopBar { insetLeft: leftBar.exclusiveZone; insetRight: rightBar.exclusiveZone }

    // The frame
    CornerBar { anchors { top: true; left: true } }
    CornerBar { anchors { top: true; right: true } rx: 1 }
    CornerBar { anchors { bottom: true; left: true } ry: 1 }
    CornerBar { anchors { bottom: true; right: true } rx: 1; ry: 1 }
    BarBorderHoriz { anchors.top: true }
    BarBorderHoriz { anchors.bottom: true }
    BarBorderVert { anchors.left: true }
    BarBorderVert { anchors.right: true }
}
