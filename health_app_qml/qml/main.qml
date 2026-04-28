import QtQuick
import QtQuick.Controls

ApplicationWindow {
    id: window

    visible: true
    width: 1440
    height: 920
    minimumWidth: 1100
    minimumHeight: 760
    title: "Biomedical Wellness Analytics App"
    color: "#081521"
    font.family: "Bahnschrift"

    StackView {
        id: stack
        anchors.fill: parent

        initialItem: Login {
            appName: window.title

            onLoginSuccess: {
                stack.replace(Qt.resolvedUrl("Dashboard.qml"), {
                    "appName": window.title
                })
            }
        }
    }
}
