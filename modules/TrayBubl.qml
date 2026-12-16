import Quickshell.Services.SystemTray
import "base"
import ".."

Bubble { id: trayBubble
    visible: SystemTray.items.values.length > 0
    type: Theme.BublOutline
    col: Theme.colSecondary
    padAmnt: 0.5
    item: Tray { id: tray
        width: parent ? parent.width : 0
        type: Theme.BublFlat
        itemPad: 0
        attachPad: Theme.barPadding + trayBubble.fullBordr
    }
    property alias group: tray.group
}
