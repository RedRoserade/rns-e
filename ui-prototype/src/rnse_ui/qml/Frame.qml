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

    // Children of a Frame land in the panel area.
    default property alias content: contentArea.data

    Rectangle {
        anchors.fill: parent
        color: Theme.background
    }

    QuadrantArcs {}

    // DEBUG
    Repeater {
        id: debugArcAt

        model: [30, 60, 100, 240, 300, 400]

        Item {
            required property int modelData
            // visible: false

            Rectangle {

                height: 4
                width: 4

                color: "green"

                y: modelData
                x: Geometry.quadrantRightArcXAt(modelData) - 2
            }

            Rectangle {

                height: 4
                width: 4

                color: "red"

                y: modelData
                x: Geometry.quadrantLeftArcXAt(modelData) - 2
            }
        }
    }


    // #region Guides

    // Rectangle {
    //     height: 1
    //     anchors.left: parent.left
    //     anchors.right: parent.right
    //     anchors.verticalCenter: parent.verticalCenter
    //     color: "blue"
    // }

    // Rectangle {
    //     height: 1
    //     anchors.left: parent.left
    //     anchors.right: parent.right
    //     anchors.verticalCenter: parent.verticalCenter
    //     anchors.verticalCenterOffset: 5
    //     color: "green"
    // }

    // Rectangle {
    //     height: 1
    //     anchors.left: parent.left
    //     anchors.right: parent.right
    //     anchors.bottom: parent.bottom
    //     color: "blue"
    // }

    // #region Guides

    Item {
        id: contentArea

        x: frame.horizontalArcIntersectionLeft
        y: frame.panelTop + 1

        width: frame.width - 2 * x
        height: frame.panelBottom - frame.panelTop - 2
    }

    QuadrantChips {}
}
