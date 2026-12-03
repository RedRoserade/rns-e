pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Shapes
import QtQuick.Effects
import QtQuick.Controls
import Rnse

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

    readonly property string quadrantState: {
        if (!Ui.corners[half.corner]) {
            return "disabled";
        }

        if (corner === Ui.activeCorner) {
            return "active";
        }

        return "rest";
    }

    readonly property var stateTheme: Theme.quadrantStates[quadrantState]

    readonly property int quadrantVerticalSpacing: Theme.quadrantChipVerticalInset

    readonly property int quadrantHeight: half.height - (half.quadrantVerticalSpacing * 2) - (Theme.quadrantChipHeight + Theme.quadrantChipVerticalInset)

    readonly property real arcAngle: Math.asin(half.quadrantHeight / radius)
    readonly property real arcAngleDegrees: (arcAngle * 180) / Math.PI

    width: radius - (radius * Math.cos(arcAngle)) + thickness

    readonly property bool flipX: corner == Quadrant.Corner.TopLeft || corner == Quadrant.Corner.BottomLeft
    readonly property bool flipY: corner == Quadrant.Corner.BottomRight || corner == Quadrant.Corner.BottomLeft

    readonly property int chipGlyphAngle: {
        switch (half.corner) {
            case Quadrant.Corner.TopLeft:
                return -90;
            case Quadrant.Corner.TopRight:
                return 0;
            case Quadrant.Corner.BottomRight:
                return 90;
            case Quadrant.Corner.BottomLeft:
                return 180;
        }

        console.log("[Quadrant] Invalid corner", half.corner);
        return 0;
    }

    readonly property real cx: Math.cos(arcAngle) * radius * -1
    readonly property real cy: half.height

    Shape {
        id: indicator
        preferredRendererType: Shape.CurveRenderer

        // The indicator
        ShapePath {

            fillColor: "transparent"
            strokeColor: half.stateTheme.quadrantArcStroke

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

                startAngle: half.arcAngleDegrees * -1
                sweepAngle: half.arcAngleDegrees
            }
        }

        layer.enabled: true
        layer.effect: MultiEffect {
            shadowEnabled: half.quadrantState == "active"
            shadowColor: half.stateTheme.quadrantArcStroke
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

    Rectangle {
        id: chip

        // Hide the chip if there is no associated corner function
        visible: !!Ui.corners[half.corner]

        // Properly anchor the label to the associated corner
        anchors.top: half.flipY ? undefined : half.top
        anchors.topMargin: half.flipY ? undefined : Theme.quadrantChipVerticalInset

        anchors.bottom: half.flipY ? half.bottom : undefined
        anchors.bottomMargin: half.flipY ? Theme.quadrantChipVerticalInset : undefined

        anchors.right: half.flipX ? undefined : half.right
        anchors.rightMargin: half.flipX ? undefined : Theme.quadrantChipHorizontalInset

        anchors.left: half.flipX ? half.left : undefined
        anchors.leftMargin: half.flipX ? Theme.quadrantChipHorizontalInset : undefined

        implicitWidth: chipContents.implicitWidth
            implicitHeight: chipContents.implicitHeight

        radius: 12
        border.width: 1

        color: half.stateTheme.quadrantChipBackground
        border.color: half.stateTheme.quadrantChipBorder

        Row {
            id: chipContents

            anchors.verticalCenter: chip.verticalCenter

            spacing: 4

            leftPadding: Theme.quadrantChipHorizontalPadding
            rightPadding: Theme.quadrantChipHorizontalPadding

            topPadding: Theme.quadrantChipHorizontalPadding / 2
            bottomPadding: Theme.quadrantChipHorizontalPadding / 2

            anchors.fill: parent

            // Show the glyph after the text in the right corners.
            layoutDirection: half.flipX ? Qt.LeftToRight : Qt.RightToLeft

            QuadrantGlyph {
                width: 12
                height: 12
                fillColor: half.stateTheme.quadrantChipColor
                rotation: half.chipGlyphAngle

                anchors.verticalCenter: chipContents.verticalCenter
            }

            Text {
                id: chipLabel

                text: Ui.corners[half.corner]
                color: half.stateTheme.quadrantChipLabel

                font.pixelSize: Theme.quadrantLabelFontSize

                anchors.verticalCenter: chipContents.verticalCenter
            }
        }


    }
}
