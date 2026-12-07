import QtQuick
import Quickshell

Scope {
    CornerBar { corner: Qt.TopLeftCorner }
    CornerBar { corner: Qt.TopRightCorner }
    CornerBar { corner: Qt.BottomLeftCorner }
    CornerBar { corner: Qt.BottomRightCorner }
    Border { edge: Edges.Top }
    Border { edge: Edges.Bottom }
    Border { edge: Edges.Left }
    Border { edge: Edges.Right }
}
