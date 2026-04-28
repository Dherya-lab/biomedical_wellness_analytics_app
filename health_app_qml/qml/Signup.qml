import QtQuick 2.15
import QtQuick.Controls 2.15

Rectangle {
    anchors.fill: parent
    color: "#0f2f2f"

    Column {
        anchors.centerIn: parent
        spacing: 10

        Text { text: "Sign Up"; color: "white"; font.pixelSize: 24 }

        AlignedTextField {
            id: user
            width: 220
            placeholderText: "Username"
        }
        AlignedTextField {
            id: pass
            width: 220
            placeholderText: "Password"
            echoMode: TextInput.Password
        }
        AlignedTextField {
            id: age
            width: 220
            placeholderText: "Age"
        }

        AlignedButton {
            text: "Register"
            onClicked: {
                if (backend.signup(user.text, pass.text, parseInt(age.text))) {
                    msg.text = "Account created!"
                } else {
                    msg.text = "Signup failed"
                }
            }
        }

        AlignedButton {
            text: "Back to Login"
            onClicked: stack.pop()
        }

        Text { id: msg; color: "white" }
    }
}
