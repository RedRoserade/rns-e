import QtQuick
import "../"

Item {
    id: chips

    anchors.fill: parent

    QuadrantChip {
        corner: Geometry.Corner.TopRight

        anchors.top: chips.top
        anchors.right: chips.right
        anchors.topMargin: Theme.quadrantChipVerticalInset
        anchors.rightMargin: Theme.quadrantChipHorizontalInset
    }
    QuadrantChip {
        corner: Geometry.Corner.BottomRight

        anchors.bottom: chips.bottom
        anchors.right: chips.right
        anchors.bottomMargin: Theme.quadrantChipVerticalInset
        anchors.rightMargin: Theme.quadrantChipHorizontalInset
    }
    QuadrantChip {
        corner: Geometry.Corner.BottomLeft

        anchors.bottom: chips.bottom
        anchors.left: chips.left
        anchors.bottomMargin: Theme.quadrantChipVerticalInset
        anchors.leftMargin: Theme.quadrantChipHorizontalInset
    }
    QuadrantChip {
        corner: Geometry.Corner.TopLeft

        anchors.top: chips.top
        anchors.left: chips.left
        anchors.topMargin: Theme.quadrantChipVerticalInset
        anchors.leftMargin: Theme.quadrantChipHorizontalInset
    }
}
