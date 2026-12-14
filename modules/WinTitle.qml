import QtQuick
import QtQuick.Layouts
import qs // For Niri

Txt {
    property real maxWidth: 1e6  // pass the room the layout gives it (TopZones.leftRoom / centreRoom)
    text: Niri.focusedWindow?.title ?? ""
    elide: Text.ElideRight
    Layout.maximumWidth: maxWidth
    font.bold: false
}
