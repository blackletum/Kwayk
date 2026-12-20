// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "../../../js/helpers.js" as Helpers

Attack {
    id: root

    readonly property int eventShot: 1

    property Component shell: null

    property real cone: 10
    property real shotTime: -Infinity

    name: "pistol"

    measure: "across"
    angle: 180
    needsLineOfFire: true

    onSequenceEvent: (event, options) => {
        if (event === root.eventShot)
            root.fire(root.target)
        else if (event === 5001)
            root.showFlash(parseInt(options))
    }

    Combat {
        id: combat
    }

    MuzzleFlash {
        id: flash
        parent: world
    }

    Sound {
        id: plGun1Sound
        ent: root.monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.3
        source: Qt.resolvedUrl("../../../Assets/sounds/weapons/pl_gun1.wav")
    }

    Sound {
        id: plGun2Sound
        ent: root.monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.3
        source: Qt.resolvedUrl("../../../Assets/sounds/weapons/pl_gun2.wav")
    }

    function fire(at) {
        if (!at)
            return
        if (time - shotTime > 2)
            cone = 10
        shotTime = time
        const spread = Math.tan(cone / 2 * Math.PI / 180)
        cone = Math.max(cone - 1, 2)

        const gun = muzzle()
        const dir = at.aimPoint().minus(gun)
        combat.fireBullets(gun, dir, spread, 20, 5, monster)
        combat.ejectShell(monster, gun, shell)
        const sound = Helpers.randomItem([plGun1Sound, plGun2Sound])
        sound.volume = 0.6 + Math.random() * 0.2
        sound.play()
    }

    function showFlash(options) {
        flash.show(muzzle(), options)
    }
}
