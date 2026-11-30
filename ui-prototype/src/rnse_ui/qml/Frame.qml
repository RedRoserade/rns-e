import QtQuick
import QtQuick.Shapes
import QtQuick.Layouts

import "components/"

// The chrome every RNS-E screen shares (manual p. 27-28):
//
//    TL label          Title            TR label
//   (  ╭──────────────────────────────────╮  )
//   (  │ subtitle                         │  )
//   (  │        screen content            │  )
//  ═(  │                                  │  )═   <- tabs split each arc in two
//   (  │                                  │  )
//   (  ╰──────────────────────────────────╯  )
//    BL label                           BR label
//
// Each arc half belongs to the corner next to it and lights up while that
// corner's submenu is open (p. 18; p. 57 fig. 54).
//
// Children of Frame go inside the panel (see `default property` below).
// All geometry is in real 800x480 pixels.
Item {
    id: frame
    width: 800
    height: 480

    property string title
    property string subtitle
    property var corners: ["", "", "", ""]  // labels TL, TR, BL, BR
    property int activeCorner: -1          // 0..3, or -1

    // --- geometry -----------------------------------------------------------
    // Panel: straight top and bottom edges, sides bowing outwards.
    readonly property int panelTop: Theme.barHeight
    readonly property int panelBottom: frame.height - Theme.barHeight

    readonly property int panelHeight: frame.height - (Theme.barHeight * 2)

    readonly property real arcRadius: (frame.width - (Theme.panelHorizontalPaddingPx * 2)) / 2
    readonly property real arcAngle: Math.asin(panelHeight / 2 / arcRadius)
    readonly property real arcAngleDegrees: (arcAngle * 180) / Math.PI

    // Where the top/bottom line intersect the arc
    readonly property real horizontalArcIntersectionLeft: Theme.panelHorizontalPaddingPx + arcRadius - (arcRadius * Math.cos(arcAngle))
    readonly property real horizontalArcIntersectionRight: frame.width - horizontalArcIntersectionLeft

    readonly property real arcInnerX: Theme.panelHorizontalPaddingPx

    readonly property real midX: frame.width / 2
    readonly property real midY: frame.height / 2

    readonly property real quadrantHeight: frame.height / 2

    // Children of a Frame land in the panel area.
    default property alias content: contentArea.data

    Rectangle {
        anchors.fill: parent
        color: Theme.background
    }

    Quadrant {
        id: topRight

        anchors.top: frame.top
        anchors.right: frame.right

        corner: Quadrant.Corner.TopRight
        radius: frame.arcRadius + 5
        thickness: Theme.panelHorizontalPaddingPx - 5
        indicatorThickness: 5

        height: frame.quadrantHeight
    }

    Quadrant {
        id: bottomRight

        anchors.bottom: frame.bottom
        anchors.right: frame.right

        radius: frame.arcRadius + 5
        thickness: Theme.panelHorizontalPaddingPx - 5
        indicatorThickness: 5
        corner: Quadrant.Corner.BottomRight

        height: frame.quadrantHeight
    }

    Quadrant {
        id: bottomLeft

        anchors.bottom: frame.bottom
        anchors.left: frame.left

        radius: frame.arcRadius + 5
        thickness: Theme.panelHorizontalPaddingPx - 5
        indicatorThickness: 5
        corner: Quadrant.Corner.BottomLeft

        height: frame.quadrantHeight
    }

    Quadrant {
        id: topLeft

        anchors.top: frame.top
        anchors.left: frame.left

        corner: Quadrant.Corner.TopLeft
        radius: frame.arcRadius + 5
        thickness: Theme.panelHorizontalPaddingPx - 5
        indicatorThickness: 5

        height: frame.quadrantHeight
    }

    Item {
        id: contentArea

        x: frame.horizontalArcIntersectionLeft
        y: frame.panelTop + 1

        width: frame.width - 2 * x
        height: frame.panelBottom - frame.panelTop - 2
    }
}
