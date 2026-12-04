import QtQuick
pragma Singleton

QtObject {

    readonly property int width: 800
    readonly property int height: 480

    readonly property int cx: width / 2
    readonly property int cy: height / 2

    readonly property int panelHeight: height - (Theme.barHeight * 2)

    readonly property real quadrantHeight: height / 2
    readonly property real quadrantWidth: width / 2

    readonly property real quadrantArcRadius: (
        quadrantWidth
       // Divide thickness by 2 because stroke is in the middle
       - (Theme.quadrantArcThickness / 2)
       // Divide inset by 2 so it's closer to the edge
       - (Theme.quadrantChipHorizontalInset / 2)
    )

    readonly property real quadrantArcAngle: Math.asin(panelHeight / 2 / quadrantArcRadius)
    readonly property real quadrantVerticalSpacing: Theme.quadrantChipVerticalInset

    readonly property int chipHeight: 40

    enum Corner {
        TopLeft = 0,
        TopRight = 1,
        BottomLeft = 2,
        BottomRight = 3
    }

    function toDegrees(rad) {
        return (rad * 180) / Math.PI
    }
}
