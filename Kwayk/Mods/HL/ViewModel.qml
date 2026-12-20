// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL

Node {
    id: root

    property int weapon

    readonly property alias crowbar: crowbar
    readonly property alias glock: glock
    readonly property alias mp5: mp5
    readonly property alias python: python
    readonly property alias shotgun: shotgun
    readonly property alias crossbow: crossbow
    readonly property alias rpg: rpg
    readonly property alias gauss: gauss
    readonly property alias egon: egon
    readonly property alias hgun: hgun
    readonly property alias tripmine: tripmine
    readonly property alias handGrenade: handGrenade
    readonly property alias satchel: satchel
    readonly property alias snark: snark

    readonly property var slots: [slot1, slot2, slot3, slot4, slot5]
    readonly property var weapons: [crowbar, glock, python, mp5, shotgun, crossbow, rpg, gauss, egon, hgun, handGrenade,
                                    satchel, tripmine, snark]
    readonly property var current: findWeapon(weapon)

    readonly property var activeModel: current ? current.model : null

    property var previous: null

    onCurrentChanged: {
        previous?.holster()
        previous = current
        current?.draw()
    }

    onActiveModelChanged: syncViewModel()
    onVisibleChanged: syncViewModel()

    function syncViewModel() {
        main.viewModelRenderer.model = visible && !player.viewEntity ? activeModel : null
    }

    function findWeapon(item) {
        return weapons.find(next => next.item === item) ?? null
    }

    WeaponSlot {
        id: slot1
        number: 1
        weapons: [crowbar]

        Crowbar {
            id: crowbar
            visible: weapon === Defs.itCrowbar
        }
    }

    WeaponSlot {
        id: slot2
        number: 2
        weapons: [glock, python]

        Glock {
            id: glock
            visible: weapon === Defs.itGlock
        }

        Python {
            id: python
            visible: weapon === Defs.itPython
        }
    }

    WeaponSlot {
        id: slot3
        number: 3
        weapons: [mp5, shotgun, crossbow]

        Mp5 {
            id: mp5
            visible: weapon === Defs.itMp5
        }

        Shotgun {
            id: shotgun
            visible: weapon === Defs.itShotgun
        }

        Crossbow {
            id: crossbow
            visible: weapon === Defs.itCrossbow
        }
    }

    WeaponSlot {
        id: slot4
        number: 4
        weapons: [rpg, gauss, egon, hgun]

        Rpg {
            id: rpg
            visible: weapon === Defs.itRpg
        }

        Gauss {
            id: gauss
            visible: weapon === Defs.itGauss
        }

        Egon {
            id: egon
            visible: weapon === Defs.itEgon
        }

        Hgun {
            id: hgun
            visible: weapon === Defs.itHgun
        }
    }

    WeaponSlot {
        id: slot5
        number: 5
        weapons: [handGrenade, satchel, tripmine, snark]

        HandGrenade {
            id: handGrenade
            visible: weapon === Defs.itHandGrenade
        }

        Satchel {
            id: satchel
            visible: weapon === Defs.itSatchel
        }

        Tripmine {
            id: tripmine
            visible: weapon === Defs.itTripmine
        }

        Snark {
            id: snark
            visible: weapon === Defs.itSnark
        }
    }
}
