import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes
import QtQuick.Controls
import ".."
import "../components/"

ContentArea {

    id: contentArea

    ListView {
        anchors.fill: parent

        // anchors.rightMargin: Geometry.quadrantLeftArcXAt(Geometry.contentAreaVerticalMargin) * -1

        model: ListModel {
            ListElement { name: "Antena 1"; selected: false }
            ListElement { name: "TSF"; selected: false }
            ListElement { name: "Hertz 98 FM"; selected: true }
            ListElement { name: "M80"; selected: false }
            ListElement { name: "RFM"; selected: false }
            ListElement { name: "Rádio Comercial"; selected: false }
            ListElement { name: "Cidade FM"; selected: false }
            ListElement { name: "Rádio Mértola"; selected: false }
            ListElement { name: "Rádio Mértola"; selected: false }
            ListElement { name: "Rádio Mértola"; selected: false }
            ListElement { name: "Rádio Mértola"; selected: false }
            ListElement { name: "Rádio Mértola"; selected: false }
            ListElement { name: "Rádio Mértola"; selected: false }
            ListElement { name: "Rádio Mértola"; selected: false }
            ListElement { name: "Rádio Mértola"; selected: false }
            ListElement { name: "Rádio Mértola"; selected: false }
            ListElement { name: "Rádio Mértola"; selected: false }
            ListElement { name: "Rádio Mértola"; selected: false }
            ListElement { name: "Rádio Mértola"; selected: false }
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
                width: Math.abs(arcLocalX)
                anchors.right: radioListItemContents.left
                anchors.verticalCenter: radioListItemContents.verticalCenter
                color: Theme.accent
            }

            Shape {
                visible: selected
                width: 14
                height: 14

                x: arcLocalX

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

                anchors.leftMargin: -16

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

        ScrollBar.vertical: ScrollBar {
            active: false
            interactive: false


            id: scrollBar

            contentItem: Shape {
                id: scrollBarContent

                readonly property real startY: {
                    let value = scrollBar.position * contentArea.height
                    console.log("[scrollBar.startY]", value)
                    return value
                }

                readonly property real actualHeight: {
                    let value = scrollBar.size * contentArea.height

                    console.log("[scrollBar.actualHeight]", value)

                    return value
                }

                readonly property real startAngle: {
                    let relativeY = startY - (contentArea.height / 2)

                    let angle = Geometry.toDegrees(
                        Math.asin(relativeY / Geometry.quadrantArcRadius)
                    )

                    console.log("[scrollBar.startAngle]", relativeY, angle)

                    return angle
                }

                readonly property real sweepAngle: {
                    let angle = Geometry.toDegrees(
                        Math.asin(actualHeight / Geometry.quadrantArcRadius)
                    )

                    console.log("[scrollBar.sweepAngle]",angle)

                    return angle
                }

                preferredRendererType: Shape.CurveRenderer

                ShapePath {
                    strokeColor: Theme.accentTextOnBackground
                    strokeWidth: 2
                    fillColor: "transparent"

                    // startY: scrollBarContent.startY

                    // PathLine {
                    //     relativeY: scrollBarContent.actualHeight
                    // }

                    PathAngleArc {
                        centerX: Geometry.width / 2
                        centerY: (Geometry.height - (Geometry.contentAreaVerticalMargin * 2)) / 2

                        radiusX: Geometry.quadrantArcRadius
                        radiusY: Geometry.quadrantArcRadius

                        startAngle: scrollBarContent.startAngle
                        sweepAngle: scrollBarContent.sweepAngle
                    }

                    // PathAngleArc {
                    //     centerX: 0
                    //     centerY: 0
                    //     radiusX: 7
                    //     radiusY: scrollBarContent.actualHeight / 2
                    //     startAngle: 0
                    //     sweepAngle: 360
                    // }
                }
            }

            // contentItem: Rectangle {
            //     id:contentItem_rect2
            //     implicitHeight: 5
            //     implicitWidth: 5
            //     radius: 5
            //     color: "red"
            // }
        }
    }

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
