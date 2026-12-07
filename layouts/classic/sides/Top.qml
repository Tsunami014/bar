import QtQuick
import QtQuick.Layouts
import "../../.."
import "../../../components/"
import "../../../modules/"
import "../../../modules/top/"

TopZones {
    leftZone: [
        Lock { Layout.fillHeight: true; type: Theme.BublDark
            text: run ? "" : ""; runcol: Theme.colPurple },
        TogglCmdBtn { Layout.fillHeight: true; type: Theme.BublDark
            text: run ? "󰛐" : ""; txtSize: 1.5; runcol: Theme.colOrange
            cmd: Cmds.killIdleStart; stopcmd: Cmds.killIdleStop }
    ]
    centreZone: Txt {
        property string title: niri.focusedWindow?.title ?? ""
        property int mxlen: 55
        text: title.length > mxlen ? title.substring(0, mxlen) + "…" : title
        font.bold: false
    }
    rightZone: [
        CmdBtn { Layout.fillHeight: true
            type: Theme.BublDark
            text: run ? "󰆡" : "󰢆"
            runcol: Theme.colYellow
            cmd: Cmds.noAutoRot
        },
        CmdBtn { Layout.fillHeight: true
            type: Theme.BublDark
            text: "󰌌"
            runcol: Theme.colBlue
            cmd: Cmds.popupKbd
        },
        CmdBtn { Layout.fillHeight: true
            type: Theme.BublDark
            text: "󰓾"
            runcol: Theme.colGreen
            cmd: Cmds.touchDebug
        }
    ]
    leftFill:  TopFill { text: ""; cmd: Cmds.left }
    rightFill: TopFill { text: ""; cmd: Cmds.right }
}
