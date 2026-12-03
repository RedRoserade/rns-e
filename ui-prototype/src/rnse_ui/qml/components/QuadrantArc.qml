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

    required property real radius
    required property real thickness
    required property real indicatorThickness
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

    readonly property int quadrantHeight: arc.height - (arc.quadrantVerticalSpacing * 2) - (Theme.quadrantChipHeight + Theme.quadrantChipVerticalInset)

    readonly property real arcAngle: Math.asin(arc.quadrantHeight / radius)
    readonly property real arcAngleDegrees: (arcAngle * 180) / Math.PI

    width: radius - (radius * Math.cos(arcAngle)) + thickness

    readonly property bool flipX: corner == Geometry.Corner.TopLeft || corner == Geometry.Corner.BottomLeft
    readonly property bool flipY: corner == Geometry.Corner.BottomRight || corner == Geometry.Corner.BottomLeft

    readonly property real cx: Math.cos(arcAngle) * radius * -1
    readonly property real cy: arc.height

    Shape {
        preferredRendererType: Shape.CurveRenderer

        // The indicator
        ShapePath {

            fillColor: "transparent"
            strokeColor: arc.stateTheme.quadrantArcStroke

            Behavior on strokeColor {
                ColorAnimation {
                    duration: Theme.animMs
                }
            }

            strokeWidth: arc.indicatorThickness
            capStyle: ShapePath.RoundCap

            startX: 0
            startY: 0

            PathAngleArc {
                centerX: arc.cx
                centerY: arc.cy

                radiusX: arc.radius + arc.indicatorThickness / 2
                radiusY: arc.radius + arc.indicatorThickness / 2

                startAngle: arc.arcAngleDegrees * -1
                sweepAngle: arc.arcAngleDegrees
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

        transform: [
            Scale {
                xScale: arc.flipX ? -1 : 1
                origin.x: arc.width / 2
                yScale: arc.flipY ? -1 : 1
                origin.y: arc.height / 2
            },
            Translate {
                y: arc.quadrantVerticalSpacing * (arc.flipY ? 1 : -1)
            }
        ]
    }
}
