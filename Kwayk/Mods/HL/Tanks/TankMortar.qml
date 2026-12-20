// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Tank {
    property int magnitude: 0

    classname: "func_tankmortar"

    Component {
        id: explosionComponent
        Explosion {}
    }

    function fire() {
        const trace = traceShot()
        const explosion = explosionComponent.createObject(world, { position: trace.position, magnitude })
        explosion.release.connect(() => explosion.destroy())
        explosion.explode(trace)
        if (magnitude > 0)
            combat.t_radiusDamage(explosion, attacker, magnitude, magnitude * 0.025)
    }
}
