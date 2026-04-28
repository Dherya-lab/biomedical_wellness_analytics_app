import QtQuick 2.15
import QtCharts 2.15

ChartView {
    width: 400
    height: 250
    antialiasing: true
    theme: ChartView.ChartThemeDark

    LineSeries {
        name: "Steps"
        XYPoint { x: 1; y: 2000 }
        XYPoint { x: 2; y: 5000 }
        XYPoint { x: 3; y: 7000 }
        XYPoint { x: 4; y: 9000 }
    }

    LineSeries {
        name: "Calories"
        XYPoint { x: 1; y: 200 }
        XYPoint { x: 2; y: 400 }
        XYPoint { x: 3; y: 600 }
        XYPoint { x: 4; y: 900 }
    }
}