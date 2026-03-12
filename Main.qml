import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root
    width: 1920
    height: 1080

    color: config.stringValue("BackgroundColor") || "#101418"

    readonly property string accentColor: config.stringValue("AccentColor") || "#d7c3a3"
    readonly property string panelColor: config.stringValue("PanelColor") || "#1a2229"
    readonly property string textColor: config.stringValue("TextColor") || "#f5f1e8"
    readonly property string backgroundPath: config.stringValue("Background")

    function login() {
        sddm.login(userField.text, passwordField.text, sessionModel.lastIndex)
    }

    function paletteColor(value, fallback) {
        return value !== "" ? value : fallback
    }

    Image {
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        source: root.backgroundPath
        visible: root.backgroundPath !== ""
    }

    Rectangle {
        anchors.fill: parent
        color: "#000000"
        opacity: root.backgroundPath !== "" ? 0.35 : 0.0
    }

    Rectangle {
        id: loginCard
        width: 420
        implicitHeight: cardLayout.implicitHeight + 56
        height: implicitHeight
        radius: 20
        color: root.paletteColor(root.panelColor, "#1a2229")
        opacity: 0.95
        anchors.centerIn: parent
        border.color: Qt.rgba(1, 1, 1, 0.08)
        border.width: 1

        ColumnLayout {
            id: cardLayout
            anchors.fill: parent
            anchors.margins: 28
            spacing: 16

            Label {
                Layout.fillWidth: true
                text: "Moriarty"
                color: root.paletteColor(root.textColor, "#f5f1e8")
                font.pixelSize: 30
                horizontalAlignment: Text.AlignHCenter
            }

            Label {
                Layout.fillWidth: true
                text: "SDDM login"
                color: Qt.rgba(1, 1, 1, 0.6)
                horizontalAlignment: Text.AlignHCenter
            }

            TextField {
                id: userField
                Layout.fillWidth: true
                placeholderText: "Username"
                text: userModel.lastUser || ""
                color: root.paletteColor(root.textColor, "#f5f1e8")
                selectByMouse: true
            }

            TextField {
                id: passwordField
                Layout.fillWidth: true
                placeholderText: "Password"
                echoMode: TextInput.Password
                color: root.paletteColor(root.textColor, "#f5f1e8")
                selectByMouse: true
                focus: true
                onAccepted: root.login()
            }

            Button {
                Layout.fillWidth: true
                Layout.topMargin: 4
                text: "Log In"
                onClicked: root.login()
            }

            Label {
                Layout.fillWidth: true
                text: sddm.errorMessage
                visible: text.length > 0
                color: "#ff8e8e"
                wrapMode: Text.Wrap
            }
        }
    }
}
