import QtQuick
import "../"

Text {
    height: Geometry.contentAreaVerticalMargin

    anchors.horizontalCenter: parent.horizontalCenter
    anchors.top: parent.top

    verticalAlignment: Text.AlignVCenter

    font.family: Theme.fontFamilyBold
    font.pixelSize: 22
    color: Theme.accent
}
