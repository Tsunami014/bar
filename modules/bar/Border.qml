import QtQuick
import "../.."

Bar { id: root
    thickness: Theme.barBorder
    reserve: false
    yields: true
    insetStart: Theme.barRound
    insetEnd: Theme.barRound
    color: Theme.colBorder
}
