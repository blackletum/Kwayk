// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "../js/helpers.js" as Helpers

Entity {
    id: root

    readonly property int beamStartOn: 1
    readonly property int beamToggle: 2
    readonly property int beamRandom: 4
    readonly property int beamRing: 8
    readonly property int beamSparkStart: 16
    readonly property int beamSparkEnd: 32
    readonly property int beamFadeIn: 128
    readonly property int beamFadeOut: 256

    property string source: ""
    property string lightningStart: ""
    property string lightningEnd: ""
    property real life: 0
    property real strikeTime: 0
    property real radius: 0
    property int boltWidth: 0
    property int noiseAmplitude: 0
    property int textureScroll: 0
    property int framestart: 0
    property int framerate: 0
    property int frameCount: 1

    readonly property bool strikeMode: life !== 0 || (spawnflags & beamRing)

    readonly property url sprite: source ? Qt.resolvedUrl("../Assets/" + source) : ""
    readonly property real thickness: (boltWidth & 0xFF) * 0.001
    readonly property real amplitude: (noiseAmplitude & 0xFF) * 0.01
    readonly property real scroll: (textureScroll & 0xFF) * 0.1

    property bool on: false
    property bool striking: false
    property bool used: false

    property Node startNode: null
    property Node endNode: null
    property var strikes: []
    property var pool: []

    classname: "env_beam"
    use: beamUse

    onRemovedChanged: {
        for (const item of strikes.concat(pool))
            item.destroy()
        strikes = []
        pool = []
    }

    Component.onCompleted: {
        if (!source) {
            subRemove()
            return
        }

        th.think = start
        th.nextthink = time + 0.1
    }

    function saveOwnState() {
        return { on, striking, used }
    }

    function restoreOwnState(state) {
        th.think = () => {
            start()
            used = state.used
            if (!strikeMode) {
                on = state.on
                return
            }
            striking = state.striking
            if (!striking) {
                th.nextthink = 0
                return
            }
            th.think = strike
            th.nextthink = time + 0.1
        }
        th.nextthink = time + 0.1
    }

    function beamUse(activator, caller, useType, value) {
        if (!strikeMode) {
            const show = useType === useOn || (useType !== useOff && !on)
            if (show && !on)
                sparks(pointOf(startNode), pointOf(endNode))
            on = show
            return
        }

        if (used && !(spawnflags & beamToggle))
            return
        used = true

        if (striking) {
            striking = false
            th.nextthink = 0
            return
        }

        striking = true
        th.think = strike
        th.nextthink = time + 0.1
    }

    function firstEntity(name) {
        if (!name)
            return null
        // NEEDS REFACTOR!!!!
        const ents = world.find("targetname", name)
        return ents.length > 0 ? ents[0] : null
    }

    function randomEntity(name) {
        if (!name)
            return null
        // NEEDS REFACTOR!!!!
        const ents = world.find("targetname", name)
        return ents.length > 0 ? Helpers.randomItem(ents) : null
    }

    function isPoint(ent) {
        if (!ent.body)
            return true
        if (ent.classname === "info_target" || ent.classname === "info_landmark" || ent.classname === "path_corner")
            return true
        return false
    }

    function pointOf(ent) {
        return ent ? ent.scenePosition : Qt.vector3d(0, 0, 0)
    }

    function sparks(from, to) {
        if (spawnflags & beamSparkStart)
            particles.sparkEffect(from)
        if (spawnflags & beamSparkEnd)
            particles.sparkEffect(to)
    }

    function start() {
        if (!strikeMode) {
            startNode = firstEntity(lightningStart)
            endNode = firstEntity(lightningEnd)
            strikes = [strikeComponent.createObject(world, { startNode: startNode, endNode: endNode })]
            if (!targetname || (spawnflags & beamStartOn)) {
                on = true
                sparks(pointOf(startNode), pointOf(endNode))
            }
            return
        }

        if (targetname && !(spawnflags & beamStartOn))
            return

        striking = true
        th.think = strike
        th.nextthink = time + 0.9
    }

    function randomDirection() {
        let dir
        do {
            dir = Qt.vector3d(Math.random() * 2 - 1, Math.random() * 2 - 1, Math.random() * 2 - 1)
        } while (dir.length() === 0)
        return dir.normalized()
    }

    function trace(from, delta) {
        const hit = physicsSystem.castRay(from, delta, Layers.BP_Solid, Layers.Solid, [])
        return hit.body && hit.fraction < 1 ? hit : null
    }

    function strikeWall(from) {
        for (let i = 0; i < 10; ++i) {
            const hit = trace(from, randomDirection().times(radius))
            if (hit && hit.fraction >= 0.1)
                return { from: from, to: hit.position }
        }
        return null
    }

    function strikeAround() {
        for (let i = 0; i < 10; ++i) {
            const dir = randomDirection()
            let away = randomDirection()
            if (away.dotProduct(dir) >= 0)
                away = away.times(-1)

            const a = trace(scenePosition, dir.times(radius))
            const b = a ? trace(scenePosition, away.times(radius)) : null
            if (!b)
                continue

            const gap = b.position.minus(a.position)
            if (gap.length() < radius * 0.1)
                continue
            if (trace(a.position.plus(gap.times(0.01)), gap.times(0.98)))
                continue

            return { from: a.position, to: b.position }
        }
        return null
    }

    function spawnStrike(props, ring = false) {
        props.die = time + life
        let item = pool.pop()
        if (item) {
            item.startNode = props.startNode ?? null
            item.endNode = props.endNode ?? null
            item.startPos = props.startPos ?? Qt.vector3d(0, 0, 0)
            item.endPos = props.endPos ?? Qt.vector3d(0, 0, 0)
            item.die = props.die
            item.freq = time * scroll
            item.rebuild()
            item.pooled = false
        } else if (ring) {
            item = ringComponent.createObject(world, props)
        } else {
            item = strikeComponent.createObject(world, props)
        }
        sparks(item.startPos, item.endPos)
        strikes = strikes.concat([item])
    }

    function expired(item) {
        return life > 0 && time >= item.die
    }

    function updateStrikes() {
        if (strikes.some(expired)) {
            for (const item of strikes) {
                if (expired(item)) {
                    item.pooled = true
                    pool.push(item)
                }
            }
            strikes = strikes.filter(item => !expired(item))
        }

        for (const item of strikes) {
            if (!item.visible)
                continue
            item.freq = time * scroll
            item.rebuild()
        }
    }

    function strikeOnce() {
        if (lightningStart && lightningEnd) {
            const from = randomEntity(lightningStart)
            const to = randomEntity(lightningEnd)
            if (!from || !to)
                return

            const points = isPoint(from) || isPoint(to)
            if (spawnflags & beamRing) {
                if (!points)
                    spawnStrike({ startNode: from, endNode: to }, true)
                return
            }

            const props = { startPos: pointOf(from), endPos: pointOf(to) }
            if (!isPoint(from))
                props.startNode = from
            if (!isPoint(to))
                props.endNode = to
            spawnStrike(props)
            return
        }

        let segment = null
        if (lightningStart) {
            const from = randomEntity(lightningStart)
            if (!from) {
                console.log(`env_beam: unknown entity "${lightningStart}"`)
                return
            }
            segment = strikeWall(pointOf(from))
        } else if (!lightningEnd) {
            segment = strikeAround()
        }

        if (segment)
            spawnStrike({ startPos: segment.from, endPos: segment.to })
    }

    function strike() {
        if (!striking)
            return

        strikeOnce()

        if (life === 0) {
            striking = false
            return
        }

        th.nextthink = time + life + (spawnflags & beamRandom ? Math.random() * strikeTime : strikeTime)
    }

    Connections {
        target: world
        enabled: root.strikes.length > 0 && (root.strikeMode || root.on)

        function onPhysics() {
            root.updateStrikes()
        }
    }

    Component {
        id: strikeComponent

        BeamPoints {
            property real die: 0
            property bool pooled: false

            visible: !pooled && (root.strikeMode || root.on)
            sprite: root.sprite
            frameCount: root.frameCount
            startFrame: root.framestart
            frameRate: root.strikeMode ? (root.framerate & 0xFF) * 0.1 : 0
            beamColor: root.rendercolor
            brightness: root.renderamt / 255
            beamWidth: root.thickness
            amplitude: root.amplitude
            speed: root.scroll
            fade: root.strikeMode ? BeamPointsGeometry.FadeNone
                : root.spawnflags & root.beamFadeIn ? BeamPointsGeometry.FadeIn
                : root.spawnflags & root.beamFadeOut ? BeamPointsGeometry.FadeOut
                : BeamPointsGeometry.FadeNone
        }
    }

    Component {
        id: ringComponent

        BeamRing {
            property real die: 0
            property bool pooled: false

            visible: !pooled
            sprite: root.sprite
            frameCount: root.frameCount
            startFrame: root.framestart
            frameRate: (root.framerate & 0xFF) * 0.1
            beamColor: root.rendercolor
            brightness: root.renderamt / 255
            beamWidth: root.thickness
            amplitude: root.amplitude
            speed: root.scroll
        }
    }
}
