import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root

    property bool dark: true
    property string appName: "Biomedical Wellness Analytics App"
    property string username: "Guest"
    property string statusLabel: "Balanced"
    property int score: 0
    property int selectedSection: 0
    property int themeIndex: 0
    property var navItems: []
    property var themeNames: []

    property color panelColor: dark ? "#0d2030" : "#ffffff"
    property color panelAltColor: dark ? "#10293e" : "#eff5fa"
    property color borderColor: dark ? "#1f3d55" : "#d7e4ed"
    property color textColor: dark ? "#f5fbff" : "#153047"
    property color mutedTextColor: dark ? "#91abc2" : "#6b8397"
    property color accentColor: dark ? "#167dff" : "#0f71d8"
    property color successColor: dark ? "#7adbb3" : "#1b8057"

    signal sectionSelected(int index)
    signal themeSelected(int index)
    signal cycleTheme()

    radius: 28
    color: root.panelColor
    border.width: 1
    border.color: root.borderColor

    ScrollView {
        id: sidebarScroll
        anchors.fill: parent
        clip: true
        contentWidth: availableWidth
        contentHeight: sidebarContent.implicitHeight
        leftPadding: 24
        rightPadding: 16
        topPadding: 24
        bottomPadding: 40
        ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
        ScrollBar.vertical.policy: ScrollBar.AsNeeded

        ColumnLayout {
            id: sidebarContent
            width: sidebarScroll.availableWidth
            spacing: 20

            Text {
                Layout.fillWidth: true
                text: root.appName
                color: root.textColor
                wrapMode: Text.WordWrap
                maximumLineCount: 3
                elide: Text.ElideRight
                font.pixelSize: 24
                font.bold: true
            }

            Text {
                Layout.fillWidth: true
                text: "Biomedical App"
                color: root.mutedTextColor
                wrapMode: Text.WordWrap
                font.pixelSize: 13
                font.bold: true
            }

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: profileCardContent.implicitHeight + 36
                radius: 22
                color: root.panelAltColor
                border.width: 1
                border.color: root.borderColor

                ColumnLayout {
                    id: profileCardContent
                    anchors.fill: parent
                    anchors.margins: 18
                    spacing: 10

                    Text {
                        Layout.fillWidth: true
                        text: "Signed in as"
                        color: root.mutedTextColor
                        font.pixelSize: 13
                    }

                    Text {
                        Layout.fillWidth: true
                        text: root.username
                        color: root.textColor
                        wrapMode: Text.WordWrap
                        maximumLineCount: 2
                        elide: Text.ElideRight
                        font.pixelSize: 20
                        font.bold: true
                    }
                }
            }

            Text {
                Layout.fillWidth: true
                text: "Sections"
                color: root.textColor
                font.pixelSize: 15
                font.bold: true
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 10

                Repeater {
                    model: root.navItems

                    delegate: Button {
                        Layout.fillWidth: true
                        implicitHeight: Math.max(66, navContent.implicitHeight + 28)
                        onClicked: root.sectionSelected(index)

                        background: Rectangle {
                            radius: 18
                            color: index === root.selectedSection
                                ? root.accentColor
                                : root.panelAltColor
                            border.width: 1
                            border.color: index === root.selectedSection
                                ? "transparent"
                                : root.borderColor
                        }

                        contentItem: Column {
                            id: navContent
                            anchors.fill: parent
                            anchors.margins: 14
                            spacing: 3

                            Text {
                                width: parent.width
                                text: modelData.title
                                color: index === root.selectedSection
                                    ? "#ffffff"
                                    : root.textColor
                                font.pixelSize: 14
                                font.bold: true
                                wrapMode: Text.WordWrap
                                maximumLineCount: 2
                                elide: Text.ElideRight
                            }

                            Text {
                                width: parent.width
                                text: modelData.note
                                color: index === root.selectedSection
                                    ? "#d9ebff"
                                    : root.mutedTextColor
                                wrapMode: Text.WordWrap
                                maximumLineCount: 2
                                elide: Text.ElideRight
                                font.pixelSize: 12
                            }
                        }
                    }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                Layout.topMargin: 4
                spacing: 14

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: themeCardContent.implicitHeight + 36
                    radius: 22
                    color: root.panelAltColor
                    border.width: 1
                    border.color: root.borderColor

                    ColumnLayout {
                        id: themeCardContent
                        anchors.fill: parent
                        anchors.margins: 18
                        spacing: 12

                        Text {
                            Layout.fillWidth: true
                            text: "Color theme"
                            color: root.textColor
                            font.pixelSize: 15
                            font.bold: true
                            wrapMode: Text.WordWrap
                        }

                        Text {
                            Layout.fillWidth: true
                            text: "Switch themes without changing the current score and health logic."
                            color: root.mutedTextColor
                            wrapMode: Text.WordWrap
                            font.pixelSize: 12
                        }

                        AlignedComboBox {
                            id: themeSelector
                            Layout.fillWidth: true
                            model: root.themeNames
                            font.pixelSize: 14
                            labelColor: root.textColor
                            fillColor: root.dark ? "#132c40" : "#ffffff"
                            strokeColor: root.borderColor
                            focusStrokeColor: root.accentColor
                            Component.onCompleted: currentIndex = root.themeIndex
                            onActivated: root.themeSelected(currentIndex)
                            onPressedChanged: if (!pressed && currentIndex !== root.themeIndex) currentIndex = root.themeIndex
                        }

                        Connections {
                            target: root

                            function onThemeIndexChanged() {
                                if (themeSelector.currentIndex !== root.themeIndex) {
                                    themeSelector.currentIndex = root.themeIndex
                                }
                            }
                        }

                        AlignedButton {
                            Layout.fillWidth: true
                            text: "Next Theme"
                            labelSize: 14
                            fillColor: root.accentColor
                            onClicked: root.cycleTheme()
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: sidebarScoreContent.implicitHeight + 36
                    radius: 22
                    color: root.dark ? "#10364d" : "#e7f4ee"
                    border.width: 1
                    border.color: root.borderColor

                    ColumnLayout {
                        id: sidebarScoreContent
                        anchors.fill: parent
                        anchors.margins: 18
                        spacing: 10

                        Text {
                            Layout.fillWidth: true
                            text: "AI health score"
                            color: root.mutedTextColor
                            font.pixelSize: 13
                        }

                        Text {
                            Layout.fillWidth: true
                            text: String(root.score)
                            color: root.textColor
                            font.pixelSize: 36
                            font.bold: true
                        }

                        Text {
                            Layout.fillWidth: true
                            text: root.statusLabel
                            color: root.successColor
                            wrapMode: Text.WordWrap
                            maximumLineCount: 3
                            elide: Text.ElideRight
                            font.pixelSize: 15
                            font.bold: true
                        }
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: reportNoteContent.implicitHeight + 36
                radius: 22
                color: root.panelAltColor
                border.width: 1
                border.color: root.borderColor

                ColumnLayout {
                    id: reportNoteContent
                    anchors.fill: parent
                    anchors.margins: 18
                    spacing: 8

                    Text {
                        text: "Report note"
                        color: root.mutedTextColor
                        font.pixelSize: 13
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "Use the Report section to show a short scientific summary for the app."
                        color: root.textColor
                        wrapMode: Text.WordWrap
                        font.pixelSize: 13
                    }
                }
            }

            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: 4
            }
        }
    }
}
