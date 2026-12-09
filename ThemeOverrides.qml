import QtQuick

QtObject { id: root
    // Rounding
    property var borderRadius  // Bubbles, buttons, popups (px)
    property var smallRadius  // Small buttons (px)
    property var barRound  // Radius of the screen frame corners and the bar curves (px)
    property var capsuleRound  // Capsule rounding, 0 < x <= 0.5 (fraction of width)

    // Borders
    property var borderWidth  // Bubble outline (px)
    property var barBorder  // Bar / popup outline (px)
    property var creamWidth  // Thin inner outline on some bubbles (px)

    Component.onCompleted: Theme.attachOverrides(root)
    Component.onDestruction: Theme.detachOverrides(root)
}
