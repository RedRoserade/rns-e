pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes
import QtQuick.Controls
import ".."
import "../components/"

Item {

    ScreenTitle { text: "Radio FM" }

    ListView {
        id: contentArea

        anchors.fill: parent

        anchors.topMargin: Geometry.contentAreaVerticalMargin
        anchors.bottomMargin: Geometry.contentAreaVerticalMargin
        anchors.leftMargin: Geometry.contentAreaHorizontalMargin
        anchors.rightMargin: Geometry.contentAreaHorizontalMargin

        model: ListModel {
            ListElement { name: "Antena 1"; selected: false }
            ListElement { name: "TSF"; selected: false }
            ListElement { name: "Hertz 98 FM"; selected: true }
            ListElement { name: "M80"; selected: false }
            ListElement { name: "RFM"; selected: false }
            ListElement { name: "Rádio Comercial"; selected: false }
            ListElement { name: "Cidade FM"; selected: false }
            ListElement { name: "Rádio Mértola"; selected: false }
        }

        delegate: Item {
            id: radioListItem

            required property string name
            required property bool selected

            width: radioListItemContents.width
            height: radioListItemContents.height

            // Component.onCompleted: {
            //     let p = radioListItem.mapToItem(null, 0, radioListItem.height / 2)
            //     let arcX = Geometry.quadrantLeftArcXAt(p.y)
            //     let local = radioListItem.mapFromItem(null, arcX, p.y)
            //     console.log(p, arcX, local)
            // }

            property real arcLocalX: {
                ListView.view.contentY; y; height   // only there so the binding re-runs when these change
                let p = radioListItem.mapToItem(null, 0, radioListItem.height / 2)
                let arcX = Geometry.quadrantLeftArcXAt(p.y)
                let local = radioListItem.mapFromItem(null, arcX, p.y)

                // if (selected) {
                //     console.log(name, local)
                // }

                return local.x
            }

            Rectangle {
                id: indicatorLine
                visible: selected
                height: 2
                width: Math.abs(radioListItem.arcLocalX)
                anchors.right: radioListItemContents.left
                anchors.verticalCenter: radioListItemContents.verticalCenter
                color: Theme.accent
            }

            Shape {
                visible: selected
                width: 14
                height: 14

                x: radioListItem.arcLocalX

                preferredRendererType: Shape.CurveRenderer
                anchors.verticalCenter: indicatorLine.verticalCenter
                anchors.verticalCenterOffset: 7

                ShapePath {
                    strokeColor: Theme.accent
                    strokeWidth: 2
                    fillColor: Theme.background

                    PathAngleArc {
                        centerX: 0
                        centerY: 0
                        radiusX: 7
                        radiusY: 7
                        startAngle: 0
                        sweepAngle: 360
                    }
                }
            }

            Rectangle {
                id: radioListItemContents

                height: 56
                width: contentArea.width / 2
                radius: 10

                color: radioListItem.selected ? Theme.listItemHighlight : "transparent"
                border.color: radioListItem.selected ? Theme.accent : "transparent"
                border.width: radioListItem.selected ? 2 : 0

                Text {
                    id: radioListLabel
                    font.family: radioListItem.selected ? Theme.fontFamilyBold : Theme.fontFamily
                    font.pixelSize: radioListItem.selected ? 24 : 22
                    text: radioListItem.name
                    color: radioListItem.selected ? "white" : Theme.text3

                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.leftMargin: 16
                    anchors.rightMargin: 16
                }
            }
        }

        ScrollBar.vertical: ScrollBar { id: scrollBar }
    }

    ScrollBarArc { scrollBar: scrollBar }

    // GridLayout {
    //     anchors.verticalCenter: parent.verticalCenter

    //     columns: 2
    //     columnSpacing: 30

    //     Rectangle {
    //         Layout.preferredWidth: 160
    //         Layout.preferredHeight: 160
    //         border.width: 1
    //         border.color: Theme.accent
    //         color: "transparent"
    //     }

    //     ColumnLayout {
    //         Layout.fillWidth: true

    //         Text { text: "HERTZ 98 FM"; font.pixelSize: Theme.fontSizeTitle; color: Theme.accent }
    //         Text { text: "98.0"; font.pixelSize: Theme.fontSizeBody; color: Theme.accent }
    //         // Text { text: "HERTZ FM" }
    //     }
    // }
}
