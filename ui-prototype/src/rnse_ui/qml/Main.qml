import QtQuick
import QtQuick.Window
import Rnse

Window {
    width: 800
    height: 480
    visible: true
    visibility: AppConfig.fullscreen ? Window.FullScreen : Window.Windowed
    title: "RNS-E"
    color: Theme.background

    Frame {
        // On a bigger fullscreen display, keep 800x480 and centre it.
        anchors.centerIn: parent

        title: Ui.title
        subtitle: Ui.subtitle
        corners: Ui.corners
        activeCorner: Ui.activeCorner

        Loader {
            anchors.fill: parent
            source: Ui.screenSource
        }
    }

    // Hide the mouse pointer in the car.
    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.NoButton
        cursorShape: AppConfig.fullscreen ? Qt.BlankCursor : Qt.ArrowCursor
    }
}
