// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Entity {
    id: root

    readonly property int controlRandom: 0
    readonly property int controlActivator: 1
    readonly property int controlTable: 2

    property int control: controlRandom
    property int count: 0
    property real spread: 0
    property string xController: ""
    property string yController: ""

    classname: "func_mortar_field"
    solid: false
    visible: false

    use: (activator, caller, useType, value) => fire(activator)

    Combat {
        id: combat
    }

    Sound {
        id: mortarSound
        length: 2.4
        source: Qt.resolvedUrl("../Assets/sounds/weapons/mortar.wav")
    }

    Shake {
        id: shake
        parent: world
        amplitude: 25
        frequency: 150
        duration: 1
        radius: 7.5
    }

    Component {
        id: shellComponent
        Think {}
    }

    Component {
        id: explosionComponent
        Explosion { magnitude: 200 }
    }

    Component {
        id: trailComponent
        BeamPoints {
            id: trail
            sprite: Qt.resolvedUrl("../Assets/sprites/lgtning.png")
            frameCount: 3
            beamColor: "#ffa064"
            brightness: 128 / 255
            beamWidth: 0.04
            Think {
                Component.onCompleted: next(() => trail.destroy(), 0.1)
            }
        }
    }

    function fire(activator) {
        mortarSound.play()
        const aim = strikePoint(activator)
        let delay = 2.5
        for (let i = 0; i < count; ++i) {
            const off = Qt.vector3d(M.random(-spread, spread), 0, M.random(-spread, spread))
            const ground = groundUnder(aim.plus(off))
            const shell = shellComponent.createObject(root)
            shell.next(() => {
                explode(ground, activator)
                shell.destroy()
            }, delay)
            delay += M.random(0.2, 0.5)
        }
    }

    function strikePoint(activator) {
        let x = absmin.x + Math.random() * size.x
        let z = absmin.z + Math.random() * size.z

        if (control === controlActivator && activator) {
            x = activator.position.x
            z = activator.position.z
        } else if (control === controlTable) {
            // map x runs along -z, y along -x
            const xPart = controllerPart(xController)
            if (xPart !== null)
                z = absmax.z - xPart * size.z
            const yPart = controllerPart(yController)
            if (yPart !== null)
                x = absmax.x - yPart * size.x
        }

        return Qt.vector3d(x, absmax.y, z)
    }

    function controllerPart(name) {
        const controller = world.find("targetname", name)[0]
        if (!controller)
            return null
        return M.bound(0, controller.part, 1)
    }

    function groundUnder(top) {
        const down = Qt.vector3d(0, -40.96, 0)
        const hit = physicsSystem.castRay(top, down, Layers.World, [])
        if (hit.body && hit.fraction < 1)
            return hit.position
        return top.plus(down)
    }

    function explode(ground, activator) {
        const up = Qt.vector3d(0, 10.24, 0)
        trailComponent.createObject(world, { startPos: ground, endPos: ground.plus(up) })

        const ospreys = world.find("classname", "monster_osprey")
        const passed = ospreys.map(osprey => osprey.body).filter(body => body)
        const hit = physicsSystem.castRay(ground.plus(up), up.times(-2), Layers.Normal, passed)
        const explosion = explosionComponent.createObject(world, { position: ground })
        explosion.release.connect(() => explosion.destroy())
        const org = explosion.explode(hit)
        const magnitude = explosion.magnitude
        combat.t_radiusDamage({ position: org }, activator ?? world, magnitude, magnitude * 0.025, passed)

        shake.position = ground
        shake.use(player, root, useOn, 0)
    }
}
