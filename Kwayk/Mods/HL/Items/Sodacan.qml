// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    id: root

    property int skin: 0
    property var beverage: null

    classname: "item_sodacan"
    componentUrl: Qt.resolvedUrl("Sodacan.qml")

    itemSize: Qt.vector3d(0.08, 0.08, 0.08)

    model: Assets.Can {
        textureSkin: root.skin
    }

    Sound {
        id: bounceSound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.5
        source: Qt.resolvedUrl("../Assets/sounds/weapons/g_bounce3.wav")
    }

    Component.onCompleted: {
        th.think = ready
        th.nextthink = time + 0.5
    }

    function ready() {
        touch = canTouch
        if (beverage)
            bounceSound.play()
    }

    function canTouch(other) {
        if (other.classname !== "player" || other.health <= 0)
            return

        if (other.health < 100)
            other.health += 1

        activator = other
        subRemove()
        removeItem()
    }

    function saveOwnState() {
        return Object.assign(itemState(), { skin, beverage: game.entityRef(beverage) })
    }

    function restoreOwnState(state, shift) {
        restoreItem(state, shift)
        skin = state.skin
        beverage = game.entityOf(state.beverage)
        if (beverage)
            beverage.can = root
    }
}
