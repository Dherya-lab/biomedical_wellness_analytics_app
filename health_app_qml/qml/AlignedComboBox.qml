import QtQuick
import QtQuick.Controls

ComboBox {
    id: control

    property color fillColor: "#ffffff"
    property color strokeColor: "#d0dde6"
    property color focusStrokeColor: "#167dff"
    property color labelColor: "#143047"
    property int cornerRadius: 16

    implicitHeight: 50
    leftPadding: 16
    rightPadding: 42
    topPadding: 12
    bottomPadding: 12
    clip: true

    contentItem: Text {
        text: control.displayText
        color: control.labelColor
        font: control.font
        verticalAlignment: Text.AlignVCenter
        wrapMode: Text.NoWrap
        elide: Text.ElideRight
        maximumLineCount: 1
    }

    background: Rectangle {
        implicitHeight: control.implicitHeight
        radius: control.cornerRadius
        color: control.fillColor
        border.width: 1
        border.color: control.activeFocus || control.visualFocus
            ? control.focusStrokeColor
            : control.strokeColor
    }
}
