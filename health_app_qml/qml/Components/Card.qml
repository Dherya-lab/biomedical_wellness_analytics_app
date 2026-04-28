import QtQuick
import QtQuick.Controls

Rectangle {
    id: card
    width: 250
    height: 120
    radius: 20

    property string text: ""

    color: "#1e3c3c"

    // RGB Glow Border
    Rectangle {
        anchors.fill: parent
        radius: 20
        border.width: 3

        border.color: Qt.rgba(Math.random(), Math.random(), Math.random(), 1)

        SequentialAnimation on border.color {
            loops: Animation.Infinite
            ColorAnimation { to: "#00ffcc"; duration: 1000 }
            ColorAnimation { to: "#ff00ff"; duration: 1000 }
            ColorAnimation { to: "#00ffff"; duration: 1000 }
        }
    }

    Text {
        anchors.fill: parent
        anchors.margins: 16
        text: card.text
        color: "white"
        font.pixelSize: 20
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        wrapMode: Text.WordWrap
        maximumLineCount: 3
        elide: Text.ElideRight
    }

    // Hover animation
    scale: hovered ? 1.05 : 1.0
    Behavior on scale { NumberAnimation { duration: 200 } }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        property bool hovered: containsMouse
    }
}
