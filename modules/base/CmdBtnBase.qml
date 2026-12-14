import QtQuick
import "../.."
import ".."

Button {
    property color runcol: Theme.colRed
    property bool run
    type: Theme.cmdBtnTyp
    col: run ? runcol : Theme.colFg
    radius: Theme.smallRadius
    txtSize: 1.5
}
