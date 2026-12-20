// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

QtObject {
    property string name: "HL"
    property string version: "0.1"
    property string description: "Half-Life"
    property list<string> dependencies

    function initialize() {
        const game = Qt.createComponent("Kwayk.Mods.HL", "Game")
        const ui = Qt.createComponent("Kwayk.Mods.HL", "Ui")
        const playerController = Qt.createComponent("Kwayk.Mods.HL", "PlayerController")
        const backtile = Qt.createComponent("Kwayk.Mods.HL", "Backtile")

        if (game.status !== Component.Ready) {
            console.warn("HL: Game.qml:", game.errorString())
            return
        }
        if (ui.status !== Component.Ready) {
            console.warn("HL: Ui.qml:", ui.errorString())
            return
        }
        if (playerController.status !== Component.Ready) {
            console.warn("HL: PlayerController.qml:", playerController.errorString())
            return
        }

        main.gameComponent = game
        main.uiComponent = ui
        main.playerControllerComponent = playerController
        main.backtileComponent = backtile
    }
}
