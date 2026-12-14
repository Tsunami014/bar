pragma Singleton
import Quickshell
import "../modules"
import ".."

Singleton { id: root
    component ExeBtn: CmdBtn {
        radius: Theme.borderRadius*1.2
        col: Theme.colIndigo
        col2: Theme.colPurple
        cmd: Cmds.exe
    }

    component LockBtn: Lock { text: run ? "" : ""; runcol: Theme.colPurple }
    component IdleBtn: TogglCmdBtn {
        text: run ? "󰛐" : ""; txtSize: 1.5; runcol: Theme.colOrange
        cmd: Cmds.killIdleStart; stopcmd: Cmds.killIdleStop }
    component RotBtn: CmdBtn {
        text: run ? "󰆡" : "󰢆"; runcol: Theme.colYellow
        cmd: Cmds.noAutoRot
    }
    component PopKbdBtn: CmdBtn {
        text: "󰌌"; runcol: Theme.colBlue
        cmd: Cmds.popupKbd
    }
    component TouchDbgBtn: CmdBtn {
        text: "󰓾"; runcol: Theme.colGreen
        cmd: Cmds.touchDebug
    }
}
