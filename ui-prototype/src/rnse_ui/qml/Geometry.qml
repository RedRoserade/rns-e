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
       - Theme.quadrantChipHorizontalInset
    )

    readonly property real quadrantArcAngle: Math.asin(panelHeight / 2 / quadrantArcRadius)
    readonly property real quadrantVerticalSpacing: Theme.quadrantChipVerticalInset
    readonly property real quadrantSafeHeight: quadrantHeight - chipHeight - (quadrantVerticalSpacing * 2) - Theme.quadrantChipVerticalInset

    readonly property int chipHeight: 40

    readonly property int contentAreaVerticalMargin: chipHeight + Theme.quadrantChipVerticalInset * 2
    readonly property real contentAreaHorizontalMargin: quadrantLeftArcXAt(contentAreaVerticalMargin)

    readonly property int contentAreaSafeHeight: height - (contentAreaVerticalMargin * 2)

    enum Corner {
        TopLeft = 0,
        TopRight = 1,
        BottomLeft = 2,
        BottomRight = 3
    }

    function toDegrees(rad) {
        return (rad * 180) / Math.PI
    }

    /**
     * Gives the X coordinate of the right arc, given the Y coordinate.
     */
    function quadrantRightArcXAt(y) {
        let angle = Math.asin((cy - y) / quadrantArcRadius)

        let result = cx + Math.cos(angle) * quadrantArcRadius

        // console.log("[quadrantRightArcXAt]", JSON.stringify({y, angle, result}))

        return result
    }

    /**
     * Gives the X coordinate of the left arc, given the Y coordinate.
     */
    function quadrantLeftArcXAt(y) {
        let angle = Math.asin((cy - y) / quadrantArcRadius)

        let result = cx + Math.cos(angle + Math.PI) * quadrantArcRadius

        // console.log("[quadrantLeftArcXAt]", JSON.stringify({y, angle, result}))

        return result
    }
}
