// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

Item {
    id: root

    readonly property alias hud: hud
    readonly property alias transitionShot: transitionShot
    readonly property alias menu: menu
    readonly property bool capturingKey: optionsDialog.capturingKey || quitDialog.visible || modsDialog.visible
    property string menuPage: "main"

    property real scaleFactor: 0.625

    Image {
        id: transitionShot

        anchors.fill: parent
        visible: source != ""

        Connections {
            target: view
            function onVisibleChanged() {
                if (view.visible && currentState === gameState)
                    transitionShot.source = ""
            }
        }

        function show(url) {
            source = url
        }
    }

    Rectangle {
        readonly property real scaleTo: Math.min(parent.width / 640, parent.height / 480) * root.scaleFactor

        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.rightMargin: 16 * scaleTo
        anchors.bottomMargin: 16 * scaleTo
        width: loadingText.implicitWidth - loadingText.font.letterSpacing + 32 * scaleTo
        height: 48 * scaleTo
        radius: 4 * scaleTo
        color: Qt.rgba(0, 0, 0, 0.5)
        visible: currentState === loadingState

        Text {
            id: loadingText

            anchors.centerIn: parent
            anchors.horizontalCenterOffset: font.letterSpacing / 2
            text: "LOADING..."
            font.family: "Trebuchet MS"
            font.bold: true
            font.pixelSize: 12 * parent.scaleTo
            font.letterSpacing: 4 * parent.scaleTo
            color: Qt.rgba(202 / 255, 152 / 255, 0, 1)
        }
    }

    Hud {
        id: hud
    }

    GameMenu {
        id: menu
        visible: currentState === menuState
        onOptionsClicked: optionsDialog.open()
        onModsClicked: modsDialog.open()
        onQuitClicked: quitDialog.open()
    }

    OptionsDialog {
        id: optionsDialog
    }

    ModsDialog {
        id: modsDialog
    }

    QuitDialog {
        id: quitDialog
        onAccepted: cmds.command = "quit\n"
    }

    ConsoleDialog {
        id: consoleDialog
        x: 40
        y: 40
        onRejected: closeConsole()
    }

    Connections {
        target: gameConsole
        function onConsoleVisibleChanged() {
            if (gameConsole.consoleVisible) {
                menuPage = "console"
                if (!consoleDialog.opened)
                    consoleDialog.open()
            } else {
                if (menuPage === "console")
                    menuPage = "main"
                if (consoleDialog.opened)
                    consoleDialog.close()
            }
        }
    }

    function closeConsole() {
        gameConsole.consoleVisible = false
    }

    function toggleMenu() {
        menuPage = "main"
        currentState = menuState
    }

    function processInput() {
        hud.processInput()
    }

    function handleKeyEvent(event) {
        if (event.key !== Qt.Key_Escape)
            return
        if (currentState === menuState && menuPage === "console") {
            closeConsole()
            return
        }
        if (currentState === menuState && optionsDialog.visible) {
            optionsDialog.reject()
            return
        }
        if (gameRunning)
            currentState = gameState
    }
}
