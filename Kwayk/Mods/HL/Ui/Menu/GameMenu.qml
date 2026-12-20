// SPDX-License-Identifier: GPL-3.0-or-later

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Window

Item {
    id: root

    readonly property real menuScale: width * 3 < height * 4 ? width / 1024 : height / 768

    readonly property var items: [
        { text: "Training room", visible: !gameRunning },
        { text: "New game", visible: !gameRunning },
        { text: "Resume game", visible: gameRunning },
        { text: "Options" },
        { text: "Mods" },
        { text: "Leave game", visible: gameRunning },
        { text: "Quit" }
    ]

    signal optionsClicked()
    signal modsClicked()
    signal quitClicked()

    width: Window.width
    height: Window.height
    x: (parent.width - width) / 2
    y: (parent.height - height) / 2

    function clear() {
    }

    Item {
        width: root.width / root.menuScale
        height: root.height / root.menuScale
        scale: root.menuScale
        transformOrigin: Item.TopLeft

        Column {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: 36

            Image {
                x: -12
                source: Qt.resolvedUrl("../../Assets/gfx/resource/logo.png")
            }

            Repeater {
                model: root.items

                PicButton {
                    required property var modelData

                    text: modelData.text
                    visible: modelData.visible ?? true

                    onClicked: {
                        if (modelData.text === "Training room")
                            cmds.command = "map t0a0\n"
                        else if (modelData.text === "New game")
                            cmds.command = "map " + game.startMap + "\n"
                        else if (modelData.text === "Resume game")
                            currentState = gameState
                        else if (modelData.text === "Leave game")
                            cmds.command = "disconnect\n"
                        else if (modelData.text === "Options")
                            root.optionsClicked()
                        else if (modelData.text === "Mods")
                            root.modsClicked()
                        else if (modelData.text === "Quit")
                            root.quitClicked()
                    }
                }
            }
        }
    }
}
