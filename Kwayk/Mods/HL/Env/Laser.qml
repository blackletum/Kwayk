// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int laserStartOn: 1
    readonly property int laserSparksStart: 16
    readonly property int laserSparksEnd: 32
    readonly property int laserDecal: 64

    property string source: ""
    property string endSprite: ""
    property string laserTarget: ""
    property int width: 0
    property int noiseAmplitude: 0
    property int textureScroll: 0
    property int framestart: 0
    property int frameCount: 1
    property int endFrames: 1
    property bool on: false
    property vector3d beamEnd: Qt.vector3d(0, 0, 0)
    property real damage: 0
    property real dmgtime: 0

    classname: "env_laser"
    solid: false

    use: laserUse

    Combat {
        id: combat
    }

    Component.onCompleted: {
        if ((spawnflags & laserStartOn) || !targetname)
            turnOn()
    }

    BeamPoints {
        id: beam
        parent: world
        visible: root.on && !root.removed
        startPos: root.position
        endPos: root.beamEnd
        sprite: root.source ? Qt.resolvedUrl("../Assets/" + root.source) : ""
        frameCount: root.frameCount
        startFrame: root.framestart
        beamColor: root.rendercolor
        brightness: root.renderamt / 255
        beamWidth: (root.width & 0xFF) * 0.001
        amplitude: (root.noiseAmplitude & 0xFF) * 0.01
        speed: (root.textureScroll & 0xFF) * 0.1
        freq: time * speed
    }

    SpriteModel {
        position: root.beamEnd.minus(root.position)
        visible: beam.visible && root.endSprite !== ""
        source: root.endSprite ? Qt.resolvedUrl("../Assets/" + root.endSprite) : ""
        frameCount: root.endFrames
        renderMode: RenderMode.Add
        color: root.rendercolor
        alphaFactor: root.renderamt / 255
        width: (frameWidth > 0 ? frameWidth : 64) / 100
        height: (frameHeight > 0 ? frameHeight : 64) / 100
    }

    Connections {
        target: world
        enabled: beam.visible
        function onPhysics() { beam.rebuild() }
    }

    function laserUse(other, caller, useType, value) {
        const wanted = useType === useOn ? true : useType === useOff ? false : !on
        if (wanted)
            turnOn()
        else
            turnOff()
    }

    function turnOn() {
        on = true
        dmgtime = time
        th.think = strike
        th.nextthink = time
    }

    function turnOff() {
        on = false
        th.nextthink = -1
    }

    function saveOwnState() {
        return { on }
    }

    function restoreOwnState(state) {
        if (state.on)
            turnOn()
        else
            turnOff()
    }

    function strike() {
        const targets = world.find("targetname", laserTarget)
        const target = targets[Math.floor(Math.random() * targets.length)]
        const aim = target ? target.scenePosition : beamEnd
        const trace = physicsSystem.castRay(position, aim.minus(position), Layers.Shot, [])
        beamEnd = trace.body && trace.fraction < 1 ? trace.position : aim

        if (spawnflags & laserSparksStart)
            particles.sparkEffect(position)
        if (spawnflags & laserSparksEnd)
            particles.sparkEffect(beamEnd)

        if (trace.body && trace.fraction < 1)
            hit(trace, damage * (time - dmgtime))
        dmgtime = time
        th.nextthink = time + 0.1
    }

    function hit(trace, amount) {
        const target = trace.body.userData
        if ((spawnflags & laserDecal) && !target?.bleeds)
            decals.spawnBulletHole(trace.position, trace.normal)
        if (!target?.takedamage || amount <= 0)
            return
        const dir = beamEnd.minus(position).normalized()
        combat.t_damage(target, root, root, combat.hitPart(trace, dir, amount, "laser"), "laser")
    }

    function fireAt(from, trace) {
        position = from
        beamEnd = trace.position
        on = true
        beam.rebuild()
        if (trace.body && trace.fraction < 1)
            hit(trace, damage)
    }
}
