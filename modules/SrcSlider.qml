import QtQuick
import QtQuick.Layouts
import ".."
import "base"

FancySlider { id: root
    property var src
    property bool live: true

    orientation: Qt.Vertical
    Layout.alignment: Qt.AlignHCenter
    Layout.fillWidth: !horiz
    Layout.fillHeight: horiz
    implicitHeight: Theme.barSliderLen + Theme.barBorder*2

    ready: root.src?.ready ?? false
    value: root.src?.value ?? 0
    onDragged: v => root.src?.set(v)
    text: showValue ? val : (root.src?.ico ?? "")

    Timer {
        interval: 300
        repeat: true
        running: root.live && !!root.src?.refresh && root.ready && !root.dragging
        onTriggered: root.src.refresh()
    }
}
