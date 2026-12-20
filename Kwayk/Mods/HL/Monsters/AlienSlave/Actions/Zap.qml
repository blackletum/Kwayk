// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Attack {
    id: root

    readonly property int eventCharge: 3
    readonly property int eventShot: 4
    readonly property int eventEnd: 5

    property var seenAt: () => target.position

    property var sparks: []
    property var bolts: []

    name: "zap"
    measure: "feet"

    onRunningChanged: {
        if (running)
            priority = 3
        else
            clear()
    }

    onSequenceEvent: (event, options) => {
        if (root.monster.dead || root.monster.health <= 0)
            return
        if (event === root.eventCharge)
            root.charge()
        else if (event === root.eventShot)
            root.shoot()
        else if (event === root.eventEnd)
            root.clearBolts()
    }

    Combat {
        id: combat

        onLightningHit: position => {
            impactSoundComponent.createObject(world, { offset: position.minus(world.position) })
        }
    }

    Sound {
        id: zap4Sound
        ent: root.monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 2.7
        source: Qt.resolvedUrl("../../../Assets/sounds/debris/zap4.wav")
    }

    Sound {
        id: hwShoot1Sound
        ent: root.monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 1.3
        source: Qt.resolvedUrl("../../../Assets/sounds/hassault/hw_shoot1.wav")
    }

    Component {
        id: impactSoundComponent

        Sound {
            id: electro4Sound
            ent: world
            attenuationType: Defs.attnNorm
            volume: 0.5
            length: 0.9
            autoPlay: true
            source: Qt.resolvedUrl("../../../Assets/sounds/weapons/electro4.wav")

            // expires even without an audio slot
            Think {
                Component.onCompleted: next(() => electro4Sound.destroy(), electro4Sound.length + 0.1)
            }
        }
    }

    Component {
        id: beamComponent
        BeamPoints {
            sprite: Qt.resolvedUrl("../../../Assets/sprites/lgtning.png")
            frameCount: 3
        }
    }

    Component {
        id: sparkComponent
        BeamPoints {
            property vector3d offset

            sprite: Qt.resolvedUrl("../../../Assets/sprites/lgtning.png")
            frameCount: 3
        }
    }

    Component {
        id: lightComponent
        Dlight {}
    }

    Connections {
        target: world
        enabled: root.sparks.length > 0 || root.bolts.length > 0

        function onPhysics() {
            for (const spark of root.sparks)
                spark.endPos = root.sparkEnd(spark)
            for (const beam of root.sparks.concat(root.bolts))
                beam.rebuild()
        }
    }

    function hand(side) {
        return side < 0 ? monster.modelItem.leftHand : monster.modelItem.rightHand
    }

    function charge() {
        zap4Sound.play()
        if (!sparks.length)
            light()
        for (const side of [-1, 1]) {
            if (sparks.length < 8)
                spark(side)
        }
        const brightness = Math.min(sparks.length * 32, 255) / 255
        for (const beam of sparks)
            beam.brightness = brightness
    }

    function spark(side) {
        const across = side * Math.random()
        const upDown = Math.random() * 2 - 1
        const length = 0.5 + Math.random() * 0.5
        const offset = Qt.vector3d(across, upDown, 0).normalized().times(length)
        const spark = sparkComponent.createObject(world, {
            startNode: hand(side),
            offset,
            beamColor: Qt.rgba(96 / 255, 128 / 255, 16 / 255, 1),
            beamWidth: 0.03,
            amplitude: 0.8
        })
        spark.endPos = sparkEnd(spark)
        sparks = sparks.concat([spark])
    }

    function sparkEnd(spark) {
        const right = monster.right.times(spark.offset.x)
        const up = Qt.vector3d(0, spark.offset.y, 0)
        return spark.startNode.scenePosition.plus(right).plus(up)
    }

    function light() {
        const dl = lightComponent.createObject(world, {
            position: monster.position.plus(monster.forward.times(0.02)),
            color: Qt.rgba(255 / 255, 180 / 255, 96 / 255, 1),
            radius: 1.2,
            die: time + 2
        })
        dl.expired.connect(() => dl.destroy())
    }

    function shoot() {
        zap4Sound.stop()
        clearSparks()
        if (!target)
            return
        hwShoot1Sound.play()
        const left = hand(-1)
        const right = hand(1)
        const start = left.scenePosition.plus(right.scenePosition).times(0.5)
        const point = seenAt().plus(target.aimPoint().minus(target.position))
        const dir = point.minus(start).normalized()
        const end = combat.fireLightning(start, dir, 10.24, 20, monster, ["monster_alien_slave"])
        bolts = [left, right].map(node => beamComponent.createObject(world, {
            startNode: node,
            endPos: end,
            beamColor: Qt.rgba(180 / 255, 255 / 255, 96 / 255, 1),
            beamWidth: 0.05,
            amplitude: 0.2
        }))
        pauseFinished = time + 0.5 + Math.random() * 3.5
    }

    function clearSparks() {
        for (const beam of sparks)
            beam.destroy()
        sparks = []
    }

    function clearBolts() {
        for (const beam of bolts)
            beam.destroy()
        bolts = []
    }

    function clear() {
        zap4Sound.stop()
        clearSparks()
        clearBolts()
    }
}
