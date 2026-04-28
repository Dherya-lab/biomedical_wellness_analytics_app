import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtCharts

Item {
    id: root

    width: 1400
    height: 900

    signal themeSelected(int index)

    property string appName: "Biomedical Wellness Analytics App"
    property int initialThemeIndex: 0
    property int themeIndex: initialThemeIndex
    property int currentSection: 0

    property string username: "Care Member"
    property int userAge: 0

    property int calories: 0
    property int steps: 0
    property int burned: 0
    property int water: 0
    property real sleepHours: 0.0

    property real bodyMassIndex: 0.0
    property string bmiStatus: "Pending"

    property int aiScore: 0
    property string aiStatus: "Start logging your habits"
    property string aiPriority: "Focus on Consistency"
    property string dietPlan: "Choose a condition to unlock a diet recommendation."
    property var coachComments: [
        "Log meals, walking distance, water, and sleep to generate practical health coaching.",
        "Use the BMI calculator to personalize your preventive health guidance."
    ]

    property int graphPaletteIndex: 0
    property int stepGoal: 10000
    property int waterGoal: 2500
    property real sleepGoal: 8.0

    property int cardRadius: 24
    property int cardPadding: 20
    property int sectionSpacing: 16
    property int mainScrollBottomPadding: 80

    property var sectionItems: [
        { "title": "Overview", "note": "Score, goals, and live metrics" },
        { "title": "Daily Inputs", "note": "Steps, water, sleep, and BMI" },
        { "title": "Nutrition", "note": "Diet plan, disease menu, and food log" },
        { "title": "Analytics", "note": "Trend graph and palette controls" },
        { "title": "Report", "note": "Short scientific app summary" }
    ]

    property var sectionDescriptions: [
        "A concise snapshot of your current score, goals, and progress.",
        "Enter daily health values with clearer form alignment and quick actions.",
        "Review calorie intake and disease-aware nutrition suggestions.",
        "Compare habit trends and adjust graph colors for a clearer app view.",
        "Use this short report section as the summary page for your app."
    ]

    property var themeNames: [
        "Midnight Lab",
        "Clinical Light",
        "Forest Bio",
        "Sunrise Study"
    ]

    property var themePresets: [
        {
            "name": "Midnight Lab",
            "dark": true,
            "window": "#081521",
            "panel": "#102030",
            "panelAlt": "#11293d",
            "sidebar": "#0d2030",
            "hero": "#0f2537",
            "border": "#233f56",
            "text": "#f5fbff",
            "muted": "#97b0c4",
            "accent": "#167dff",
            "accentSoft": "#10364d",
            "success": "#74d9a8",
            "warning": "#f4b15d",
            "input": "#132c40",
            "metricA": "#0f3958",
            "metricB": "#103a32",
            "metricC": "#3f2b17"
        },
        {
            "name": "Clinical Light",
            "dark": false,
            "window": "#ecf4f8",
            "panel": "#ffffff",
            "panelAlt": "#f3f8fb",
            "sidebar": "#ffffff",
            "hero": "#f8fbfe",
            "border": "#d8e4ec",
            "text": "#163047",
            "muted": "#678093",
            "accent": "#0f71d8",
            "accentSoft": "#e8f1fb",
            "success": "#18865a",
            "warning": "#c87d1d",
            "input": "#ffffff",
            "metricA": "#dcecff",
            "metricB": "#e6f7ef",
            "metricC": "#fff0dd"
        },
        {
            "name": "Forest Bio",
            "dark": true,
            "window": "#0b1712",
            "panel": "#12211a",
            "panelAlt": "#173328",
            "sidebar": "#112018",
            "hero": "#163024",
            "border": "#29493d",
            "text": "#eefaf4",
            "muted": "#a4c3b3",
            "accent": "#2da56f",
            "accentSoft": "#183d2f",
            "success": "#8ce6a3",
            "warning": "#edb562",
            "input": "#173328",
            "metricA": "#164137",
            "metricB": "#1d5036",
            "metricC": "#4d3a20"
        },
        {
            "name": "Sunrise Study",
            "dark": false,
            "window": "#faf4ee",
            "panel": "#fffaf6",
            "panelAlt": "#fff1e5",
            "sidebar": "#fff7f1",
            "hero": "#fff3e8",
            "border": "#ecd9ca",
            "text": "#4a2c1b",
            "muted": "#8d6854",
            "accent": "#d17a32",
            "accentSoft": "#f6dfcd",
            "success": "#2f8b62",
            "warning": "#b66a1e",
            "input": "#fffaf6",
            "metricA": "#ffe4d0",
            "metricB": "#e5f7ea",
            "metricC": "#fff0dd"
        }
    ]

    property bool darkMode: themePresets[themeIndex]["dark"]
    property string themeName: themePresets[themeIndex]["name"]
    property color windowColor: themePresets[themeIndex]["window"]
    property color panelColor: themePresets[themeIndex]["panel"]
    property color panelAltColor: themePresets[themeIndex]["panelAlt"]
    property color sidebarColor: themePresets[themeIndex]["sidebar"]
    property color heroColor: themePresets[themeIndex]["hero"]
    property color borderColor: themePresets[themeIndex]["border"]
    property color textColor: themePresets[themeIndex]["text"]
    property color mutedTextColor: themePresets[themeIndex]["muted"]
    property color accentColor: themePresets[themeIndex]["accent"]
    property color accentSoftColor: themePresets[themeIndex]["accentSoft"]
    property color successColor: themePresets[themeIndex]["success"]
    property color warningColor: themePresets[themeIndex]["warning"]
    property color inputColor: themePresets[themeIndex]["input"]
    property color metricBlue: themePresets[themeIndex]["metricA"]
    property color metricGreen: themePresets[themeIndex]["metricB"]
    property color metricOrange: themePresets[themeIndex]["metricC"]

    function safeInt(text) {
        var value = Number(text)
        return isNaN(value) ? 0 : Math.round(value)
    }

    function safeFloat(text) {
        var value = Number(text)
        return isNaN(value) ? 0 : value
    }

    function progressRatio(value, goal) {
        if (goal <= 0) {
            return 0
        }
        return Math.max(0, Math.min(value / goal, 1))
    }

    function setTheme(index) {
        var next = Math.max(0, Math.min(index, themePresets.length - 1))
        themeIndex = next
        themeSelected(next)
        applyGraphPalette()
    }

    function cycleTheme() {
        setTheme((themeIndex + 1) % themePresets.length)
    }

    function calorieStatusText() {
        if (calories === 0) {
            return "No food entries yet"
        }
        if (calories < 1400) {
            return "Calories are still low"
        }
        if (calories <= 2400) {
            return "Calories are within a balanced range"
        }
        return "Calories are on the higher side"
    }

    function hydrationStatusText() {
        if (water >= waterGoal) {
            return "Hydration target achieved"
        }
        return String(Math.max(waterGoal - water, 0)) + " ml remaining to goal"
    }

    function sleepStatusText() {
        if (sleepHours === 0) {
            return "Sleep not logged yet"
        }
        if (sleepHours < 7) {
            return "Sleep is below the ideal target"
        }
        if (sleepHours <= 9) {
            return "Sleep duration is well balanced"
        }
        return "Sleep is above the usual target"
    }

    function bmiReferenceText() {
        if (bodyMassIndex <= 0) {
            return "Reference: Pending"
        }
        if (bodyMassIndex >= 18.5 && bodyMassIndex <= 24.9) {
            return "Reference: Normal"
        }
        if (bodyMassIndex < 18.5) {
            return "Reference: Below normal"
        }
        return "Reference: Above normal"
    }

    function bmiReferenceAccentColor() {
        if (bodyMassIndex <= 0) {
            return accentColor
        }
        return bodyMassIndex >= 18.5 && bodyMassIndex <= 24.9 ? successColor : warningColor
    }

    function hydrationReferenceText() {
        if (water <= 0) {
            return "Reference: Pending"
        }
        if (water >= waterGoal) {
            return "Reference: Optimal"
        }
        if (water >= Math.round(waterGoal * 0.7)) {
            return "Reference: Near optimal"
        }
        return "Reference: Below optimal"
    }

    function hydrationReferenceAccentColor() {
        if (water <= 0) {
            return accentColor
        }
        return water >= waterGoal ? successColor : warningColor
    }

    function smartCorrelationText() {
        if (steps > 9000 && sleepHours > 0 && sleepHours < 7) {
            return "High activity detected with low recovery. Prioritize 1 extra hour of sleep tonight."
        }
        if (water > 0 && water < Math.round(waterGoal * 0.7) && bodyMassIndex >= 25) {
            return "Low hydration is appearing alongside an elevated BMI pattern. Increase water intake and reduce sugary beverages today."
        }
        if (calories > 2200 && steps > 0 && steps < 5000) {
            return "Energy intake is outpacing movement. Add a brisk walk or lighten the evening meal to restore balance."
        }
        if (sleepHours >= 7 && sleepHours <= 9 && water >= waterGoal) {
            return "Recovery and hydration are aligned. Keep the same routine to support steady daily performance."
        }
        if (steps >= stepGoal && water >= waterGoal) {
            return "Movement and hydration are both on target. Maintain recovery habits to sustain this trend."
        }
        return "Log at least two lifestyle metrics to unlock a stronger trend correlation."
    }

    function reportSummaryText() {
        var selectedCondition = diseaseBox.currentText ? diseaseBox.currentText : "General Wellness"
        var reportDate = Qt.formatDateTime(new Date(), "dd MMM yyyy")
        var bmiText = bodyMassIndex > 0 ? bodyMassIndex.toFixed(2) + " (" + bmiStatus + ")" : "Not calculated"

        return root.appName + "\n"
            + "Report Date: " + reportDate + "\n"
            + "Profile: " + username + ", Age " + (safeInt(ageField.text) > 0 ? safeInt(ageField.text) : userAge) + "\n"
            + "Selected Focus: " + selectedCondition + "\n\n"
            + "AI Health Score: " + aiScore + " - " + aiStatus + "\n"
            + "Priority: " + aiPriority + "\n"
            + "BMI: " + bmiText + "\n"
            + "Calories: " + calories + " kcal - " + calorieStatusText() + "\n"
            + "Steps: " + steps + " of " + stepGoal + "\n"
            + "Water: " + water + " ml - " + hydrationStatusText() + "\n"
            + "Sleep: " + sleepHours.toFixed(1) + " hrs - " + sleepStatusText() + "\n"
            + "Correlation Insight: " + smartCorrelationText() + "\n\n"
            + "Short Conclusion:\n"
            + "The current readings show a " + aiStatus.toLowerCase()
            + " daily wellness profile. The strongest next improvements are to increase steps, maintain hydration, and follow the selected nutrition guidance consistently."
    }

    function reportActionText() {
        var lines = []

        for (var i = 0; i < coachComments.length && i < 3; i++) {
            lines.push((i + 1) + ". " + coachComments[i])
        }

        if (lines.length === 0) {
            lines.push("1. Start entering health values to generate personalized actions.")
        }

        return lines.join("\n")
    }

    function refreshFoodOptions(selectedFoodName) {
        var foods = backend.get_foods()
        foodBox.model = foods

        if (foods.length === 0) {
            return
        }

        if (!selectedFoodName) {
            if (foodBox.currentIndex < 0 || foodBox.currentIndex >= foods.length) {
                foodBox.currentIndex = 0
            }
            return
        }

        for (var i = 0; i < foods.length; i++) {
            if (String(foods[i]).toLowerCase() === selectedFoodName.toLowerCase()) {
                foodBox.currentIndex = i
                return
            }
        }
    }

    function applyGraphPalette() {
        if (!chart || !axisX || !axisY) {
            return
        }

        var chartBackground = darkMode ? "#0e1f31" : "#f8fbfe"
        var gridColor = darkMode ? "#355570" : "#d4e1ea"
        var labelColor = darkMode ? "#d6e4f1" : "#547084"
        var calorieColor = accentColor
        var stepColor = successColor
        var burnColor = warningColor
        var waterColor = darkMode ? "#7c8cff" : "#4a87ff"

        if (graphPaletteIndex === 1) {
            chartBackground = darkMode ? "#13261f" : "#f4faf7"
            gridColor = darkMode ? "#355d4d" : "#d0e5db"
            calorieColor = "#63c5da"
            stepColor = "#4ade80"
            burnColor = "#facc15"
            waterColor = "#14b8a6"
        } else if (graphPaletteIndex === 2) {
            chartBackground = darkMode ? "#2b1f1a" : "#fff9f5"
            gridColor = darkMode ? "#66504a" : "#ead7cb"
            calorieColor = "#ff8e5b"
            stepColor = "#ffbd59"
            burnColor = "#ff6d74"
            waterColor = "#4aa7ff"
        } else if (graphPaletteIndex === 3) {
            chartBackground = darkMode ? "#1e1834" : "#f7f4ff"
            gridColor = darkMode ? "#5a5490" : "#ddd6ff"
            calorieColor = "#a78bfa"
            stepColor = "#22d3ee"
            burnColor = "#f472b6"
            waterColor = "#60a5fa"
        } else if (graphPaletteIndex === 4) {
            chartBackground = darkMode ? "#192224" : "#f4f8f8"
            gridColor = darkMode ? "#4b6065" : "#d8e2e4"
            calorieColor = "#38bdf8"
            stepColor = "#34d399"
            burnColor = "#fb923c"
            waterColor = "#a3e635"
        }

        chart.backgroundColor = chartBackground
        axisX.gridLineColor = gridColor
        axisY.gridLineColor = gridColor
        axisX.labelsColor = labelColor
        axisY.labelsColor = labelColor
        caloriesSeries.color = calorieColor
        stepsSeries.color = stepColor
        burnedSeries.color = burnColor
        waterSeries.color = waterColor
    }

    function refreshGraph() {
        if (!caloriesSeries || !stepsSeries || !burnedSeries || !waterSeries) {
            return
        }

        var data = backend.get_graph_data()

        caloriesSeries.clear()
        stepsSeries.clear()
        burnedSeries.clear()
        waterSeries.clear()

        var maxY = 100
        var maxX = 5

        for (var i = 0; i < data[0].length; i++) {
            caloriesSeries.append(i + 1, data[0][i])
            maxY = Math.max(maxY, data[0][i])
        }

        for (var j = 0; j < data[1].length; j++) {
            stepsSeries.append(j + 1, data[1][j])
            maxY = Math.max(maxY, data[1][j])
        }

        for (var k = 0; k < data[2].length; k++) {
            burnedSeries.append(k + 1, data[2][k])
            maxY = Math.max(maxY, data[2][k])
        }

        for (var m = 0; m < data[3].length; m++) {
            waterSeries.append(m + 1, data[3][m])
            maxY = Math.max(maxY, data[3][m])
        }

        maxX = Math.max(maxX, data[0].length, data[1].length, data[2].length, data[3].length)
        axisX.max = maxX
        axisY.max = maxY < 100 ? 100 : maxY + 120

        applyGraphPalette()
    }

    function refreshDietPlan() {
        dietPlan = backend.diet(diseaseBox.currentText, safeInt(ageField.text))
    }

    // Keeps score, recommendations, and report text aligned with the latest user input.
    function refreshInsights() {
        var feedback = backend.health_feedback(bodyMassIndex, diseaseBox.currentText)
        aiScore = feedback["score"] ? feedback["score"] : 0
        aiStatus = feedback["status"] ? feedback["status"] : "Start logging your habits"
        aiPriority = feedback["priority"] ? feedback["priority"] : "Focus on Consistency"

        if (feedback["comments"] && feedback["comments"].length > 0) {
            coachComments = feedback["comments"]
        }

        refreshDietPlan()
    }

    function calculateBmi() {
        var weight = safeFloat(weightField.text)
        var height = safeFloat(heightField.text)

        if (weight <= 0 || height <= 0) {
            bodyMassIndex = 0
            bmiStatus = "Pending"
            refreshInsights()
            return
        }

        bodyMassIndex = backend.bmi(weight, height)
        bmiStatus = backend.bmi_category(bodyMassIndex)
        refreshInsights()
    }

    function addFoodEntry() {
        if (!foodBox.currentText) {
            return
        }

        calories = backend.add_food(foodBox.currentText)
        refreshGraph()
        refreshInsights()
    }

    function addCustomFoodEntry() {
        var foodName = String(customFoodNameField.text).trim()
        var calorieValue = safeInt(customFoodCaloriesField.text)

        if (!foodName || calorieValue <= 0) {
            return
        }

        if (backend.add_custom_food(foodName, calorieValue)) {
            refreshFoodOptions(foodName)
            customFoodNameField.clear()
            customFoodCaloriesField.clear()
        }
    }

    function addStepEntry() {
        var meterValue = safeInt(metersField.text)
        if (meterValue <= 0) {
            return
        }

        var result = backend.add_steps(meterValue)
        steps = result[0]
        burned = result[1]
        metersField.clear()
        refreshGraph()
        refreshInsights()
    }

    function addWaterEntry() {
        var waterValue = safeInt(waterField.text)
        if (waterValue <= 0) {
            return
        }

        water = backend.add_water(waterValue)
        waterField.clear()
        refreshGraph()
        refreshInsights()
    }

    function addSleepEntry() {
        var sleepValue = safeFloat(sleepField.text)
        if (sleepValue <= 0) {
            return
        }

        sleepHours = backend.add_sleep(sleepValue)
        sleepField.clear()
        refreshInsights()
    }

    Component.onCompleted: {
        refreshFoodOptions("")
        diseaseBox.model = ["General Wellness"].concat(backend.get_diseases())

        var profile = backend.current_profile()
        if (profile["username"]) {
            username = profile["username"]
        }
        if (profile["age"]) {
            userAge = profile["age"]
            ageField.text = String(profile["age"])
        }

        setTheme(initialThemeIndex)
        refreshDietPlan()
        refreshInsights()
        refreshGraph()
    }

    onThemeIndexChanged: applyGraphPalette()

    Rectangle {
        anchors.fill: parent
        color: root.windowColor
    }

    RowLayout {
        anchors.fill: parent
        anchors.margins: 18
        spacing: 18

        Sidebar {
            Layout.preferredWidth: 310
            Layout.fillHeight: true
            dark: root.darkMode
            appName: root.appName
            username: root.username
            statusLabel: root.aiStatus
            score: root.aiScore
            selectedSection: root.currentSection
            themeIndex: root.themeIndex
            navItems: root.sectionItems
            themeNames: root.themeNames
            panelColor: root.sidebarColor
            panelAltColor: root.panelAltColor
            borderColor: root.borderColor
            textColor: root.textColor
            mutedTextColor: root.mutedTextColor
            accentColor: root.accentColor
            successColor: root.successColor
            onSectionSelected: function(index) { root.currentSection = index }
            onThemeSelected: function(index) { root.setTheme(index) }
            onCycleTheme: root.cycleTheme()
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 16

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: heroContent.implicitHeight + 48
                radius: 28
                color: root.heroColor
                border.width: 1
                border.color: root.borderColor

                RowLayout {
                    id: heroContent
                    anchors.fill: parent
                    anchors.margins: 24
                    spacing: 18

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        Text {
                            Layout.fillWidth: true
                            text: root.sectionItems[root.currentSection]["title"]
                            color: root.textColor
                            font.pixelSize: 30
                            font.bold: true
                            wrapMode: Text.WordWrap
                            maximumLineCount: 2
                            elide: Text.ElideRight
                        }

                        Text {
                            Layout.fillWidth: true
                            text: root.sectionDescriptions[root.currentSection]
                            color: root.mutedTextColor
                            wrapMode: Text.WordWrap
                            font.pixelSize: 14
                        }
                    }

                    Rectangle {
                        Layout.preferredWidth: 190
                        implicitHeight: themeCardContent.implicitHeight + 28
                        Layout.alignment: Qt.AlignTop
                        radius: 20
                        color: root.accentSoftColor

                        ColumnLayout {
                            id: themeCardContent
                            anchors.fill: parent
                            anchors.margins: 14
                            spacing: 6

                            Text {
                                text: "Theme"
                                color: root.mutedTextColor
                                font.pixelSize: 12
                            }

                            Text {
                                Layout.fillWidth: true
                                text: root.themeName
                                color: root.textColor
                                font.pixelSize: 16
                                font.bold: true
                                wrapMode: Text.WordWrap
                                maximumLineCount: 2
                                elide: Text.ElideRight
                            }
                        }
                    }

                    Rectangle {
                        Layout.preferredWidth: 220
                        implicitHeight: priorityCardContent.implicitHeight + 28
                        Layout.alignment: Qt.AlignTop
                        radius: 20
                        color: root.darkMode ? "#123227" : "#e7f6ee"

                        ColumnLayout {
                            id: priorityCardContent
                            anchors.fill: parent
                            anchors.margins: 14
                            spacing: 6

                            Text {
                                text: "AI Priority"
                                color: root.mutedTextColor
                                font.pixelSize: 12
                            }

                            Text {
                                Layout.fillWidth: true
                                text: root.aiPriority
                                color: root.successColor
                                font.pixelSize: 16
                                font.bold: true
                                wrapMode: Text.WordWrap
                                maximumLineCount: 2
                                elide: Text.ElideRight
                            }
                        }
                    }
                }
            }

            StackLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                currentIndex: root.currentSection

                Item {
                    ScrollView {
                        id: overviewScroll
                        anchors.fill: parent
                        clip: true
                        contentWidth: availableWidth
                        contentHeight: overviewContent.implicitHeight
                        rightPadding: 8
                        bottomPadding: root.mainScrollBottomPadding
                        ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                        ScrollBar.vertical.policy: ScrollBar.AsNeeded

                        ColumnLayout {
                            id: overviewContent
                            width: overviewScroll.availableWidth
                            spacing: root.sectionSpacing

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: root.sectionSpacing

                                Rectangle {
                                    Layout.fillWidth: true
                                    implicitHeight: overviewWelcomeContent.implicitHeight + 40
                                    radius: root.cardRadius
                                    color: root.panelColor
                                    border.width: 1
                                    border.color: root.borderColor

                                    ColumnLayout {
                                        id: overviewWelcomeContent
                                        anchors.fill: parent
                                        anchors.margins: root.cardPadding
                                        spacing: 16

                                        Text {
                                            Layout.fillWidth: true
                                            text: "Welcome back, " + root.username
                                            color: root.textColor
                                            font.pixelSize: 28
                                            font.bold: true
                                            wrapMode: Text.WordWrap
                                            maximumLineCount: 2
                                            elide: Text.ElideRight
                                        }

                                        Text {
                                            Layout.fillWidth: true
                                            text: "This science-focused dashboard keeps your daily metrics, preventive guidance, and nutrition plan aligned in one place."
                                            color: root.mutedTextColor
                                            wrapMode: Text.WordWrap
                                            font.pixelSize: 14
                                        }

                                        Rectangle {
                                            Layout.fillWidth: true
                                            implicitHeight: dailyGoalContent.implicitHeight + 32
                                            radius: 20
                                            color: root.panelAltColor
                                            border.width: 1
                                            border.color: root.borderColor

                                            ColumnLayout {
                                                id: dailyGoalContent
                                                anchors.fill: parent
                                                anchors.margins: 16
                                                spacing: 8

                                                Text {
                                                    Layout.fillWidth: true
                                                    text: "Daily goal progress"
                                                    color: root.textColor
                                                    font.pixelSize: 16
                                                    font.bold: true
                                                }

                                                Item {
                                                    Layout.preferredHeight: 8
                                                }

                                                ColumnLayout {
                                                    Layout.fillWidth: true
                                                    spacing: 8

                                                    Text {
                                                        Layout.fillWidth: true
                                                        text: "Steps " + root.steps + " / " + root.stepGoal
                                                        color: root.mutedTextColor
                                                        font.pixelSize: 13
                                                        wrapMode: Text.WordWrap
                                                        maximumLineCount: 2
                                                        elide: Text.ElideRight
                                                    }

                                                    Rectangle {
                                                        Layout.fillWidth: true
                                                        height: 8
                                                        radius: 4
                                                        color: root.darkMode ? "#183044" : "#dfe9ef"

                                                        Rectangle {
                                                            width: Math.min(parent.width, parent.width * root.progressRatio(root.steps, root.stepGoal))
                                                            height: parent.height
                                                            radius: 4
                                                            color: "#3bc5a4"

                                                            Behavior on width {
                                                                NumberAnimation {
                                                                    duration: 600
                                                                    easing.type: Easing.OutCubic
                                                                }
                                                            }
                                                        }
                                                    }
                                                }

                                                ColumnLayout {
                                                    Layout.fillWidth: true
                                                    spacing: 8

                                                    Text {
                                                        Layout.fillWidth: true
                                                        text: "Water " + root.water + " ml / " + root.waterGoal + " ml"
                                                        color: root.mutedTextColor
                                                        font.pixelSize: 13
                                                        wrapMode: Text.WordWrap
                                                        maximumLineCount: 2
                                                        elide: Text.ElideRight
                                                    }

                                                    Rectangle {
                                                        Layout.fillWidth: true
                                                        height: 8
                                                        radius: 4
                                                        color: root.darkMode ? "#183044" : "#dfe9ef"

                                                        Rectangle {
                                                            width: Math.min(parent.width, parent.width * root.progressRatio(root.water, root.waterGoal))
                                                            height: parent.height
                                                            radius: 4
                                                            color: "#5aa7ff"

                                                            Behavior on width {
                                                                NumberAnimation {
                                                                    duration: 600
                                                                    easing.type: Easing.OutCubic
                                                                }
                                                            }
                                                        }
                                                    }
                                                }

                                                ColumnLayout {
                                                    Layout.fillWidth: true
                                                    spacing: 8

                                                    Text {
                                                        Layout.fillWidth: true
                                                        text: "Sleep " + root.sleepHours.toFixed(1) + " hrs / " + root.sleepGoal + " hrs"
                                                        color: root.mutedTextColor
                                                        font.pixelSize: 13
                                                        wrapMode: Text.WordWrap
                                                        maximumLineCount: 2
                                                        elide: Text.ElideRight
                                                    }

                                                    Rectangle {
                                                        Layout.fillWidth: true
                                                        height: 8
                                                        radius: 4
                                                        color: root.darkMode ? "#183044" : "#dfe9ef"

                                                        Rectangle {
                                                            width: Math.min(parent.width, parent.width * root.progressRatio(root.sleepHours, root.sleepGoal))
                                                            height: parent.height
                                                            radius: 4
                                                            color: "#f4b15d"

                                                            Behavior on width {
                                                                NumberAnimation {
                                                                    duration: 600
                                                                    easing.type: Easing.OutCubic
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }

                                Rectangle {
                                    Layout.preferredWidth: 290
                                    implicitHeight: aiScoreCardContent.implicitHeight + 40
                                    Layout.alignment: Qt.AlignTop
                                    radius: root.cardRadius
                                    color: root.accentSoftColor
                                    border.width: 1
                                    border.color: root.borderColor

                                    ColumnLayout {
                                        id: aiScoreCardContent
                                        anchors.fill: parent
                                        anchors.margins: root.cardPadding
                                        spacing: 10

                                        Text {
                                            Layout.fillWidth: true
                                            text: "AI Health Score"
                                            color: root.mutedTextColor
                                            font.pixelSize: 14
                                            font.bold: true
                                        }

                                        Text {
                                            Layout.fillWidth: true
                                            text: String(root.aiScore)
                                            color: root.textColor
                                            font.pixelSize: 62
                                            font.bold: true
                                        }

                                        Text {
                                            Layout.fillWidth: true
                                            text: root.aiStatus
                                            color: root.successColor
                                            font.pixelSize: 18
                                            font.bold: true
                                            wrapMode: Text.WordWrap
                                            maximumLineCount: 3
                                            elide: Text.ElideRight
                                        }

                                        Text {
                                            Layout.fillWidth: true
                                            text: "Use the sidebar to move between data entry, analytics, and the short report section."
                                            color: root.textColor
                                            wrapMode: Text.WordWrap
                                            font.pixelSize: 13
                                        }
                                    }
                                }
                            }

                            GridLayout {
                                Layout.fillWidth: true
                                columns: width > 1050 ? 3 : 2
                                rowSpacing: root.sectionSpacing
                                columnSpacing: root.sectionSpacing

                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 136
                                    radius: root.cardRadius
                                    color: root.metricBlue
                                    border.width: 1
                                    border.color: root.borderColor

                                    RowLayout {
                                        anchors.fill: parent
                                        anchors.margins: 18
                                        spacing: 14

                                        Image {
                                            source: "../assets/icons/calorie.png"
                                            Layout.preferredWidth: 42
                                            Layout.preferredHeight: 42
                                            fillMode: Image.PreserveAspectFit
                                        }

                                        ColumnLayout {
                                            Layout.fillWidth: true
                                            spacing: 5

                                            Text {
                                                text: "Calories"
                                                color: root.mutedTextColor
                                                font.pixelSize: 13
                                            }

                                            Text {
                                                text: root.calories + " kcal"
                                                color: root.textColor
                                                font.pixelSize: 26
                                                font.bold: true
                                            }

                                            Text {
                                                Layout.fillWidth: true
                                                text: root.calorieStatusText()
                                                color: root.mutedTextColor
                                                font.pixelSize: 12
                                                wrapMode: Text.WordWrap
                                                maximumLineCount: 2
                                                elide: Text.ElideRight
                                            }
                                        }
                                    }
                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 136
                                    radius: root.cardRadius
                                    color: root.metricGreen
                                    border.width: 1
                                    border.color: root.borderColor

                                    RowLayout {
                                        anchors.fill: parent
                                        anchors.margins: 18
                                        spacing: 14

                                        Image {
                                            source: "../assets/icons/steps.png"
                                            Layout.preferredWidth: 42
                                            Layout.preferredHeight: 42
                                            fillMode: Image.PreserveAspectFit
                                        }

                                        ColumnLayout {
                                            Layout.fillWidth: true
                                            spacing: 5

                                            Text {
                                                text: "Steps"
                                                color: root.mutedTextColor
                                                font.pixelSize: 13
                                            }

                                            Text {
                                                text: String(root.steps)
                                                color: root.textColor
                                                font.pixelSize: 26
                                                font.bold: true
                                            }

                                            Text {
                                                Layout.fillWidth: true
                                                text: "Movement progress today"
                                                color: root.mutedTextColor
                                                font.pixelSize: 12
                                                wrapMode: Text.WordWrap
                                                maximumLineCount: 2
                                                elide: Text.ElideRight
                                            }
                                        }
                                    }
                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 136
                                    radius: root.cardRadius
                                    color: root.metricOrange
                                    border.width: 1
                                    border.color: root.borderColor

                                    RowLayout {
                                        anchors.fill: parent
                                        anchors.margins: 18
                                        spacing: 14

                                        Image {
                                            source: "../assets/icons/water.png"
                                            Layout.preferredWidth: 42
                                            Layout.preferredHeight: 42
                                            fillMode: Image.PreserveAspectFit
                                        }

                                        ColumnLayout {
                                            Layout.fillWidth: true
                                            spacing: 6

                                            RowLayout {
                                                Layout.fillWidth: true
                                                spacing: 8

                                                Text {
                                                    text: "Water"
                                                    color: root.mutedTextColor
                                                    font.pixelSize: 13
                                                }

                                                Rectangle {
                                                    radius: 10
                                                    color: root.panelAltColor
                                                    border.width: 1
                                                    border.color: root.hydrationReferenceAccentColor()
                                                    implicitWidth: hydrationReferenceLabel.implicitWidth + 16
                                                    implicitHeight: hydrationReferenceLabel.implicitHeight + 8

                                                    Text {
                                                        id: hydrationReferenceLabel
                                                        anchors.centerIn: parent
                                                        text: root.hydrationReferenceText()
                                                        color: root.hydrationReferenceAccentColor()
                                                        font.pixelSize: 11
                                                        font.bold: true
                                                    }
                                                }
                                            }

                                            Text {
                                                text: root.water + " ml"
                                                color: root.textColor
                                                font.pixelSize: 26
                                                font.bold: true
                                            }

                                            Text {
                                                Layout.fillWidth: true
                                                text: root.hydrationStatusText()
                                                color: root.mutedTextColor
                                                font.pixelSize: 12
                                                wrapMode: Text.WordWrap
                                                maximumLineCount: 2
                                                elide: Text.ElideRight
                                            }
                                        }
                                    }
                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 136
                                    radius: root.cardRadius
                                    color: root.metricBlue
                                    border.width: 1
                                    border.color: root.borderColor

                                    ColumnLayout {
                                        anchors.fill: parent
                                        anchors.margins: 18
                                        spacing: 6

                                        Text {
                                            text: "Calories Burned"
                                            color: root.mutedTextColor
                                            font.pixelSize: 13
                                        }

                                        Text {
                                            text: root.burned + " kcal"
                                            color: root.textColor
                                            font.pixelSize: 26
                                            font.bold: true
                                        }

                                            Text {
                                                Layout.fillWidth: true
                                                text: "Estimated from walking distance"
                                                color: root.mutedTextColor
                                                font.pixelSize: 12
                                                wrapMode: Text.WordWrap
                                                maximumLineCount: 2
                                                elide: Text.ElideRight
                                            }
                                    }
                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 136
                                    radius: root.cardRadius
                                    color: root.metricGreen
                                    border.width: 1
                                    border.color: root.borderColor

                                    ColumnLayout {
                                        anchors.fill: parent
                                        anchors.margins: 18
                                        spacing: 6

                                        Text {
                                            text: "Sleep"
                                            color: root.mutedTextColor
                                            font.pixelSize: 13
                                        }

                                        Text {
                                            text: root.sleepHours.toFixed(1) + " hrs"
                                            color: root.textColor
                                            font.pixelSize: 26
                                            font.bold: true
                                        }

                                            Text {
                                                Layout.fillWidth: true
                                                text: root.sleepStatusText()
                                                color: root.mutedTextColor
                                                font.pixelSize: 12
                                                wrapMode: Text.WordWrap
                                                maximumLineCount: 2
                                                elide: Text.ElideRight
                                            }
                                    }
                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 184
                                    radius: root.cardRadius
                                    color: root.metricOrange
                                    border.width: 1
                                    border.color: root.borderColor

                                    ColumnLayout {
                                        anchors.fill: parent
                                        anchors.margins: 18
                                        spacing: 6

                                        RowLayout {
                                            Layout.fillWidth: true
                                            spacing: 8

                                            Text {
                                                text: "BMI"
                                                color: root.mutedTextColor
                                                font.pixelSize: 13
                                            }

                                            Rectangle {
                                                radius: 10
                                                color: root.panelAltColor
                                                border.width: 1
                                                border.color: root.bmiReferenceAccentColor()
                                                implicitWidth: bmiReferenceLabel.implicitWidth + 16
                                                implicitHeight: bmiReferenceLabel.implicitHeight + 8

                                                Text {
                                                    id: bmiReferenceLabel
                                                    anchors.centerIn: parent
                                                    text: root.bmiReferenceText()
                                                    color: root.bmiReferenceAccentColor()
                                                    font.pixelSize: 11
                                                    font.bold: true
                                                }
                                            }
                                        }

                                        Text {
                                            text: root.bodyMassIndex > 0 ? root.bodyMassIndex.toFixed(1) : "--"
                                            color: root.textColor
                                            font.pixelSize: 26
                                            font.bold: true
                                        }

                                        Item {
                                            Layout.preferredHeight: 36
                                        }

                                            Text {
                                                Layout.fillWidth: true
                                                text: root.bmiStatus
                                                color: root.warningColor
                                                font.pixelSize: 12
                                                font.bold: true
                                                wrapMode: Text.WordWrap
                                                maximumLineCount: 2
                                                elide: Text.ElideRight
                                            }
                                    }
                                }
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: root.sectionSpacing

                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 230
                                    radius: root.cardRadius
                                    color: root.panelColor
                                    border.width: 1
                                    border.color: root.borderColor

                                    ColumnLayout {
                                        anchors.fill: parent
                                        anchors.margins: root.cardPadding
                                        spacing: 10

                                        Text {
                                            text: "Coach preview"
                                            color: root.textColor
                                            font.pixelSize: 18
                                            font.bold: true
                                        }

                                        Repeater {
                                            model: root.coachComments.slice(0, 3)

                                            delegate: Rectangle {
                                                Layout.fillWidth: true
                                                implicitHeight: noteText.implicitHeight + 18
                                                radius: 16
                                                color: root.panelAltColor
                                                border.width: 1
                                                border.color: root.borderColor

                                                Text {
                                                    id: noteText
                                                    anchors.fill: parent
                                                    anchors.margins: 12
                                                    text: "- " + modelData
                                                    color: root.textColor
                                                    wrapMode: Text.WordWrap
                                                    font.pixelSize: 13
                                                }
                                            }
                                        }
                                    }
                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 230
                                    radius: root.cardRadius
                                    color: root.panelColor
                                    border.width: 1
                                    border.color: root.borderColor

                                    ColumnLayout {
                                        anchors.fill: parent
                                        anchors.margins: root.cardPadding
                                        spacing: 10

                                        Text {
                                            text: "Report preview"
                                            color: root.textColor
                                            font.pixelSize: 18
                                            font.bold: true
                                        }

                                        Text {
                                            Layout.fillWidth: true
                                                text: "A short health summary is available in the Report section with conclusion text and next actions."
                                                color: root.mutedTextColor
                                                wrapMode: Text.WordWrap
                                                font.pixelSize: 13
                                        }

                                        Rectangle {
                                            Layout.fillWidth: true
                                            radius: 18
                                            color: root.panelAltColor

                                            Text {
                                                anchors.fill: parent
                                                anchors.margins: 14
                                                text: root.reportSummaryText()
                                                color: root.textColor
                                                wrapMode: Text.WordWrap
                                                elide: Text.ElideRight
                                                maximumLineCount: 6
                                                font.pixelSize: 13
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }

                Item {
                    ScrollView {
                        id: dailyScroll
                        anchors.fill: parent
                        clip: true
                        contentWidth: availableWidth
                        contentHeight: dailyContent.implicitHeight
                        rightPadding: 8
                        bottomPadding: root.mainScrollBottomPadding
                        ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                        ScrollBar.vertical.policy: ScrollBar.AsNeeded

                        ColumnLayout {
                            id: dailyContent
                            width: dailyScroll.availableWidth
                            spacing: root.sectionSpacing

                            GridLayout {
                                Layout.fillWidth: true
                                columns: width > 980 ? 2 : 1
                                rowSpacing: root.sectionSpacing
                                columnSpacing: root.sectionSpacing

                                Rectangle {
                                    Layout.fillWidth: true
                                    implicitHeight: movementInputsContent.implicitHeight + 40
                                    radius: root.cardRadius
                                    color: root.panelColor
                                    border.width: 1
                                    border.color: root.borderColor

                                    ColumnLayout {
                                        id: movementInputsContent
                                        anchors.fill: parent
                                        anchors.margins: root.cardPadding
                                        spacing: 16

                                        Text {
                                            text: "Movement, hydration, and sleep"
                                            color: root.textColor
                                            font.pixelSize: 20
                                            font.bold: true
                                        }

                                        Text {
                                            Layout.fillWidth: true
                                            text: "Aligned input rows keep the data entry cleaner and easier to review."
                                            color: root.mutedTextColor
                                            wrapMode: Text.WordWrap
                                            font.pixelSize: 13
                                        }

                                        RowLayout {
                                            Layout.fillWidth: true
                                            spacing: 10

                                            AlignedTextField {
                                                id: metersField
                                                Layout.fillWidth: true
                                                placeholderText: "Meters walked"
                                                validator: IntValidator { bottom: 1; top: 100000 }
                                                labelColor: root.textColor
                                                hintColor: root.mutedTextColor
                                                fillColor: root.inputColor
                                                strokeColor: root.borderColor
                                                focusStrokeColor: root.accentColor
                                            }

                                            AlignedButton {
                                                id: addStepsButton
                                                Layout.preferredWidth: 140
                                                text: "Add Steps"
                                                labelSize: 14
                                                fillColor: "#18a068"
                                                onClicked: root.addStepEntry()
                                            }
                                        }

                                        RowLayout {
                                            Layout.fillWidth: true
                                            spacing: 10

                                            AlignedTextField {
                                                id: waterField
                                                Layout.fillWidth: true
                                                placeholderText: "Water in ml"
                                                validator: IntValidator { bottom: 1; top: 2500 }
                                                labelColor: root.textColor
                                                hintColor: root.mutedTextColor
                                                fillColor: root.inputColor
                                                strokeColor: root.borderColor
                                                focusStrokeColor: root.accentColor
                                            }

                                            AlignedButton {
                                                id: addWaterButton
                                                Layout.preferredWidth: 140
                                                text: "Add Water"
                                                labelSize: 14
                                                fillColor: "#2988ff"
                                                onClicked: root.addWaterEntry()
                                            }
                                        }

                                        RowLayout {
                                            Layout.fillWidth: true
                                            spacing: 10

                                            AlignedTextField {
                                                id: sleepField
                                                Layout.fillWidth: true
                                                placeholderText: "Sleep hours"
                                                validator: DoubleValidator { bottom: 0.1; top: 12.0; decimals: 1 }
                                                labelColor: root.textColor
                                                hintColor: root.mutedTextColor
                                                fillColor: root.inputColor
                                                strokeColor: root.borderColor
                                                focusStrokeColor: root.accentColor
                                            }

                                            AlignedButton {
                                                id: addSleepButton
                                                Layout.preferredWidth: 140
                                                text: "Add Sleep"
                                                labelSize: 14
                                                fillColor: "#f39b4a"
                                                onClicked: root.addSleepEntry()
                                            }
                                        }

                                        Rectangle {
                                            Layout.fillWidth: true
                                            implicitHeight: quickNoteText.implicitHeight + 28
                                            radius: 18
                                            color: root.panelAltColor
                                            border.width: 1
                                            border.color: root.borderColor

                                            Text {
                                                id: quickNoteText
                                                anchors.fill: parent
                                                anchors.margins: 14
                                                text: "Quick note: enter distance in meters, water in milliliters, and sleep in hours. Each entry refreshes the AI score and the report."
                                                color: root.textColor
                                                wrapMode: Text.WordWrap
                                                font.pixelSize: 13
                                            }
                                        }
                                    }
                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    implicitHeight: bmiRecoveryContent.implicitHeight + 32
                                    radius: root.cardRadius
                                    color: root.panelColor
                                    border.width: 1
                                    border.color: root.borderColor

                                    ColumnLayout {
                                        id: bmiRecoveryContent
                                        anchors.fill: parent
                                        anchors.margins: root.cardPadding
                                        spacing: 16

                                        Text {
                                            text: "BMI and recovery"
                                            color: root.textColor
                                            font.pixelSize: 20
                                            font.bold: true
                                        }

                                        RowLayout {
                                            Layout.fillWidth: true
                                            spacing: 10

                                            AlignedTextField {
                                                id: weightField
                                                Layout.fillWidth: true
                                                placeholderText: "Weight (kg)"
                                                validator: DoubleValidator { bottom: 1.0; top: 300.0; decimals: 1 }
                                                labelColor: root.textColor
                                                hintColor: root.mutedTextColor
                                                fillColor: root.inputColor
                                                strokeColor: root.borderColor
                                                focusStrokeColor: root.accentColor
                                            }

                                            AlignedTextField {
                                                id: heightField
                                                Layout.fillWidth: true
                                                placeholderText: "Height (cm)"
                                                validator: DoubleValidator { bottom: 50.0; top: 250.0; decimals: 1 }
                                                onAccepted: root.calculateBmi()
                                                labelColor: root.textColor
                                                hintColor: root.mutedTextColor
                                                fillColor: root.inputColor
                                                strokeColor: root.borderColor
                                                focusStrokeColor: root.accentColor
                                            }
                                        }

                                        RowLayout {
                                            Layout.fillWidth: true
                                            spacing: 12

                                            AlignedButton {
                                                id: calculateBmiButton
                                                Layout.preferredWidth: 180
                                                Layout.alignment: Qt.AlignTop
                                                text: "Calculate BMI"
                                                labelSize: 14
                                                fillColor: "#8b63ff"
                                                onClicked: root.calculateBmi()
                                            }

                                            Rectangle {
                                                Layout.fillWidth: true
                                                implicitHeight: bmiResultContent.implicitHeight + 28
                                                radius: 18
                                                color: root.panelAltColor
                                                border.width: 1
                                                border.color: root.borderColor

                                                ColumnLayout {
                                                    id: bmiResultContent
                                                    anchors.fill: parent
                                                    anchors.margins: 14
                                                    spacing: 10

                                                    RowLayout {
                                                        Layout.fillWidth: true
                                                        spacing: 10

                                                        Text {
                                                            Layout.fillWidth: true
                                                            text: root.bodyMassIndex > 0
                                                                ? root.bodyMassIndex.toFixed(2)
                                                                : "BMI pending"
                                                            color: root.warningColor
                                                            font.pixelSize: 18
                                                            font.bold: true
                                                            wrapMode: Text.WordWrap
                                                            maximumLineCount: 2
                                                            elide: Text.ElideRight
                                                        }

                                                        Rectangle {
                                                            visible: root.bodyMassIndex > 0
                                                            radius: 11
                                                            color: root.panelColor
                                                            border.width: 1
                                                            border.color: root.bmiReferenceAccentColor()
                                                            implicitWidth: bmiRecoveryReferenceLabel.implicitWidth + 18
                                                            implicitHeight: bmiRecoveryReferenceLabel.implicitHeight + 10

                                                            Text {
                                                                id: bmiRecoveryReferenceLabel
                                                                anchors.centerIn: parent
                                                                text: root.bmiReferenceText()
                                                                color: root.bmiReferenceAccentColor()
                                                                font.pixelSize: 11
                                                                font.bold: true
                                                            }
                                                        }
                                                    }

                                                    Text {
                                                        Layout.fillWidth: true
                                                        text: root.bodyMassIndex > 0
                                                            ? root.bmiStatus
                                                            : "Enter height and weight to calculate BMI"
                                                        color: root.warningColor
                                                        font.pixelSize: 13
                                                        font.bold: true
                                                        wrapMode: Text.WordWrap
                                                    }

                                                    Text {
                                                        Layout.fillWidth: true
                                                        text: "Balanced sleep, hydration, and BMI tracking make the report section more scientifically meaningful."
                                                        color: root.mutedTextColor
                                                        wrapMode: Text.WordWrap
                                                        font.pixelSize: 13
                                                    }
                                                }
                                            }
                                        }

                                        Rectangle {
                                            Layout.fillWidth: true
                                            implicitHeight: recoverySnapshotContent.implicitHeight + 28
                                            radius: 18
                                            color: root.panelAltColor
                                            border.width: 1
                                            border.color: root.borderColor

                                            ColumnLayout {
                                                id: recoverySnapshotContent
                                                anchors.fill: parent
                                                anchors.margins: 14
                                                spacing: 8

                                                Text {
                                                    text: "Recovery snapshot"
                                                    color: root.textColor
                                                    font.pixelSize: 15
                                                    font.bold: true
                                                }

                                                Text {
                                                    Layout.fillWidth: true
                                                    text: "Sleep status: " + root.sleepStatusText()
                                                    color: root.mutedTextColor
                                                    font.pixelSize: 13
                                                    wrapMode: Text.WordWrap
                                                    maximumLineCount: 2
                                                    elide: Text.ElideRight
                                                }

                                                Text {
                                                    Layout.fillWidth: true
                                                    text: "Hydration status: " + root.hydrationStatusText()
                                                    color: root.mutedTextColor
                                                    wrapMode: Text.WordWrap
                                                    font.pixelSize: 13
                                                }

                                                Rectangle {
                                                    radius: 11
                                                    color: root.panelColor
                                                    border.width: 1
                                                    border.color: root.hydrationReferenceAccentColor()
                                                    implicitWidth: hydrationRecoveryReferenceLabel.implicitWidth + 18
                                                    implicitHeight: hydrationRecoveryReferenceLabel.implicitHeight + 10

                                                    Text {
                                                        id: hydrationRecoveryReferenceLabel
                                                        anchors.centerIn: parent
                                                        text: root.hydrationReferenceText()
                                                        color: root.hydrationReferenceAccentColor()
                                                        font.pixelSize: 11
                                                        font.bold: true
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }

                Item {
                    ScrollView {
                        id: nutritionScroll
                        anchors.fill: parent
                        clip: true
                        contentWidth: availableWidth
                        contentHeight: nutritionContent.implicitHeight
                        rightPadding: 8
                        bottomPadding: root.mainScrollBottomPadding
                        ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                        ScrollBar.vertical.policy: ScrollBar.AsNeeded

                        ColumnLayout {
                            id: nutritionContent
                            width: nutritionScroll.availableWidth
                            spacing: root.sectionSpacing

                            GridLayout {
                                Layout.fillWidth: true
                                columns: width > 980 ? 2 : 1
                                rowSpacing: root.sectionSpacing
                                columnSpacing: root.sectionSpacing

                                Rectangle {
                                    Layout.fillWidth: true
                                    implicitHeight: foodLoggingContent.implicitHeight + (root.cardPadding * 2)
                                    radius: root.cardRadius
                                    color: root.panelColor
                                    border.width: 1
                                    border.color: root.borderColor

                                    ColumnLayout {
                                        id: foodLoggingContent
                                        anchors.fill: parent
                                        anchors.margins: root.cardPadding
                                        spacing: 8

                                        Text {
                                            text: "Food logging"
                                            color: root.textColor
                                            font.pixelSize: 20
                                            font.bold: true
                                        }

                                        Text {
                                            Layout.fillWidth: true
                                            text: "Keep meal entry controls aligned in one place so the nutrition workflow feels cleaner."
                                            color: root.mutedTextColor
                                            wrapMode: Text.WordWrap
                                            font.pixelSize: 13
                                        }

                                        AlignedComboBox {
                                            id: foodBox
                                            Layout.fillWidth: true
                                            font.pixelSize: 14
                                            labelColor: root.textColor
                                            fillColor: root.inputColor
                                            strokeColor: root.borderColor
                                            focusStrokeColor: root.accentColor
                                        }

                                        AlignedButton {
                                            id: addFoodButton
                                            Layout.preferredWidth: 150
                                            text: "Add Food"
                                            labelSize: 14
                                            fillColor: root.accentColor
                                            onClicked: root.addFoodEntry()
                                        }

                                        ColumnLayout {
                                            Layout.fillWidth: true
                                            spacing: 10

                                            Text {
                                                text: "Custom Food"
                                                color: root.textColor
                                                font.pixelSize: 15
                                                font.bold: true
                                            }

                                            RowLayout {
                                                Layout.fillWidth: true
                                                spacing: 10

                                                AlignedTextField {
                                                    id: customFoodNameField
                                                    Layout.fillWidth: true
                                                    placeholderText: "Food Name"
                                                    labelColor: root.textColor
                                                    hintColor: root.mutedTextColor
                                                    fillColor: root.inputColor
                                                    strokeColor: root.borderColor
                                                    focusStrokeColor: root.accentColor
                                                }

                                                AlignedTextField {
                                                    id: customFoodCaloriesField
                                                    Layout.preferredWidth: 150
                                                    placeholderText: "Calories"
                                                    validator: IntValidator { bottom: 1; top: 5000 }
                                                    labelColor: root.textColor
                                                    hintColor: root.mutedTextColor
                                                    fillColor: root.inputColor
                                                    strokeColor: root.borderColor
                                                    focusStrokeColor: root.accentColor
                                                    onAccepted: root.addCustomFoodEntry()
                                                }

                                                AlignedButton {
                                                    id: saveCustomFoodButton
                                                    Layout.preferredWidth: 140
                                                    text: "Save Food"
                                                    labelSize: 14
                                                    fillColor: root.accentColor
                                                    onClicked: root.addCustomFoodEntry()
                                                }
                                            }
                                        }

                                        Rectangle {
                                            Layout.fillWidth: true
                                            implicitHeight: dailyCalorieIntakeContent.implicitHeight + 28
                                            radius: 18
                                            color: root.panelAltColor
                                            border.width: 1
                                            border.color: root.borderColor

                                            ColumnLayout {
                                                id: dailyCalorieIntakeContent
                                                anchors.fill: parent
                                                anchors.margins: 14
                                                spacing: 6

                                                Text {
                                                    text: "Daily calorie intake"
                                                    color: root.textColor
                                                    font.pixelSize: 15
                                                    font.bold: true
                                                }

                                                Item {
                                                    Layout.preferredHeight: 12
                                                }

                                                Text {
                                                    text: root.calories + " kcal"
                                                    color: root.textColor
                                                    font.pixelSize: 24
                                                    font.bold: true
                                                }

                                                Text {
                                                    Layout.fillWidth: true
                                                    text: root.calorieStatusText()
                                                    color: root.mutedTextColor
                                                    font.pixelSize: 13
                                                    wrapMode: Text.WordWrap
                                                    maximumLineCount: 2
                                                    elide: Text.ElideRight
                                                }
                                            }
                                        }
                                    }
                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    implicitHeight: dietGuidanceContent.implicitHeight + (root.cardPadding * 2)
                                    radius: root.cardRadius
                                    color: root.panelColor
                                    border.width: 1
                                    border.color: root.borderColor

                                    ColumnLayout {
                                        id: dietGuidanceContent
                                        anchors.fill: parent
                                        anchors.margins: root.cardPadding
                                        spacing: 8

                                        Text {
                                            text: "Disease-aware diet guidance"
                                            color: root.textColor
                                            font.pixelSize: 20
                                            font.bold: true
                                        }

                                        Item {
                                            Layout.preferredHeight: 8
                                        }

                                        RowLayout {
                                            Layout.fillWidth: true
                                            spacing: 10

                                            AlignedComboBox {
                                                id: diseaseBox
                                                Layout.fillWidth: true
                                                font.pixelSize: 14
                                                labelColor: root.textColor
                                                fillColor: root.inputColor
                                                strokeColor: root.borderColor
                                                focusStrokeColor: root.accentColor
                                                onActivated: {
                                                    root.refreshDietPlan()
                                                    root.refreshInsights()
                                                }
                                            }

                                            AlignedTextField {
                                                id: ageField
                                                Layout.preferredWidth: 120
                                                placeholderText: "Age"
                                                validator: IntValidator { bottom: 1; top: 120 }
                                                labelColor: root.textColor
                                                hintColor: root.mutedTextColor
                                                fillColor: root.inputColor
                                                strokeColor: root.borderColor
                                                focusStrokeColor: root.accentColor
                                                onTextChanged: {
                                                    root.refreshDietPlan()
                                                    root.refreshInsights()
                                                }
                                            }
                                        }

                                        Rectangle {
                                            Layout.fillWidth: true
                                            implicitHeight: Math.max(220, dietPlanText.contentHeight + 28)
                                            Layout.preferredHeight: Math.max(220, dietPlanText.contentHeight + 28)
                                            radius: 18
                                            color: root.panelAltColor
                                            border.width: 1
                                            border.color: root.borderColor

                                            TextArea {
                                                id: dietPlanText
                                                anchors.fill: parent
                                                anchors.margins: 14
                                                text: root.dietPlan
                                                readOnly: true
                                                wrapMode: TextEdit.Wrap
                                                color: root.textColor
                                                font.pixelSize: 13
                                                background: Rectangle {
                                                    color: "transparent"
                                                }
                                            }
                                        }
                                    }
                                }
                            }

                            Rectangle {
                                Layout.fillWidth: true
                                implicitHeight: aiCoachCommentsContent.implicitHeight + (root.cardPadding * 2)
                                radius: root.cardRadius
                                color: root.panelColor
                                border.width: 1
                                border.color: root.borderColor

                                ColumnLayout {
                                    id: aiCoachCommentsContent
                                    anchors.fill: parent
                                    anchors.margins: root.cardPadding
                                    spacing: 8

                                    Text {
                                        text: "AI coach comments"
                                        color: root.textColor
                                        font.pixelSize: 20
                                        font.bold: true
                                    }

                                    Item {
                                        Layout.preferredHeight: 8
                                    }

                                    Text {
                                        Layout.fillWidth: true
                                        text: "Latest coaching stays separated for easier reading between the section title and each recommendation."
                                        color: root.mutedTextColor
                                        wrapMode: Text.WordWrap
                                        font.pixelSize: 13
                                    }

                                    Repeater {
                                        model: root.coachComments

                                        delegate: Rectangle {
                                            Layout.fillWidth: true
                                            implicitHeight: coachText.implicitHeight + 20
                                            radius: 16
                                            color: root.panelAltColor
                                            border.width: 1
                                            border.color: root.borderColor

                                            Text {
                                                id: coachText
                                                anchors.fill: parent
                                                anchors.margins: 12
                                                text: "- " + modelData
                                                color: root.textColor
                                                wrapMode: Text.WordWrap
                                                font.pixelSize: 13
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }

                Item {
                    ScrollView {
                        id: analyticsScroll
                        anchors.fill: parent
                        clip: true
                        contentWidth: availableWidth
                        contentHeight: analyticsContent.implicitHeight
                        rightPadding: 8
                        bottomPadding: root.mainScrollBottomPadding
                        ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                        ScrollBar.vertical.policy: ScrollBar.AsNeeded

                        ColumnLayout {
                            id: analyticsContent
                            width: analyticsScroll.availableWidth
                            spacing: root.sectionSpacing

                            Rectangle {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 470
                                radius: root.cardRadius
                                color: root.panelColor
                                border.width: 1
                                border.color: root.borderColor

                                ColumnLayout {
                                    anchors.fill: parent
                                    anchors.margins: root.cardPadding
                                    spacing: 16

                                    RowLayout {
                                        Layout.fillWidth: true
                                        spacing: 12

                                        ColumnLayout {
                                            Layout.fillWidth: true
                                            spacing: 6

                                            Text {
                                                text: "Health Trend Graph"
                                                color: root.textColor
                                                font.pixelSize: 24
                                                font.bold: true
                                            }

                                            Text {
                                                Layout.fillWidth: true
                                                text: "Use the graph palette selector to keep recent health entries easy to compare without affecting the full app theme."
                                                color: root.mutedTextColor
                                                wrapMode: Text.WordWrap
                                                font.pixelSize: 13
                                            }
                                        }

                                        AlignedComboBox {
                                            id: graphPalette
                                            Layout.preferredWidth: 200
                                            model: [
                                                "Theme Matched",
                                                "Forest Pulse",
                                                "Sunrise Warm",
                                                "Violet Lab",
                                                "Slate Mint"
                                            ]
                                            onActivated: {
                                                root.graphPaletteIndex = currentIndex
                                                root.applyGraphPalette()
                                            }
                                            labelColor: root.textColor
                                            fillColor: root.inputColor
                                            strokeColor: root.borderColor
                                            focusStrokeColor: root.accentColor
                                        }

                                        AlignedButton {
                                            id: refreshGraphButton
                                            Layout.preferredWidth: 150
                                            text: "Refresh Graph"
                                            labelSize: 14
                                            fillColor: root.accentColor
                                            onClicked: root.refreshGraph()
                                        }
                                    }

                                    ChartView {
                                        id: chart
                                        Layout.fillWidth: true
                                        Layout.fillHeight: true
                                        antialiasing: true
                                        legend.visible: true

                                        ValueAxis {
                                            id: axisX
                                            min: 1
                                            max: 5
                                            tickCount: 5
                                            labelFormat: "%d"
                                        }

                                        ValueAxis {
                                            id: axisY
                                            min: 0
                                            max: 100
                                            tickCount: 6
                                            labelFormat: "%d"
                                        }

                                        LineSeries {
                                            id: caloriesSeries
                                            name: "Calories"
                                            axisX: axisX
                                            axisY: axisY
                                            width: 3
                                        }

                                        LineSeries {
                                            id: stepsSeries
                                            name: "Steps"
                                            axisX: axisX
                                            axisY: axisY
                                            width: 3
                                        }

                                        LineSeries {
                                            id: burnedSeries
                                            name: "Burned"
                                            axisX: axisX
                                            axisY: axisY
                                            width: 3
                                        }

                                        LineSeries {
                                            id: waterSeries
                                            name: "Water"
                                            axisX: axisX
                                            axisY: axisY
                                            width: 3
                                        }
                                    }
                                }
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: root.sectionSpacing

                                Rectangle {
                                    Layout.fillWidth: true
                                    implicitHeight: analyticsNotesContent.implicitHeight + 40
                                    radius: root.cardRadius
                                    color: root.panelColor
                                    border.width: 1
                                    border.color: root.borderColor

                                    ColumnLayout {
                                        id: analyticsNotesContent
                                        anchors.fill: parent
                                        anchors.margins: root.cardPadding
                                        spacing: 10

                                        Text {
                                            text: "Analytics notes"
                                            color: root.textColor
                                            font.pixelSize: 18
                                            font.bold: true
                                        }

                                        Text {
                                            Layout.fillWidth: true
                                            text: "Graph colors are now independent from the main theme, so you can keep a readable interface while styling the trend chart separately."
                                            color: root.mutedTextColor
                                            wrapMode: Text.WordWrap
                                            font.pixelSize: 13
                                        }

                                        Text {
                                            Layout.fillWidth: true
                                            text: "Current palette: " + graphPalette.currentText
                                            color: root.textColor
                                            font.pixelSize: 13
                                            font.bold: true
                                            wrapMode: Text.WordWrap
                                            maximumLineCount: 2
                                            elide: Text.ElideRight
                                        }
                                    }
                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    implicitHeight: trendInterpretationContent.implicitHeight + 40
                                    radius: root.cardRadius
                                    color: root.panelColor
                                    border.width: 1
                                    border.color: root.borderColor

                                    ColumnLayout {
                                        id: trendInterpretationContent
                                        anchors.fill: parent
                                        anchors.margins: root.cardPadding
                                        spacing: 12

                                        Text {
                                            text: "Trend interpretation"
                                            color: root.textColor
                                            font.pixelSize: 18
                                            font.bold: true
                                        }

                                        Text {
                                            Layout.fillWidth: true
                                            text: "Use increasing step and water lines as positive indicators. If calories rise sharply without similar movement gains, mention nutrition balance in the report."
                                            color: root.mutedTextColor
                                            wrapMode: Text.WordWrap
                                            font.pixelSize: 13
                                        }

                                        Text {
                                            Layout.fillWidth: true
                                            text: "AI score today: " + aiScore + " | BMI: " + (bodyMassIndex > 0 ? bodyMassIndex.toFixed(1) : "--")
                                            color: root.textColor
                                            font.pixelSize: 13
                                            font.bold: true
                                            wrapMode: Text.WordWrap
                                            maximumLineCount: 2
                                            elide: Text.ElideRight
                                        }

                                        Rectangle {
                                            Layout.fillWidth: true
                                            radius: 16
                                            color: root.panelAltColor
                                            border.width: 1
                                            border.color: root.borderColor

                                            ColumnLayout {
                                                anchors.fill: parent
                                                anchors.margins: 14
                                                spacing: 8

                                                Text {
                                                    text: "Smart correlation"
                                                    color: root.textColor
                                                    font.pixelSize: 14
                                                    font.bold: true
                                                }

                                                Text {
                                                    Layout.fillWidth: true
                                                    text: root.smartCorrelationText()
                                                    color: root.textColor
                                                    wrapMode: Text.WordWrap
                                                    font.pixelSize: 13
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }

                Item {
                    ScrollView {
                        id: reportScroll
                        anchors.fill: parent
                        clip: true
                        contentWidth: availableWidth
                        contentHeight: reportContent.implicitHeight
                        rightPadding: 8
                        bottomPadding: root.mainScrollBottomPadding
                        ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                        ScrollBar.vertical.policy: ScrollBar.AsNeeded

                        ColumnLayout {
                            id: reportContent
                            width: reportScroll.availableWidth
                            spacing: root.sectionSpacing

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: root.sectionSpacing

                                Rectangle {
                                    Layout.fillWidth: true
                                    implicitHeight: shortReportContent.implicitHeight + (root.cardPadding * 2)
                                    Layout.preferredHeight: 360
                                    radius: root.cardRadius
                                    color: root.panelColor
                                    border.width: 1
                                    border.color: root.borderColor

                                    ColumnLayout {
                                        id: shortReportContent
                                        anchors.fill: parent
                                        anchors.margins: root.cardPadding
                                        spacing: 12

                                        Text {
                                            text: "Short report summary"
                                            color: root.textColor
                                            font.pixelSize: 22
                                            font.bold: true
                                        }

                                        TextArea {
                                            Layout.fillWidth: true
                                            Layout.fillHeight: true
                                            readOnly: true
                                            text: root.reportSummaryText()
                                            wrapMode: TextEdit.Wrap
                                            color: root.textColor
                                            font.pixelSize: 13
                                            background: Rectangle {
                                                radius: 18
                                                color: root.panelAltColor
                                                border.width: 1
                                                border.color: root.borderColor
                                            }
                                        }
                                    }
                                }

                                Rectangle {
                                    Layout.preferredWidth: 340
                                    implicitHeight: recommendedActionsContent.implicitHeight + (root.cardPadding * 2)
                                    Layout.preferredHeight: 360
                                    radius: root.cardRadius
                                    color: root.panelColor
                                    border.width: 1
                                    border.color: root.borderColor

                                    ColumnLayout {
                                        id: recommendedActionsContent
                                        anchors.fill: parent
                                        anchors.margins: root.cardPadding
                                        spacing: 12

                                        Text {
                                            text: "Recommended next actions"
                                            color: root.textColor
                                            font.pixelSize: 22
                                            font.bold: true
                                        }

                                        Rectangle {
                                            Layout.fillWidth: true
                                            Layout.fillHeight: true
                                            radius: 18
                                            color: root.panelAltColor
                                            border.width: 1
                                            border.color: root.borderColor

                                            TextArea {
                                                anchors.fill: parent
                                                anchors.margins: 14
                                                readOnly: true
                                                text: root.reportActionText()
                                                wrapMode: TextEdit.Wrap
                                                color: root.textColor
                                                font.pixelSize: 13
                                                background: Rectangle {
                                                    color: "transparent"
                                                }
                                            }
                                        }
                                    }
                                }
                            }

                            Rectangle {
                                Layout.fillWidth: true
                                implicitHeight: appSummaryNoteContent.implicitHeight + (root.cardPadding * 2)
                                radius: root.cardRadius
                                color: root.panelColor
                                border.width: 1
                                border.color: root.borderColor

                                ColumnLayout {
                                    id: appSummaryNoteContent
                                    anchors.fill: parent
                                    anchors.margins: root.cardPadding
                                    spacing: 12

                                    Text {
                                        text: "App summary note"
                                        color: root.textColor
                                        font.pixelSize: 18
                                        font.bold: true
                                    }

                                    Item {
                                        Layout.preferredHeight: 16
                                    }

                                    Text {
                                        Layout.fillWidth: true
                                        text: "Use this page as the final analytical summary. It shows patient profile context, AI score, BMI, lifestyle metrics, and concise recommendations in a single professional view."
                                        color: root.mutedTextColor
                                        wrapMode: Text.WordWrap
                                        font.pixelSize: 13
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
