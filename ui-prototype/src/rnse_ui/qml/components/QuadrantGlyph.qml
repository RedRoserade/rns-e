pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Shapes

Shape {
    id: arcGlyph
    required property color fillColor
    preferredRendererType: Shape.CurveRenderer

    ShapePath {
        fillColor: "transparent"
        strokeColor: arcGlyph.fillColor
        strokeWidth: 2
        PathSvg { path: "M2 2 A8 8 0 0 1 10 10" }
    }

}
