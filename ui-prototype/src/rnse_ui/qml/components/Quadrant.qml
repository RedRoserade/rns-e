import QtQuick
import QtQuick.Shapes
import QtQuick.Effects
import QtQuick.Controls

import "../"

Item {
    id: half

    enum State {
        Disabled = 1,
        Inactive = 2,
        Active = 3
    }

    enum Corner {
        TopLeft = 0,
        TopRight = 1,
        BottomLeft = 2,
        BottomRight = 3
    }

    required property real radius
    required property real thickness
    required property real indicatorThickness
    required property int corner

    function quadrantState(corner) {
        if (!ui.corners[corner]) {
            return Quadrant.State.Disabled;
        }

        if (corner === ui.activeCorner) {
            return Quadrant.State.Active;
        }

        return Quadrant.State.Inactive;
    }

    readonly property int state: quadrantState(half.corner)

    readonly property int quadrantVerticalSpacing: Theme.quadrantChipVerticalInset

    readonly property int quadrantHeight: half.height - (half.quadrantVerticalSpacing * 2) - (Theme.quadrantChipHeight + Theme.quadrantChipVerticalInset)

    readonly property real angle: Math.asin(half.quadrantHeight / radius)
    readonly property real angleDegrees: (angle * 180) / Math.PI

    width: radius - (radius * Math.cos(angle)) + thickness

    readonly property bool flipX: corner == Quadrant.Corner.TopLeft || corner == Quadrant.Corner.BottomLeft
    readonly property bool flipY: corner == Quadrant.Corner.BottomRight || corner == Quadrant.Corner.BottomLeft

    readonly property real cx: Math.cos(angle) * radius * -1
    readonly property real cy: half.height

    readonly property color indicatorColor: state == Quadrant.State.Active ? Theme.accent : state == Quadrant.State.Inactive ? Theme.accentDim : Theme.disabled

    Shape {
        id: indicator
        preferredRendererType: Shape.CurveRenderer

        // The indicator
        ShapePath {

            fillColor: "transparent"
            strokeColor: half.indicatorColor

            Behavior on strokeColor {
                ColorAnimation {
                    duration: Theme.animMs
                }
            }

            strokeWidth: half.indicatorThickness
            capStyle: ShapePath.RoundCap

            startX: 0
            startY: 0

            PathAngleArc {
                centerX: half.cx
                centerY: half.cy

                radiusX: half.radius + half.indicatorThickness / 2
                radiusY: half.radius + half.indicatorThickness / 2

                startAngle: half.angleDegrees * -1
                sweepAngle: half.angleDegrees
            }
        }

        layer.enabled: true
        layer.effect: MultiEffect {
            shadowEnabled: half.state == Quadrant.State.Active
            shadowColor: Theme.accent
            shadowBlur: 1.0

            shadowHorizontalOffset: 0
            shadowVerticalOffset: 0

            blurMax: 8
        }

        transform: [
            Scale {
                xScale: half.flipX ? -1 : 1
                origin.x: half.width / 2
                yScale: half.flipY ? -1 : 1
                origin.y: half.height / 2
            },
            Translate {
                y: half.quadrantVerticalSpacing * (half.flipY ? 1 : -1)
            }
        ]
    }

    Label {
        id: label

        // Hide the chip if there is no associated corner function
        visible: !!ui.corners[half.corner]

        // Properly anchor the label to the associated
        anchors.top: half.flipY ? undefined : half.top
        anchors.topMargin: half.flipY ? undefined : Theme.quadrantChipVerticalInset

        anchors.bottom: half.flipY ? half.bottom : undefined
        anchors.bottomMargin: half.flipY ? Theme.quadrantChipVerticalInset : undefined

        anchors.right: half.flipX ? undefined : half.right
        anchors.rightMargin: half.flipX ? undefined : Theme.quadrantChipHorizontalInset

        anchors.left: half.flipX ? half.left : undefined
        anchors.leftMargin: half.flipX ? Theme.quadrantChipHorizontalInset : undefined

        leftPadding: Theme.quadrantChipHorizontalPadding
        rightPadding: Theme.quadrantChipHorizontalPadding

        height: Theme.quadrantChipHeight
        verticalAlignment: Text.AlignVCenter

        text: ui.corners[half.corner]
        color: half.state == Quadrant.State.Active ? "black" : Theme.quadrantChipLabel

        font.pixelSize: Theme.quadrantLabelFontSize

        background: Rectangle {

            radius: 12
            border.width: 1

            color: half.state == Quadrant.State.Active ? Theme.accent : Theme.quadrantChipBackground
            border.color: half.state == Quadrant.State.Active ? Theme.accent : Theme.quadrantChipBorder
        }
    }
}
