// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as Game

Item {
    id: root

    readonly property alias weaponMenu: weaponMenu
    readonly property alias gameTitle: gameTitle
    readonly property alias messages: messages

    property real scaleFactor: ui.scaleFactor

    anchors.fill: parent

    Game.Health {
        id: health
        visible: currentState === gameState && (player?.items & Game.Defs.itSuit) && player?.health > 0
                 && !player?.viewEntity
    }

    Game.Armor {
        id: armor
        visible: health.visible
    }

    Game.Flash {
        id: flash
        visible: health.visible
    }

    Game.Ammo {
        id: ammo
        visible: health.visible && crosshair.visible
    }

    Game.History {
        id: history
        visible: health.visible
    }

    Game.DamageArrows {
        id: damageArrows
        visible: health.visible
    }

    Game.DamageIcons {
        id: damageIcons
        visible: health.visible
    }

    Game.WeaponMenu {
        id: weaponMenu
    }

    Game.TrainSpeed {
        id: trainSpeed
        visible: currentState === gameState && player?.health > 0 && train && !player?.viewEntity
    }

    Game.Crosshair {
        id: crosshair
        visible: currentState === gameState && player?.health > 0 && !!player?.viewModel.visible
                 && !!player?.viewModel.current && !player?.viewEntity
    }

    Game.GameTitle {
        id: gameTitle
    }

    Game.Messages {
        id: messages
    }

    function processInput() {
        if (!player)
            return
        health.update()
        armor.update()
        flash.update()
        crosshair.update()
        ammo.update()
        history.update()
        damageArrows.update()
        damageIcons.update()
        weaponMenu.update()
        trainSpeed.update()
        gameTitle.update()
        messages.update()
    }

    function clear() {
        health.clear()
        armor.clear()
        ammo.clear()
        history.clear()
        damageArrows.clear()
        damageIcons.clear()
        weaponMenu.clear()
        trainSpeed.clear()
        gameTitle.clear()
        messages.clear()
    }
}
