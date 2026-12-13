import QtQuick
import QtQuick.Shapes
import "../.."

Shape { id: root
    property real leftH: 0  // Neighbours' heights
    property real rightH: 0
    property real rad: Theme.borderRadius

    readonly property bool leftStep: leftH < height - 0.01
    readonly property bool rightStep: rightH < height - 0.01
    readonly property string outline: build()

    preferredRendererType: Shape.CurveRenderer
    antialiasing: true

    function build() {
        const b = Theme.barBorder
        const h = b/2
        const R = rad - h
        let d = `M 0 ${h}`
        if (leftStep) {
            const y = leftH > 0 ? height - leftH + b : height
            const r = Math.min(R, y - h)
            d = `M ${h} ${y} L ${h} ${h + r} A ${r} ${r} 0 0 1 ${h + r} ${h}`
        }
        if (rightStep) {
            const y = rightH > 0 ? height - rightH + b : height
            const r = Math.min(R, y - h)
            d += ` L ${width - h - r} ${h} A ${r} ${r} 0 0 1 ${width - h} ${h + r} L ${width - h} ${y}`
        } else {
            d += ` L ${width} ${h}`
        }
        return d
    }

    ShapePath {
        fillColor: Theme.colTransparent  // The column's own rectangle is the fill
        strokeColor: Theme.colBorder
        strokeWidth: Theme.barBorder
        joinStyle: ShapePath.MiterJoin
        capStyle: ShapePath.FlatCap
        PathSvg { path: root.outline }
    }
}
