// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

QtObject {
    property string name: "LQ"
    property string version: "0.1"
    property string description: "LibreQuake"
    property list<string> dependencies

    function initialize() {
        const game = Qt.createComponent("Kwayk.Mods.LQ", "Game")
        const ui = Qt.createComponent("Kwayk.Mods.LQ", "Ui")
        const playerController = Qt.createComponent("Kwayk.Mods.LQ", "PlayerController")
        const backtile = Qt.createComponent("Kwayk.Mods.LQ", "Backtile")

        if (game.status !== Component.Ready) {
            console.warn("LQ: Game.qml:", game.errorString())
            return
        }
        if (ui.status !== Component.Ready) {
            console.warn("LQ: Ui.qml:", ui.errorString())
            return
        }

        main.gameComponent = game
        main.uiComponent = ui
        main.playerControllerComponent = playerController
        main.backtileComponent = backtile
    }
}
