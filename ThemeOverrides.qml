import QtQuick

QtObject { id: root
    Component.onCompleted: Theme.attachOverrides(root)
    Component.onDestruction: Theme.detachOverrides(root)

    // Font
    property var fontFamily
    property var monoFontFamily  // Monospace font
    property var fontSize

    // Bar
    property var barPadding  // Padding between items and the edge of the bar
    property var barBaseSze  // Size of bar with nothing in it

    // Rounding
    property var borderRadius  // Bubbles, buttons, popups
    property var smallRadius  // Small buttons
    property var barRound  // Radius of the screen frame corners and the bar curves
    property var capsuleRound  // Capsule rounding, 0 < x <= 0.5 (fraction of width)

    // Borders
    property var borderWidth  // Bubble outline
    property var barBorder  // Bar / popup outline

    // Bubbles
    property var creamWidth  // Thin inner outline on some bubbles
    property var bubblePad  // The padding around the outside of bubbles
    property var bubbleShadow  // The size of the extra drop shadow on some bubbles

    // Bubble type overrides
    property var bublBarTyp
    property var chipBblTyp  // Chips, Theme bubble
    property var cmdBtnTyp  // Command buttons
    property var sliderTrackTyp
    property var sliderFillTyp
    property var sliderHandleTyp

    // Misc
    property var popupGap
}
