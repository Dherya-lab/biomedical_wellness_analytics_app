import QtQuick 2.15

Item {
    width: 140; height: 140
    property int value: 0

    Canvas {
        anchors.fill: parent

        onPaint: {
            var ctx = getContext("2d")
            ctx.clearRect(0,0,width,height)

            ctx.beginPath()
            ctx.arc(70,70,60,0,2*Math.PI)
            ctx.strokeStyle = "#333"
            ctx.lineWidth = 10
            ctx.stroke()

            ctx.beginPath()
            ctx.arc(70,70,60,0,(value/3000)*2*Math.PI)
            ctx.strokeStyle = "#4caf50"
            ctx.lineWidth = 10
            ctx.stroke()
        }
    }

    Text {
        anchors.fill: parent
        anchors.margins: 18
        text: value + " kcal"
        color: "white"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        wrapMode: Text.WordWrap
        elide: Text.ElideRight
        maximumLineCount: 2
    }
}
