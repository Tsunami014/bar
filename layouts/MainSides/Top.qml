import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../modules"
import "../../modules/top"

TopZones {
    leftZone: [
        Btns.LockBtn { Layout.fillHeight: true },
        Btns.IdleBtn { Layout.fillHeight: true }
    ]
    centreZone: WinTitle {}
    rightZone: [
        Btns.RotBtn { Layout.fillHeight: true },
        Btns.PopKbdBtn { Layout.fillHeight: true },
        Btns.TouchDbgBtn { Layout.fillHeight: true }
    ]
    leftFill:  TopFill { text: ""; cmd: Cmds.left }
    rightFill: TopFill { text: ""; cmd: Cmds.right }
}
