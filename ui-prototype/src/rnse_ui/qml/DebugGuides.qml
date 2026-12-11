import QtQuick
import QtQuick.Shapes
import QtQuick.Layouts

Item {
    anchors.fill: parent

    // Center
    Rectangle {
        anchors.centerIn: parent

        width: 1
        height: parent.height

        color: "blue"
    }

    Rectangle {
        anchors.centerIn: parent

        width: parent.width
        height: 1

        color: "blue"
    }

    // Top and bottom safe areas (between chips)
    Rectangle {
        anchors.top: parent.top
        anchors.topMargin: Geometry.contentAreaVerticalMargin

        width: parent.width
        height: 1

        color: "blue"
    }

    Rectangle {
        anchors.bottom: parent.bottom
        anchors.bottomMargin: Geometry.contentAreaVerticalMargin

        width: parent.width
        height: 1

        color: "blue"
    }

    // Left and right safe areas (between the arcs)
    Rectangle {
        anchors.left: parent.left
        anchors.leftMargin: Geometry.contentAreaHorizontalMargin

        width: 1
        height: parent.height

        color: "blue"
    }

    Rectangle {
        anchors.left: parent.left
        anchors.leftMargin: parent.width - Geometry.contentAreaHorizontalMargin

        width: 1
        height: parent.height

        color: "blue"
    }

    // Along the arcs
    // Repeater {
    //     id: debugArcAt

    //     model: [30, 60, 100, 240, 300, 400]

    //     Item {
    //         required property int modelData
    //         // visible: false

    //         Rectangle {

    //             height: 4
    //             width: 4
    //             radius: 4

    //             color: "green"

    //             y: modelData
    //             x: Geometry.quadrantRightArcXAt(modelData) - 2
    //         }

    //         Rectangle {

    //             height: 4
    //             width: 4
    //             radius: 4

    //             color: "red"

    //             y: modelData
    //             x: Geometry.quadrantLeftArcXAt(modelData) - 2
    //         }
    //     }
    // }
}
