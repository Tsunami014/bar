pragma Singleton
import Quickshell
import "../modules"
import "../modules/base"
import ".."

Singleton { id: root
    component ExeBtn: CmdBtn {
        radius: Theme.borderRadius*1.2
        col: Theme.colIndigo
        col2: Theme.colPurple
        cmd: Cmds.exe
    }

    component LockBtn: Lock { text: run ? "" : ""; runcol: Theme.colPurple }
    component IdleBtn: CmdBtnBase {
        text: run ? "󰛐" : ""; txtSize: 1.5; runcol: Theme.colOrange
        run: Cmds.idle; onPressed: Cmds.toggleIdle()
    }
    component RotBtn: CmdBtnBase {
        text: run ? "󰆡" : "󰢆"; runcol: Theme.colYellow
        run: Cmds.rot; onPressed: Cmds.toggleRot()
    }
    component PopKbdBtn: CmdBtnBase {
        text: "󰌌"; runcol: Theme.colBlue
        run: Cmds.kbd; onPressed: Cmds.toggleKbd()
    }
    component TouchDbgBtn: CmdBtnBase {
        text: "󰓾"; runcol: Theme.colGreen
        run: Cmds.dbg; onPressed: Cmds.toggleDbg()
    }
}
