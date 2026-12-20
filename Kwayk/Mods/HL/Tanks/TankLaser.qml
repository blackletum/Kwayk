// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Tank {
    id: root

    property string laserentity: ""
    property var laser: null
    property real laserTime: -1

    classname: "func_tanklaser"

    Component.onCompleted: Qt.callLater(findLaser)

    Connections {
        target: world
        function onPhysics() {
            if (root.laser && root.laserTime < time)
                root.laser.on = false
        }
    }

    function findLaser() {
        laser = world.find("targetname", laserentity).find(ent => ent.classname === "env_laser") ?? null
        if (!laser) {
            console.log("No tank laser", laserentity)
            subRemove()
            return
        }
        laser.turnOff()
    }

    function fire(count = 1) {
        if (!laser)
            return
        for (let i = 0; i < count; ++i)
            laser.fireAt(muzzle, traceShot())
        laserTime = time
    }

    function endFire() {
        if (laser)
            laser.on = false
    }
}
