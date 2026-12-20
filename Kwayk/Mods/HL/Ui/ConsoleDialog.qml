// SPDX-License-Identifier: GPL-3.0-or-later

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQml.Models

import Kwayk.Mods.HL as HL

HL.VguiDialog {
    id: root

    property real lastX: 0
    property real lastY: 0
    property bool hasPos: false

    title: "Console"
    icon: Qt.resolvedUrl("../Assets/gfx/resource/icon_hlicon2.png")
    width: 600
    height: 430
    sizeable: true
    dim: false

    opacity: 0.8

    contentItem: ColumnLayout {
        spacing: 10

        Control {
            Layout.fillWidth: true
            Layout.fillHeight: true
            implicitWidth: 160
            implicitHeight: 80
            leftPadding: 4
            rightPadding: 4
            topPadding: 3
            bottomPadding: 3
            palette.window: HL.VguiScheme.windowBg
            palette.base: HL.VguiScheme.windowBg

            background: Rectangle {
                implicitWidth: 160
                implicitHeight: 80
                color: HL.VguiScheme.windowBg

                HL.VguiBevel {
                    anchors.fill: parent
                    sunken: true
                }
            }

            contentItem: ListView {
                id: logView
                clip: true
                activeFocusOnTab: false
                verticalLayoutDirection: ListView.BottomToTop

                // our own DelegateModel: Qt 6.12 crashes on exit otherwise
                model: DelegateModel {
                    model: gameConsole.log

                    delegate: Text {
                        required property var model
                        width: logView.width
                        wrapMode: Text.Wrap
                        font: HL.VguiScheme.font
                        color: HL.VguiScheme.controlText
                        text: model.text
                    }
                }

                ScrollBar.vertical: HL.VguiScrollBar {}
            }
        }

        RowLayout {
            spacing: 10

            HL.VguiTextEdit {
                id: input
                Layout.fillWidth: true
                onAccepted: root.submitInput()
                Keys.onPressed: (event) => {
                    if (keyBindings[event.key] === "toggleconsole") {
                        event.accepted = true
                        return
                    }
                    if (event.key === Qt.Key_Up) {
                        text = gameConsole.historyUp()
                        cursorPosition = text.length
                        event.accepted = true
                    } else if (event.key === Qt.Key_Down) {
                        text = gameConsole.historyDown()
                        cursorPosition = text.length
                        event.accepted = true
                    }
                }
            }

            HL.VguiButton {
                text: qsTr("Accept")
                onClicked: root.submitInput()
            }
        }
    }

    Connections {
        target: gameConsole
        function onSubmitted() {
            Qt.callLater(() => {
                logView.forceLayout()
                logView.positionViewAtBeginning()
            })
        }
    }

    onAboutToHide: {
        lastX = x
        lastY = y
        hasPos = true
        gameConsole.consoleVisible = false
    }

    onAboutToShow: {
        gameConsole.consoleVisible = true
        if (hasPos) {
            x = lastX
            y = lastY
        }
        Qt.callLater(() => input.forceActiveFocus())
    }

    function submitInput() {
        gameConsole.submit(input.text)
        input.text = ""
    }
}
