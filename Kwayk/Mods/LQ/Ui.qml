// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core as Core

import "Ui/Menu"

Item {
    id: root

    property int currentKey: -1

    property real scaleFactor: 0.75

    readonly property alias menu: menu
    readonly property alias hud: hud
    readonly property bool weaponWheelVisible: hud.weaponWheelVisible

    Component.onCompleted: {
        cmds.functions["togglemenu"] = toggleMenu;
    }

    Image {
        anchors.centerIn: parent
        scale: Math.min(parent.width / 320, parent.height / 200)
        transformOrigin: Item.Center
        source: Qt.resolvedUrl("Assets/images/loading.png")
        visible: currentState === loadingState
    }

    Hud {
        id: hud
        anchors.fill: parent
    }

    Conback {
        visible: currentState === menuState && !gameRunning
    }

    Menu {
        id: menu
        visible: currentState === menuState
    }

    Console {
        z: 100
    }

    Core.Sound {
        id: menu1Sound
        source: Qt.resolvedUrl("Assets/sounds/misc/menu1.wav")
        length: 1.1
    }

    Core.Sound {
        id: menu2Sound
        source: Qt.resolvedUrl("Assets/sounds/misc/menu2.wav")
        length: 1.1
    }

    Core.Sound {
        id: menu3Sound
        source: Qt.resolvedUrl("Assets/sounds/misc/menu3.wav")
        length: 1.1
    }

    function toggleMenu() {
        menu2Sound.stop();
        menu2Sound.play();
        currentState = menuState;
    }

    function processInput() {
        const dm = mouseController.delta;
        switch (currentState) {
        case menuState:
            const useMouse = mouseController.consumeMouseMoved();
            if (currentKey >= 0 || useMouse) {
                if (useMouse)
                    mouseController.setCursorVisible(true);
                menu.processInput();
                currentKey = -1;
            }
            break;
        case gameState:
            hud?.processInput?.(dm);
            break;
        }
    }

    function handleKeyEvent(event) {
        if (event.key === Qt.Key_Escape && menu.depth === 1 && gameRunning) {
            currentState = gameState;
            return;
        }
        currentKey = event.key;
        mouseController.setCursorVisible(false);
    }

    function centerprint(text) {
        hud?.centerprint?.(text);
    }

    function centerprintIntermission(text) {
        hud?.centerprintIntermission?.(text);
    }
}
