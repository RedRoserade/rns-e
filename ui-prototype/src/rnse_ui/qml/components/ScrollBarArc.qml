pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Shapes
import QtQuick.Controls
import "../"

Shape {
    id: scrollBarContent

    required property ScrollBar scrollBar

    readonly property real arcRadius: Geometry.quadrantArcRadius

    Component.onCompleted: {
        scrollBar.visible = false
    }

    readonly property real startY: {
        let value = scrollBar.position * Geometry.contentAreaSafeHeight
        console.log("[scrollBar.startY]", value)
        return value
    }

    readonly property real actualHeight: {
        let value = scrollBar.size * Geometry.contentAreaSafeHeight

        console.log("[scrollBar.actualHeight]", value)

        return value
    }

    readonly property real startAngle: {
        let relativeY = startY - (Geometry.contentAreaSafeHeight / 2)

        let angle = Geometry.toDegrees(
            Math.asin(relativeY / arcRadius)
        )

        console.log("[scrollBar.startAngle]", relativeY, angle)

        return angle
    }

    readonly property real sweepAngle: {
        let angle = Geometry.toDegrees(
            Math.asin(actualHeight / arcRadius)
        )

        return angle
    }


    preferredRendererType: Shape.CurveRenderer

    ShapePath {
        strokeColor: Theme.accentTextOnBackground
        strokeWidth: 2
        capStyle: ShapePath.RoundCap

        fillColor: "transparent"

        PathAngleArc {
            centerX: Geometry.width / 2
            centerY: Geometry.height / 2

            radiusX: scrollBarContent.arcRadius
            radiusY: scrollBarContent.arcRadius

            startAngle: scrollBarContent.startAngle
            sweepAngle: scrollBarContent.sweepAngle
        }
    }
}
