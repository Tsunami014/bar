import QtQuick
import Quickshell
import "../.."
import "../mouse"

// A thin bar that opens on hover or click, showing `expanded`.
// Tune how it opens through `rev` (allowhover, clickOpen, ...).
//
// Two ways to show the content:
//  - grow:   set expandedThickness > 0. The bar itself grows while open and
//            `expanded` only exists while it is open.
//  - popups: (default) `expanded` exists for the bar's whole life and brings
//            its own PopupWindows, anchored to items inside it. The popups
//            decide for themselves when to show, usually from `rev.expand`.
Bar { id: root
    color: Theme.colTransparent

    property Reveal rev: Reveal {}
    property Component expanded
    property real collapsedThickness: Theme.barBaseSze
    property real expandedThickness: 0  // > 0: grow mode, the bar grows to this while open
    property real growPadding: 0        // grow mode: space around the content, across the bar
    property bool round: false

    overhang: grows ? expandedThickness - thickness : 0
    Behavior on thickness { NumberAnimation { duration: Theme.animMs; easing.type: Easing.OutCubic } }

    readonly property bool grows: expandedThickness > 0

    thickness: grows && rev.expand ? expandedThickness : collapsedThickness

    // only the strip takes input, the rest of the window (e.g. the overhang) lets it through
    mask: Region { item: strip }

    Rectangle { id: strip
        color: Theme.colBg
        clip: root.grows
        implicitWidth: root.thickness
        implicitHeight: root.thickness
        radius: root.round? (root.vertical? width/2 : height/2) : 0
        anchors {
            left: root.edge === Edges.Left || !root.vertical ? parent.left : undefined
            right: root.edge === Edges.Right || !root.vertical ? parent.right : undefined
            top: root.edge === Edges.Top || root.vertical ? parent.top : undefined
            bottom: root.edge === Edges.Bottom || root.vertical ? parent.bottom : undefined
        }

        Hit { rev: root.rev; cursorShape: undefined }

        Loader {
            active: !root.grows || root.rev.expand || root.thickness > root.collapsedThickness
            sourceComponent: root.expanded
            width: root.grows && root.vertical ? root.expandedThickness - root.growPadding*2 : parent.width
            height: root.grows && !root.vertical ? root.expandedThickness - root.growPadding*2 : parent.height
            x: !root.vertical ? 0 : root.edge === Edges.Left ? parent.width - width - root.growPadding : root.growPadding
            y: root.vertical ? 0 : root.edge === Edges.Top ? parent.height - height - root.growPadding : root.growPadding
        }
    }
    property alias strip: strip
}
