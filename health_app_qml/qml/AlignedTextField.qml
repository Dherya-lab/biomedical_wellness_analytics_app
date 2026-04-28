import QtQuick
import QtQuick.Controls

TextField {
    id: control

    property color fillColor: "#edf4f8"
    property color strokeColor: "#d0dde6"
    property color focusStrokeColor: "#167dff"
    property color labelColor: "#143047"
    property color hintColor: "#7d95a8"
    property int cornerRadius: 16

    implicitHeight: 50
    leftPadding: 16
    rightPadding: 16
    topPadding: 14
    bottomPadding: 14
    font.pixelSize: 15
    color: control.labelColor
    placeholderTextColor: control.hintColor
    verticalAlignment: TextInput.AlignVCenter
    selectByMouse: true
    clip: true

    background: Rectangle {
        implicitHeight: control.implicitHeight
        radius: control.cornerRadius
        color: control.fillColor
        border.width: 1
        border.color: control.activeFocus
            ? control.focusStrokeColor
            : control.strokeColor
    }
}
