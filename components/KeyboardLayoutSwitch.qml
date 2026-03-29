import QtQuick 2.15

FocusScope {
    id: control

    implicitWidth: 78
    implicitHeight: 30

    property color backgroundColor: "#0b1014"
    property color borderColor: Qt.rgba(0.84, 0.68, 0.39, 0.34)
    property color focusColor: "#d7c3a3"
    property color hoverColor: Qt.rgba(0.84, 0.68, 0.39, 0.12)
    property color menuColor: "#0b1014"
    property color textColor: "#f5f1e8"
    property int borderWidth: 1
    property font font

    signal layoutChanged(int index)

    Rectangle {
        id: frame
        anchors.fill: parent
        color: control.backgroundColor
        border.width: control.borderWidth
        border.color: control.borderColor

        states: [
            State {
                name: "hover"
                when: mouseArea.containsMouse
                PropertyChanges {
                    target: frame
                    border.color: control.focusColor
                }
            },
            State {
                name: "focus"
                when: control.activeFocus && !mouseArea.containsMouse
                PropertyChanges {
                    target: frame
                    border.color: control.focusColor
                }
            }
        ]
    }

    Text {
        id: currentLabel
        anchors.centerIn: parent
        color: control.textColor
        font: control.font
        text: currentItem && currentItem.shortName ? currentItem.shortName.toUpperCase() : ""
    }

    Rectangle {
        id: dropDown
        anchors.top: parent.bottom
        width: parent.width
        height: 0
        color: control.menuColor
        clip: true
        visible: height > 0

        border.width: control.borderWidth
        border.color: control.borderColor

        Behavior on height {
            NumberAnimation { duration: 100 }
        }

        ListView {
            id: listView
            anchors.fill: parent
            model: keyboard.layouts
            currentIndex: keyboard.currentLayout
            clip: true

            delegate: Rectangle {
                required property int index
                required property var modelData

                width: listView.width
                height: control.height
                color: listView.currentIndex === index ? control.hoverColor : "transparent"

                Text {
                    anchors.centerIn: parent
                    color: control.textColor
                    font: control.font
                    text: parent.modelData && parent.modelData.shortName ? parent.modelData.shortName.toUpperCase() : ""
                }

                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onEntered: listView.currentIndex = parent.index
                    onClicked: control.selectIndex(parent.index)
                }
            }
        }
    }

    property var currentItem: null

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: control.toggle()
        onWheel: function(wheel) {
            if (wheel.angleDelta.y > 0) {
                control.selectIndex(Math.max(0, keyboard.currentLayout - 1))
            } else if (dropDown.visible) {
                control.selectIndex(Math.min(listView.count - 1, keyboard.currentLayout + 1))
            } else {
                control.selectIndex(Math.min(listView.count - 1, keyboard.currentLayout + 1))
            }
        }
    }

    Keys.onPressed: function(event) {
        if (event.key === Qt.Key_Up) {
            control.selectIndex(Math.max(0, keyboard.currentLayout - 1))
            event.accepted = true
        } else if (event.key === Qt.Key_Down) {
            if (dropDown.visible) {
                listView.incrementCurrentIndex()
            } else {
                control.selectIndex(Math.min(listView.count - 1, keyboard.currentLayout + 1))
            }
            event.accepted = true
        } else if (event.key === Qt.Key_Enter || event.key === Qt.Key_Return || event.key === Qt.Key_Space) {
            control.toggle()
            event.accepted = true
        } else if (event.key === Qt.Key_Escape) {
            control.close()
            event.accepted = true
        }
    }

    Connections {
        target: keyboard

        function onCurrentLayoutChanged() {
            listView.currentIndex = keyboard.currentLayout
            control.syncCurrentItem()
        }
    }

    function syncCurrentItem() {
        if (listView.currentItem && listView.currentItem.modelData) {
            currentItem = listView.currentItem.modelData
        }
    }

    function open() {
        dropDown.height = control.height * Math.max(1, listView.count)
        listView.currentIndex = keyboard.currentLayout
        syncCurrentItem()
    }

    function close() {
        dropDown.height = 0
        syncCurrentItem()
    }

    function toggle() {
        if (dropDown.height > 0) {
            close()
        } else {
            open()
        }
    }

    function selectIndex(index) {
        if (index < 0 || index >= listView.count) {
            return
        }
        keyboard.currentLayout = index
        listView.currentIndex = index
        syncCurrentItem()
        layoutChanged(index)
        close()
    }

    Component.onCompleted: syncCurrentItem()
}
