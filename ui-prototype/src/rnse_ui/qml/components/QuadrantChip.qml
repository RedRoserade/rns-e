pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Shapes
import Rnse

import "../"

Rectangle {
    id: chip

    required property int corner

    readonly property string _labelText: Ui.corners[chip.corner]

    readonly property string _glyphPosition:
        chip.corner === Geometry.Corner.TopRight || chip.corner === Geometry.Corner.BottomRight
            ? "right"
            : "left";

    readonly property string _chipState: {
        if (!Ui.corners[chip.corner]) {
            return "disabled";
        }

        if (corner === Ui.activeCorner) {
            return "active";
        }

        return "rest";
    }

    visible: _chipState !== "disabled"

    readonly property var _stateTheme: Theme.chipStates[chip._chipState]

    readonly property color _glyphColor: _stateTheme.glyphColor

    readonly property color _fillColor: _stateTheme.backgroundColor
    readonly property color _borderColor: _stateTheme.borderColor

    readonly property color _labelColor: _stateTheme.labelColor

    readonly property int _glyphAngle: {
        switch (chip.corner) {
            case Geometry.Corner.TopLeft:
                return -90;
            case Geometry.Corner.TopRight:
                return 0;
            case Geometry.Corner.BottomRight:
                return 90;
            case Geometry.Corner.BottomLeft:
                return 180;
        }

        console.log("[QuadrantChip] Invalid corner", chip.corner);
        return 0;
    }

        height: Geometry.chipHeight
        implicitWidth: chipContents.implicitWidth

        radius: 12
        border.width: 1

        color: chip._fillColor
        border.color: chip._borderColor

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
            layoutDirection: chip._glyphPosition === "left" ? Qt.LeftToRight : Qt.RightToLeft

            Shape {
                width: 12
                height: 12

                anchors.verticalCenter: chipContents.verticalCenter
                preferredRendererType: Shape.CurveRenderer

                rotation: chip._glyphAngle

                ShapePath {
                    fillColor: "transparent"
                    strokeColor: chip._glyphColor
                    strokeWidth: 2
                    PathSvg { path: "M2 2 A8 8 0 0 1 10 10" }
                }

            }

            Text {
                id: chipLabel


                text: chip._labelText
                color: chip._labelColor

                font.family: Theme.fontFamily
                font.pixelSize: Theme.quadrantLabelFontSize

                anchors.verticalCenter: chipContents.verticalCenter
            }
        }
    }
