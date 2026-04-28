import QtQuick

Rectangle {
    width: 250
    height: 120
    radius: 20
    color: "#1e3c3c"

    property int water: 0
    property int maxWater: 2500

    Rectangle {
        width: parent.width
        height: (water / maxWater) * parent.height
        anchors.bottom: parent.bottom
        radius: 20
        color: "#00aaff"

        // wave animation
        SequentialAnimation on y {
            loops: Animation.Infinite
            NumberAnimation { from: 0; to: 10; duration: 1000 }
            NumberAnimation { from: 10; to: 0; duration: 1000 }
        }
    }

    Text {
        anchors.fill: parent
        anchors.margins: 18
        text: water + " ml"
        color: "white"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        wrapMode: Text.WordWrap
        elide: Text.ElideRight
        maximumLineCount: 2
    }
}
