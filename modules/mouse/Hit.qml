import QtQuick

Hover { id: root
    property bool pressing: false
    on: pressing || hovering

    signal pressed(bool touch)

    TapHandler {
        parent: root.parent
        gesturePolicy: TapHandler.WithinBounds
        onPressedChanged: pressing = pressed
        onTapped: (eventPoint) => {
            root.pressed(eventPoint.device.type === PointerDevice.TouchScreen)
            if (rev?.clickOpen) rev.toggleForce()
        }
        onDoubleTapped: (eventPoint) => {
            if (rev && !rev.clickOpen && rev.dblTouchOpen &&
                eventPoint.device.type === PointerDevice.TouchScreen) {
                    rev.toggleForce()
                }
        }
    }
    cursorShape: !rev || rev.clickOpen? Qt.PointingHandCursor : undefined
}
