import QtQuick
import QtQuick.Controls

Button {
    id: control

    property color fillColor: "#167dff"
    property color strokeColor: "transparent"
    property color labelColor: "#ffffff"
    property int cornerRadius: 16
    property int labelSize: 14

    implicitHeight: 48
    leftPadding: 18
    rightPadding: 18
    topPadding: 12
    bottomPadding: 12

    contentItem: Text {
        text: control.text
        color: control.labelColor
        font.pixelSize: control.labelSize
        font.bold: true
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        wrapMode: Text.NoWrap
        elide: Text.ElideRight
        maximumLineCount: 1
    }

    background: Rectangle {
        implicitHeight: control.implicitHeight
        radius: control.cornerRadius
        color: control.fillColor
        border.width: control.strokeColor.a > 0 ? 1 : 0
        border.color: control.strokeColor
    }
}
