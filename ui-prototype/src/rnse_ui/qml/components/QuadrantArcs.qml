pragma ComponentBehavior: Bound

import QtQuick

import "../"

Item {

    id: arcs

    anchors.fill: parent

    QuadrantArc {
        anchors.top: arcs.top
        anchors.right: arcs.right

        corner: Geometry.Corner.TopRight
    }

    QuadrantArc {
        anchors.bottom: arcs.bottom
        anchors.right: arcs.right

        corner: Geometry.Corner.BottomRight
    }

    QuadrantArc {
        anchors.bottom: arcs.bottom
        anchors.left: arcs.left

        corner: Geometry.Corner.BottomLeft
    }

    QuadrantArc {
        anchors.top: arcs.top
        anchors.left: arcs.left

        corner: Geometry.Corner.TopLeft
    }
}
