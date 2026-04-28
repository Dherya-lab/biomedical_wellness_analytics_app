import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root

    property string appName: "Biomedical Wellness Analytics App"

    signal loginSuccess()

    function attemptLogin() {
        statusText.color = "#fda4af"

        if (!user.text.trim() || !pass.text.trim()) {
            statusText.text = "Enter both username and password to continue."
            return
        }

        if (backend.login(user.text, pass.text)) {
            statusText.color = "#7dd3a7"
            statusText.text = "Login successful. Opening your dashboard..."
            loginSuccess()
        } else {
            statusText.text = "Invalid username or password. Create an account if you're new."
        }
    }

    function attemptSignup() {
        var parsedAge = Number(age.text)
        statusText.color = "#fda4af"

        if (!user.text.trim() || !pass.text.trim() || isNaN(parsedAge) || parsedAge <= 0) {
            statusText.text = "Enter username, password, and a valid age to create an account."
            return
        }

        if (backend.signup(user.text, pass.text, parsedAge)) {
            statusText.color = "#7dd3a7"
            if (backend.login(user.text, pass.text)) {
                statusText.text = "Account created successfully. Opening your dashboard..."
                loginSuccess()
            } else {
                statusText.text = "Account created successfully. You can log in now."
            }
        } else {
            statusText.text = "Signup failed. The username may already exist or the details are invalid."
        }
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#07111c" }
            GradientStop { position: 0.45; color: "#0f2940" }
            GradientStop { position: 1.0; color: "#17353a" }
        }
    }

    Rectangle {
        anchors.fill: parent
        color: "#102536"
        opacity: 0.18
        radius: 0
    }

    RowLayout {
        anchors.fill: parent
        anchors.margins: 44
        spacing: 34

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: 30
            color: "#0f2133"
            border.width: 1
            border.color: "#2f4c66"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 38
                spacing: 18

                Text {
                    Layout.fillWidth: true
                    text: root.appName
                    color: "#f5fbff"
                    font.pixelSize: 34
                    font.bold: true
                    wrapMode: Text.WordWrap
                }

                Text {
                    Layout.fillWidth: true
                    text: "A biomedical wellness app for daily habits, preventive guidance, and diet-aware health insights."
                    color: "#a9bfd1"
                    wrapMode: Text.WordWrap
                    font.pixelSize: 17
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: loginFeaturesContent.implicitHeight + 48
                    radius: 24
                    color: "#12314a"
                    border.width: 1
                    border.color: "#2e5678"

                    ColumnLayout {
                        id: loginFeaturesContent
                        anchors.fill: parent
                        anchors.margins: 24
                        spacing: 24

                        Text {
                            text: "What this app now includes"
                            color: "#e6f4ff"
                            font.pixelSize: 20
                            font.bold: true
                        }

                        Item {
                            Layout.preferredHeight: 24
                        }

                        Repeater {
                            model: [
                                "Daily calorie, step, water, and sleep tracking",
                                "Built-in BMI calculator with category feedback",
                                "Disease-aware diet recommendations by age",
                                "AI health score with actionable coach comments",
                                "Theme switching and graph color modes for a polished app experience"
                            ]

                            delegate: Rectangle {
                                Layout.fillWidth: true
                                implicitHeight: detailText.implicitHeight + 20
                                radius: 18
                                color: "#0d2538"
                                border.width: 1
                                border.color: "#274863"

                                Text {
                                    id: detailText
                                    anchors.fill: parent
                                    anchors.margins: 14
                                    text: modelData
                                    color: "#d4e6f3"
                                    wrapMode: Text.WordWrap
                                    font.pixelSize: 15
                                }
                            }
                        }
                    }
                }

                Item {
                    Layout.fillHeight: true
                }

                Rectangle {
                    Layout.fillWidth: true
                    radius: 22
                    color: "#10364d"
                    border.width: 1
                    border.color: "#386986"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 18
                        spacing: 8

                        Text {
                            text: "App positioning"
                            color: "#f8fcff"
                            font.pixelSize: 16
                            font.bold: true
                        }

                        Item {
                            Layout.preferredHeight: 8
                        }

                        Text {
                            Layout.fillWidth: true
                            text: "Use the dashboard as a biomedical wellness app rather than a basic tracker. It reads cleanly for daily use, reviews, and guided health check-ins."
                            color: "#bed6e6"
                            wrapMode: Text.WordWrap
                            font.pixelSize: 14
                        }
                    }
                }
            }
        }

        Rectangle {
            Layout.preferredWidth: 430
            Layout.minimumWidth: 380
            Layout.fillHeight: true
            radius: 30
            color: "#f6fbff"
            border.width: 1
            border.color: "#dbe7f0"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 34
                spacing: 16

                Text {
                    text: "Secure Sign In"
                    color: "#143047"
                    font.pixelSize: 28
                    font.bold: true
                }

                Text {
                    Layout.fillWidth: true
                    text: "Login with an existing account or create a new profile. Age is used for diet recommendations after sign up."
                    color: "#627b90"
                    wrapMode: Text.WordWrap
                    font.pixelSize: 14
                }

                AlignedTextField {
                    id: user
                    Layout.fillWidth: true
                    placeholderText: "Username"
                    labelColor: "#143047"
                    hintColor: "#7d95a8"
                    fillColor: "#edf4f8"
                    strokeColor: "#d0dde6"
                    focusStrokeColor: "#167dff"
                }

                AlignedTextField {
                    id: pass
                    Layout.fillWidth: true
                    placeholderText: "Password"
                    echoMode: TextInput.Password
                    onAccepted: root.attemptLogin()
                    labelColor: "#143047"
                    hintColor: "#7d95a8"
                    fillColor: "#edf4f8"
                    strokeColor: "#d0dde6"
                    focusStrokeColor: "#167dff"
                }

                AlignedTextField {
                    id: age
                    Layout.fillWidth: true
                    placeholderText: "Age for sign up"
                    validator: IntValidator { bottom: 1; top: 120 }
                    labelColor: "#143047"
                    hintColor: "#7d95a8"
                    fillColor: "#edf4f8"
                    strokeColor: "#d0dde6"
                    focusStrokeColor: "#167dff"
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 12

                    AlignedButton {
                        id: loginButton
                        Layout.fillWidth: true
                        text: "Login"
                        labelSize: 15
                        cornerRadius: 18
                        fillColor: "#167dff"
                        onClicked: root.attemptLogin()
                    }

                    AlignedButton {
                        id: signupButton
                        Layout.fillWidth: true
                        text: "Create Account"
                        labelSize: 15
                        labelColor: "#143047"
                        cornerRadius: 18
                        fillColor: "#e3eef7"
                        strokeColor: "#c8d8e6"
                        onClicked: root.attemptSignup()
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    radius: 18
                    color: "#eef6fb"
                    border.width: 1
                    border.color: "#d3e1eb"

                    Text {
                        anchors.fill: parent
                        anchors.margins: 14
                        text: "Tip: create a test account with your age first, then log in to see disease-based diet plans and the AI score respond inside the dashboard."
                        color: "#4a6578"
                        wrapMode: Text.WordWrap
                        font.pixelSize: 13
                    }
                }

                Text {
                    id: statusText
                    Layout.fillWidth: true
                    text: " "
                    color: "#fda4af"
                    wrapMode: Text.WordWrap
                    font.pixelSize: 13
                }

                Item {
                    Layout.fillHeight: true
                }

                Text {
                    Layout.fillWidth: true
                    text: "Designed for biomedical monitoring, nutrition planning, and a polished wellness app experience."
                    color: "#7d95a8"
                    wrapMode: Text.WordWrap
                    font.pixelSize: 13
                }
            }
        }
    }
}
