pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Shapes
import QtQuick.Effects
import Rnse

import "../"

Item {
    id: arc

    enum State {
        Disabled = 1,
        Inactive = 2,
        Active = 3
    }

    required property int corner

    readonly property string quadrantState: {
        if (!Ui.corners[arc.corner]) {
            return "disabled";
        }

        if (corner === Ui.activeCorner) {
            return "active";
        }

        return "rest";
    }

    readonly property var stateTheme: Theme.quadrantStates[quadrantState]

    readonly property int quadrantVerticalSpacing: Theme.quadrantChipVerticalInset

    height: Geometry.quadrantHeight
    width: Geometry.quadrantWidth

    readonly property bool isOnRight: arc.corner === Geometry.Corner.BottomRight || arc.corner === Geometry.Corner.TopRight
    readonly property bool isOnTop: arc.corner === Geometry.Corner.TopLeft || arc.corner === Geometry.Corner.TopRight


    readonly property real sweepAngle: Geometry.toDegrees(
        Math.asin(
            (Geometry.quadrantHeight - Geometry.chipHeight - (Geometry.quadrantVerticalSpacing * 2) - Theme.quadrantChipVerticalInset)
            / Geometry.quadrantArcRadius
        )
    )

    readonly property real startAngle: {

        let base = Geometry.toDegrees(
            Math.asin(Geometry.quadrantVerticalSpacing / Geometry.quadrantArcRadius)
        )

        switch (arc.corner) {
            case Geometry.Corner.BottomRight:
                // Default orientation, no offset
                return base
            case Geometry.Corner.BottomLeft:
                // Need to "flip" it over the X axis
                return 180 - base - sweepAngle
            case Geometry.Corner.TopLeft:
                // Directly opposed to the default orientation
                return base + 180
            case Geometry.Corner.TopRight:
                // Need to "flip" it over the Y axis
                return (base * -1) - sweepAngle
        }

        console.log("[Quadrant] Unknown corner", arc.corner)
        return base
    }

    readonly property real cx: arc.isOnRight ? 0 : arc.width
    readonly property real cy: arc.isOnTop ? arc.height : 0

    // Component.onCompleted: {
    //     console.log("[Quadrant]", JSON.stringify({startAngle, sweepAngle, cx, cy, isOnRight, isOnTop, corner}))
    // }

    Shape {
        preferredRendererType: Shape.CurveRenderer

        ShapePath {

            fillColor: "transparent"
            strokeColor: arc.stateTheme.quadrantArcStroke

            Behavior on strokeColor {
                ColorAnimation {
                    duration: Theme.animMs
                }
            }

            strokeWidth: Theme.quadrantArcThickness
            capStyle: ShapePath.RoundCap

            startX: 0
            startY: 0

            PathAngleArc {
                centerX: arc.cx
                centerY: arc.cy

                radiusX: Geometry.quadrantArcRadius
                radiusY: Geometry.quadrantArcRadius

                startAngle: arc.startAngle
                sweepAngle: arc.sweepAngle
            }
        }

        layer.enabled: true
        layer.effect: MultiEffect {
            shadowEnabled: arc.quadrantState == "active"
            shadowColor: arc.stateTheme.quadrantArcStroke
            shadowBlur: 1.0

            shadowHorizontalOffset: 0
            shadowVerticalOffset: 0

            blurMax: 8
        }

        // transform: [
        //     Scale {
        //         xScale: arc.flipX ? -1 : 1
        //         origin.x: arc.width / 2
        //         yScale: arc.flipY ? -1 : 1
        //         origin.y: arc.height / 2
        //     },
        //     Translate {
        //         y: arc.quadrantVerticalSpacing * (arc.flipY ? 1 : -1)
        //     }
        // ]
    }
}
