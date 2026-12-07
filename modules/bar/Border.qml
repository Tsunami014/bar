import QtQuick
import "../.."

Bar { id: root
    thickness: Theme.barBorder
    reserve: false
    color: Theme.colBorder

    margins {
        left: root.vertical ? 0 : Theme.barRound
        right: root.vertical ? 0 : Theme.barRound
        top: root.vertical ? Theme.barRound : 0
        bottom: root.vertical ? Theme.barRound : 0
    }
}
