// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    property var contents: ({})

    classname: "weaponbox"
    componentUrl: Qt.resolvedUrl("WeaponBox.qml")
    touch: boxTouch
    model: Assets.W_weaponbox {}

    function boxTouch(other) {
        if (other.classname !== "player")
            return
        if (other.health <= 0)
            return

        const thrown = Defs.itHandGrenade | Defs.itSatchel | Defs.itTripmine
        let given = false
        for (const type in contents) {
            const owner = other.viewModel.weapons.find(next => next.ammoType === type || next.ammo2Type === type)
            if ((owner.item & thrown) && !(other.items & owner.item)) {
                other.items |= owner.item
                other.weaponPickedUp(owner.item)
                given = true
            }
            if (giveAmmo(other, type, contents[type]))
                given = true
        }
        if (!given)
            return

        other.clipPickup()
        subRemove()
        removeItem()
    }
}
