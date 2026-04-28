import QtQuick
import QtQuick.Controls

Rectangle {
    width: 1000
    height: 300
    radius: 20
    color: "#111"

    property var stepsData: []
    property var calorieData: []

    Canvas {
        id: canvas
        anchors.fill: parent

        onPaint: {
            var ctx = getContext("2d")
            ctx.clearRect(0, 0, width, height)

            // Animated grid
            ctx.strokeStyle = "#333"
            for (var i = 0; i < width; i += 40) {
                ctx.beginPath()
                ctx.moveTo(i, 0)
                ctx.lineTo(i, height)
                ctx.stroke()
            }

            // Steps line
            ctx.strokeStyle = "#00ff99"
            ctx.beginPath()
            for (var i = 0; i < stepsData.length; i++) {
                ctx.lineTo(i * 100, height - stepsData[i] / 10)
            }
            ctx.stroke()

            // Calories line
            ctx.strokeStyle = "#00ccff"
            ctx.beginPath()
            for (var i = 0; i < calorieData.length; i++) {
                ctx.lineTo(i * 100, height - calorieData[i] / 5)
            }
            ctx.stroke()
        }
    }

    Timer {
        interval: 100
        running: true
        repeat: true
        onTriggered: canvas.requestPaint()
    }
}