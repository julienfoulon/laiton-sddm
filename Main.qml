import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import SddmComponents 2.0 as SDDM
import "components"

Rectangle {
    id: root
    width: 1920
    height: 1080

    color: config.stringValue("BackgroundColor") || "#101418"

    readonly property string accentColor: config.stringValue("AccentColor") || "#d7c3a3"
    readonly property string panelColor: config.stringValue("PanelColor") || "#14181c"
    readonly property string textColor: config.stringValue("TextColor") || "#f5f1e8"
    readonly property string backgroundPath: config.stringValue("Background")
    readonly property color mutedTextColor: "#c3aa7a"
    readonly property color hairlineColor: Qt.rgba(0.84, 0.68, 0.39, 0.28)
    readonly property color fieldColor: "#0b1014"
    readonly property color fieldBorderColor: Qt.rgba(0.84, 0.68, 0.39, 0.34)
    readonly property color focusBorderColor: accentColor
    readonly property color buttonTextColor: "#16110c"
    readonly property color shadowColor: Qt.rgba(0, 0, 0, 0.36)
    property date currentDateTime: new Date()
    property bool passwordVisible: false

    function login() {
        root.passwordVisible = false
        sddm.login(userCombo.currentText || "", passwordField.text, sessionModel.lastIndex)
    }

    function paletteColor(value, fallback) {
        return value !== "" ? value : fallback
    }

    function displayUserName(realName, userName) {
        if (realName && realName.length > 0) {
            return realName
        }
        if (!userName || userName.length === 0) {
            return ""
        }
        return userName.charAt(0).toUpperCase() + userName.slice(1)
    }

    function selectedUserDisplayName() {
        if (userCombo.currentIndex < 0) {
            return ""
        }

        if (userModel.get) {
            var entry = userModel.get(userCombo.currentIndex)
            return root.displayUserName(entry ? entry.realName : "", userCombo.currentText)
        }

        return root.displayUserName("", userCombo.currentText)
    }

    function hasKeyboardLayouts() {
        return keyboard.layouts && keyboard.layouts.length && keyboard.layouts.length > 0
    }

    component FooterActionButton: Item {
        implicitWidth: 72
        implicitHeight: 72
        property string iconSource: ""
        property bool hovered: false

        Image {
            anchors.centerIn: parent
            width: 34
            height: 34
            source: parent.iconSource
            fillMode: Image.PreserveAspectFit
            opacity: parent.hovered ? 1.0 : 0.5
        }
    }

    FontLoader {
        id: rygaFont
        source: "assets/fonts/RygaRegular.ttf"
    }

    Timer {
        interval: 1000
        repeat: true
        running: true
        triggeredOnStart: true
        onTriggered: root.currentDateTime = new Date()
    }

    Image {
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        source: root.backgroundPath
        visible: root.backgroundPath !== ""
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#041015" }
            GradientStop { position: 0.38; color: "#0b1a21" }
            GradientStop { position: 0.7; color: "#101317" }
            GradientStop { position: 1.0; color: "#040506" }
        }
        opacity: root.backgroundPath !== "" ? 0.72 : 1.0
    }

    Rectangle {
        width: 980
        height: 980
        radius: width / 2
        anchors.centerIn: parent
        color: "transparent"
        border.width: 6
        border.color: Qt.rgba(0.84, 0.68, 0.39, 0.04)
    }

    Rectangle {
        width: 820
        height: 820
        radius: width / 2
        anchors.centerIn: parent
        color: "transparent"
        border.width: 5
        border.color: Qt.rgba(0.84, 0.68, 0.39, 0.10)
    }

    Rectangle {
        width: 710
        height: 710
        radius: width / 2
        anchors.centerIn: parent
        color: "transparent"
        border.width: 6
        border.color: Qt.rgba(0.84, 0.68, 0.39, 0.05)
    }

    Rectangle {
        width: 620
        height: 620
        radius: width / 2
        anchors.centerIn: parent
        color: "transparent"
        border.width: 5
        border.color: Qt.rgba(0.84, 0.68, 0.39, 0.06)
    }

    Rectangle {
        width: 520
        height: 520
        radius: width / 2
        anchors.centerIn: parent
        color: "transparent"
        border.width: 4
        border.color: Qt.rgba(0.84, 0.68, 0.39, 0.04)
    }

    Repeater {
        model: [
            { offset: 130, top: 78, bottom: 250, width: 2, alpha: 0.18 },
            { offset: 155, top: 92, bottom: 264, width: 1, alpha: 0.17 },
            { offset: 180, top: 108, bottom: 278, width: 1, alpha: 0.165 },
            { offset: 205, top: 124, bottom: 294, width: 1, alpha: 0.16 },
            { offset: 230, top: 140, bottom: 310, width: 2, alpha: 0.155 },
            { offset: 255, top: 118, bottom: 292, width: 1, alpha: 0.15 },
            { offset: 280, top: 96, bottom: 274, width: 1, alpha: 0.145 },
            { offset: 305, top: 74, bottom: 256, width: 1, alpha: 0.14 },
            { offset: 330, top: 88, bottom: 290, width: 2, alpha: 0.135 },
            { offset: 355, top: 104, bottom: 308, width: 1, alpha: 0.13 },
            { offset: 380, top: 120, bottom: 326, width: 1, alpha: 0.125 },
            { offset: 405, top: 136, bottom: 344, width: 1, alpha: 0.12 },
            { offset: 430, top: 152, bottom: 362, width: 2, alpha: 0.115 },
            { offset: 455, top: 170, bottom: 382, width: 1, alpha: 0.11 },
            { offset: 480, top: 188, bottom: 402, width: 1, alpha: 0.105 },
            { offset: 505, top: 206, bottom: 424, width: 1, alpha: 0.10 },
            { offset: 530, top: 184, bottom: 404, width: 2, alpha: 0.098 },
            { offset: 555, top: 164, bottom: 388, width: 1, alpha: 0.096 },
            { offset: 580, top: 146, bottom: 372, width: 1, alpha: 0.094 },
            { offset: 605, top: 128, bottom: 358, width: 1, alpha: 0.092 },
            { offset: 630, top: 142, bottom: 392, width: 1, alpha: 0.09 },
            { offset: 655, top: 158, bottom: 410, width: 1, alpha: 0.088 },
            { offset: 680, top: 174, bottom: 430, width: 1, alpha: 0.086 },
            { offset: 705, top: 190, bottom: 452, width: 1, alpha: 0.084 },
            { offset: 730, top: 208, bottom: 474, width: 1, alpha: 0.082 },
            { offset: 755, top: 228, bottom: 500, width: 1, alpha: 0.08 },
            { offset: 780, top: 248, bottom: 526, width: 1, alpha: 0.078 },
            { offset: 805, top: 270, bottom: 554, width: 1, alpha: 0.076 },
            { offset: 830, top: 292, bottom: 582, width: 1, alpha: 0.074 },
            { offset: 855, top: 316, bottom: 612, width: 1, alpha: 0.072 },
            { offset: 880, top: 340, bottom: 642, width: 1, alpha: 0.07 },
            { offset: 905, top: 366, bottom: 674, width: 1, alpha: 0.068 },
            { offset: 930, top: 394, bottom: 708, width: 1, alpha: 0.066 },
            { offset: 955, top: 424, bottom: 744, width: 1, alpha: 0.064 }
        ]

        delegate: Item {
            width: root.width
            height: root.height

            Rectangle {
                width: modelData.width
                height: root.height - modelData.top - modelData.bottom
                x: root.width / 2 - modelData.offset
                y: modelData.top + 140
                color: Qt.rgba(0.84, 0.68, 0.39, modelData.alpha)
            }

            Rectangle {
                width: modelData.width
                height: root.height - modelData.top - modelData.bottom
                x: root.width / 2 + modelData.offset - modelData.width
                y: modelData.top + 140
                color: Qt.rgba(0.84, 0.68, 0.39, modelData.alpha)
            }
        }
    }

    Rectangle {
        id: loginCard
        width: 520
        implicitHeight: cardLayout.implicitHeight + 56
        height: implicitHeight
        radius: 8
        color: root.paletteColor(root.panelColor, "#1a2229")
        opacity: 0.98
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 20
        border.color: root.hairlineColor
        border.width: 1

        Rectangle {
            anchors.fill: parent
            anchors.margins: 12
            color: "transparent"
            border.width: 1
            border.color: Qt.rgba(0.84, 0.68, 0.39, 0.20)
            radius: 4
        }

        Item {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: -42
            width: parent.width - 150
            height: 54

            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                width: parent.width
                height: 1
                color: Qt.rgba(0.84, 0.68, 0.39, 0.26)
            }

            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                width: 84
                height: 1
                color: root.accentColor
            }

            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 8
                width: 16
                height: 16
                rotation: 45
                color: root.accentColor
            }

            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 28
                width: 1
                height: 26
                color: Qt.rgba(0.84, 0.68, 0.39, 0.30)
            }
        }

        Item {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: -42
            width: parent.width - 150
            height: 54

            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                width: parent.width
                height: 1
                color: Qt.rgba(0.84, 0.68, 0.39, 0.26)
            }

            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                width: 84
                height: 1
                color: root.accentColor
            }

            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 8
                width: 16
                height: 16
                rotation: 45
                color: root.accentColor
            }

            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 28
                width: 1
                height: 26
                color: Qt.rgba(0.84, 0.68, 0.39, 0.30)
            }
        }

        ColumnLayout {
            id: cardLayout
            anchors.fill: parent
            anchors.margins: 34
            spacing: 18

            Label {
                Layout.fillWidth: true
                text: sddm.hostname || "localhost"
                color: root.paletteColor(root.textColor, "#f5f1e8")
                font.family: rygaFont.name
                font.pixelSize: 82
                font.letterSpacing: 1.8
                horizontalAlignment: Text.AlignHCenter
            }

            Label {
                Layout.fillWidth: true
                text: "AUTHENTICATION"
                color: root.mutedTextColor
                font.pixelSize: 14
                font.letterSpacing: 1.2
                font.capitalization: Font.SmallCaps
                horizontalAlignment: Text.AlignHCenter
            }

            Item {
                Layout.fillWidth: true
                implicitHeight: 22

                Rectangle {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    width: parent.width / 2 - 70
                    height: 1
                    color: Qt.rgba(0.84, 0.68, 0.39, 0.28)
                }

                Rectangle {
                    anchors.centerIn: parent
                    width: 12
                    height: 12
                    rotation: 45
                    color: root.accentColor
                }

                Rectangle {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                    width: parent.width / 2 - 70
                    height: 1
                    color: Qt.rgba(0.84, 0.68, 0.39, 0.28)
                }
            }

            ComboBox {
                id: userCombo
                Layout.fillWidth: true
                model: userModel
                textRole: "name"
                currentIndex: userModel.lastIndex >= 0 ? userModel.lastIndex : 0
                displayText: currentIndex >= 0
                    ? root.selectedUserDisplayName()
                    : ""

                onCurrentIndexChanged: root.passwordVisible = false

                delegate: ItemDelegate {
                    width: userCombo.width
                    highlighted: userCombo.highlightedIndex === index
                    contentItem: Text {
                        text: root.displayUserName(model.realName, model.name)
                        color: root.paletteColor(root.textColor, "#f5f1e8")
                        font.family: rygaFont.name
                        font.pixelSize: 52
                        verticalAlignment: Text.AlignVCenter
                    }
                    background: Rectangle {
                        radius: 4
                        color: parent.highlighted ? Qt.rgba(0.84, 0.68, 0.39, 0.12) : "transparent"
                    }
                }

                contentItem: Text {
                    leftPadding: 44
                    rightPadding: 44
                    text: userCombo.displayText
                    color: root.paletteColor(root.textColor, "#f5f1e8")
                    font.family: rygaFont.name
                    font.pixelSize: 64
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }

                indicator: Canvas {
                    x: userCombo.width - width - 16
                    y: userCombo.topPadding + (userCombo.availableHeight - height) / 2
                    width: 12
                    height: 8
                    contextType: "2d"

                    onPaint: {
                        context.reset()
                        context.moveTo(0, 0)
                        context.lineTo(width, 0)
                        context.lineTo(width / 2, height)
                        context.closePath()
                        context.fillStyle = root.accentColor
                        context.fill()
                    }
                }

                background: Rectangle {
                    radius: 4
                    color: root.fieldColor
                    border.width: userCombo.activeFocus ? 2 : 1
                    border.color: userCombo.activeFocus ? root.focusBorderColor : root.fieldBorderColor
                }

                implicitHeight: 96
            }

            TextField {
                id: passwordField
                Layout.fillWidth: true
                placeholderText: ""
                echoMode: root.passwordVisible ? TextInput.Normal : TextInput.Password
                passwordCharacter: "◇"
                color: root.paletteColor(root.textColor, "#f5f1e8")
                selectByMouse: true
                focus: true
                font.pixelSize: 24
                font.bold: true
                horizontalAlignment: TextInput.AlignHCenter
                verticalAlignment: TextInput.AlignVCenter
                leftPadding: 16
                rightPadding: 58
                topPadding: 14
                bottomPadding: 14
                placeholderTextColor: Qt.rgba(0.76, 0.67, 0.48, 0.32)
                cursorDelegate: Rectangle {
                    width: 2
                    color: root.accentColor
                    visible: passwordField.activeFocus
                }
                onAccepted: root.login()

                background: Rectangle {
                    radius: 4
                    color: root.fieldColor
                    border.width: passwordField.activeFocus ? 2 : 1
                    border.color: passwordField.activeFocus ? root.focusBorderColor : root.fieldBorderColor
                }

                Button {
                    id: passwordVisibilityButton
                    anchors.right: parent.right
                    anchors.rightMargin: 8
                    anchors.verticalCenter: parent.verticalCenter
                    width: 42
                    height: 32
                    focusPolicy: Qt.NoFocus

                    background: Rectangle {
                        radius: 2
                        color: passwordVisibilityMouse.containsMouse ? Qt.rgba(0.84, 0.68, 0.39, 0.10) : "transparent"
                        border.width: 1
                        border.color: Qt.rgba(0.84, 0.68, 0.39, passwordVisibilityMouse.containsMouse ? 0.30 : 0.12)
                    }

                    contentItem: Text {
                        text: root.passwordVisible ? "HIDE" : "SHOW"
                        color: Qt.rgba(0.84, 0.68, 0.39, passwordVisibilityMouse.containsMouse ? 0.92 : 0.72)
                        font.pixelSize: 10
                        font.capitalization: Font.SmallCaps
                        font.letterSpacing: 1.2
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    MouseArea {
                        id: passwordVisibilityMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.passwordVisible = !root.passwordVisible
                    }
                }
            }

            Connections {
                target: sddm

                function onLoginFailed() {
                    root.passwordVisible = false
                }
            }

            Label {
                Layout.fillWidth: true
                visible: keyboard.capsLock || keyboard.numLock
                text: keyboard.capsLock && keyboard.numLock
                    ? "Caps Lock and Num Lock are active"
                    : (keyboard.capsLock ? "Caps Lock is active" : "Num Lock is active")
                color: root.mutedTextColor
                font.pixelSize: 13
                font.capitalization: Font.SmallCaps
                horizontalAlignment: Text.AlignHCenter
            }

            Label {
                Layout.fillWidth: true
                text: sddm.errorMessage || ""
                visible: text.length > 0
                color: "#ff8e8e"
                wrapMode: Text.Wrap
                font.pixelSize: 13
            }
        }
    }

    RowLayout {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 46
        spacing: 10

        Rectangle {
            Layout.alignment: Qt.AlignVCenter
            width: 240
            height: 1
            color: Qt.rgba(0.84, 0.68, 0.39, 0.22)
        }

        FooterActionButton {
            id: powerButton
            iconSource: "assets/icons/power.svg"

            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onEntered: powerButton.hovered = true
                onExited: powerButton.hovered = false
                onClicked: sddm.powerOff()
            }
        }

        FooterActionButton {
            id: rebootButton
            iconSource: "assets/icons/reboot.svg"

            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onEntered: rebootButton.hovered = true
                onExited: rebootButton.hovered = false
                onClicked: sddm.reboot()
            }
        }

        Rectangle {
            Layout.alignment: Qt.AlignVCenter
            width: 240
            height: 1
            color: Qt.rgba(0.84, 0.68, 0.39, 0.22)
        }
    }

    Item {
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        anchors.leftMargin: 56
        anchors.bottomMargin: 52
        width: 190
        height: 52
        visible: root.hasKeyboardLayouts()

        Rectangle {
            anchors.fill: parent
            color: "transparent"
            border.width: 1
            border.color: Qt.rgba(0.84, 0.68, 0.39, 0.18)
            radius: 4
        }

        Rectangle {
            anchors.fill: parent
            anchors.margins: 8
            color: "transparent"
            border.width: 1
            border.color: Qt.rgba(0.84, 0.68, 0.39, 0.10)
            radius: 2
        }

        Text {
            anchors.left: parent.left
            anchors.leftMargin: 14
            anchors.verticalCenter: parent.verticalCenter
            text: "LAYOUT"
            color: Qt.rgba(0.84, 0.68, 0.39, 0.55)
            font.pixelSize: 11
            font.letterSpacing: 1.4
            font.capitalization: Font.SmallCaps
        }

        Component {
            id: layoutRowDelegate

            Rectangle {
                color: "transparent"

                Text {
                    anchors.centerIn: parent
                    text: modelItem && modelItem.modelData && modelItem.modelData.shortName ? modelItem.modelData.shortName.toUpperCase() : ""
                    color: root.paletteColor(root.textColor, "#f5f1e8")
                    font.pixelSize: 13
                    font.capitalization: Font.SmallCaps
                    font.letterSpacing: 1
                }
            }
        }

        SDDM.LayoutBox {
            anchors.right: parent.right
            anchors.rightMargin: 12
            anchors.verticalCenter: parent.verticalCenter
            width: 78
            height: 30
            color: root.fieldColor
            borderColor: root.fieldBorderColor
            focusColor: root.focusBorderColor
            hoverColor: Qt.rgba(0.84, 0.68, 0.39, 0.12)
            menuColor: root.fieldColor
            textColor: root.paletteColor(root.textColor, "#f5f1e8")
            arrowColor: Qt.rgba(0.84, 0.68, 0.39, 0.70)
            arrowIcon: ""
            font.pixelSize: 13
            font.capitalization: Font.SmallCaps
            font.letterSpacing: 1
            rowDelegate: layoutRowDelegate
        }
    }

    Column {
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.topMargin: 46
        anchors.rightMargin: 56
        spacing: 6

        Item {
            anchors.right: parent.right
            width: 190
            height: 14

            Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                width: 74
                height: 1
                color: Qt.rgba(0.84, 0.68, 0.39, 0.24)
            }

            Rectangle {
                anchors.centerIn: parent
                width: 10
                height: 10
                rotation: 45
                color: root.accentColor
            }

            Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                anchors.right: parent.right
                width: 74
                height: 1
                color: Qt.rgba(0.84, 0.68, 0.39, 0.24)
            }
        }

        Label {
            text: Qt.formatTime(root.currentDateTime, "HH:mm")
            color: Qt.rgba(0.84, 0.68, 0.39, 0.72)
            font.family: rygaFont.name
            font.pixelSize: 44
            horizontalAlignment: Text.AlignRight
        }

        Label {
            text: Qt.formatDate(root.currentDateTime, "dddd d MMMM")
            color: root.mutedTextColor
            font.pixelSize: 14
            font.letterSpacing: 1.2
            font.capitalization: Font.SmallCaps
            horizontalAlignment: Text.AlignRight
        }

        Item {
            anchors.right: parent.right
            width: 190
            height: 14

            Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                width: 74
                height: 1
                color: Qt.rgba(0.84, 0.68, 0.39, 0.24)
            }

            Rectangle {
                anchors.centerIn: parent
                width: 10
                height: 10
                rotation: 45
                color: root.accentColor
            }

            Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                anchors.right: parent.right
                width: 74
                height: 1
                color: Qt.rgba(0.84, 0.68, 0.39, 0.24)
            }
        }
    }
}
