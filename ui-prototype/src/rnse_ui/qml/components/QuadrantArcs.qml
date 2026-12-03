pragma ComponentBehavior: Bound

import QtQuick

import "../"

Item {

    id: arcs

    anchors.fill: parent

    readonly property int panelHeight: arcs.height - (Theme.barHeight * 2)

    readonly property real arcRadius: (arcs.width - (Theme.panelHorizontalPaddingPx * 2)) / 2
    readonly property real arcAngle: Math.asin(panelHeight / 2 / arcRadius)

    readonly property real quadrantHeight: arcs.height / 2

    QuadrantArc {
        id: topRight

        anchors.top: arcs.top
        anchors.right: arcs.right

        corner: Geometry.Corner.TopRight
        radius: arcs.arcRadius + 5
        thickness: Theme.panelHorizontalPaddingPx - 5
        indicatorThickness: 5

        height: arcs.quadrantHeight
    }

    QuadrantArc {
        id: bottomRight

        anchors.bottom: arcs.bottom
        anchors.right: arcs.right

        radius: arcs.arcRadius + 5
        thickness: Theme.panelHorizontalPaddingPx - 5
        indicatorThickness: 5
        corner: Geometry.Corner.BottomRight

        height: arcs.quadrantHeight
    }

    QuadrantArc {
        id: bottomLeft

        anchors.bottom: arcs.bottom
        anchors.left: arcs.left

        radius: arcs.arcRadius + 5
        thickness: Theme.panelHorizontalPaddingPx - 5
        indicatorThickness: 5
        corner: Geometry.Corner.BottomLeft

        height: arcs.quadrantHeight
    }

    QuadrantArc {
        id: topLeft

        anchors.top: arcs.top
        anchors.left: arcs.left

        corner: Geometry.Corner.TopLeft
        radius: arcs.arcRadius + 5
        thickness: Theme.panelHorizontalPaddingPx - 5
        indicatorThickness: 5

        height: arcs.quadrantHeight
    }
}
