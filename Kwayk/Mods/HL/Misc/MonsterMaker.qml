// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int makerStartOn: 1
    readonly property int makerSingleUse: 4
    readonly property int makerMonsterClip: 8

    property string monstertype: ""
    property int monstercount: 0
    property int maxLiveChildren: 0
    property Component monsterComponent: null
    property int spawned: 0
    property bool active: false
    property var made: []

    readonly property bool singleUse: targetname !== "" && (spawnflags & makerSingleUse) !== 0
    readonly property bool exhausted: monstercount > 0 && spawned >= monstercount

    classname: "monstermaker"
    solid: false
    visible: false
    mins: Qt.vector3d(-0.16, 0, -0.16)
    maxs: Qt.vector3d(0.16, 0.72, 0.16)
    use: targetname ? makerUse : null

    BoxShape {
        id: spawnBox
        convexRadius: 0
    }

    Component.onCompleted: {
        if (!monstertype || !monsterComponent || singleUse)
            return
        if (targetname && !(spawnflags & makerStartOn))
            return

        active = true
        const wait = targetname ? 0 : delay
        world.callLater(() => {
            if (active && !removed && th.nextthink <= 0)
                th.next(makerThink, Math.max(0, wait - frameTime))
        })
    }

    function saveOwnState() {
        return {
            spawned,
            active,
            waiting: Math.max(0, th.nextthink - time),
            activator: game.entityRef(activator)
        }
    }

    function restoreOwnState(state) {
        spawned = state.spawned
        active = state.active
        activator = game.entityOf(state.activator)
        if (active)
            th.next(makerThink, state.waiting)
        else
            th.nextthink = 0
    }

    function makerUse(other, caller, useType = useToggle) {
        if (removed || exhausted || !monstertype || !monsterComponent)
            return

        if (singleUse) {
            activator = other
            attempt()
            return
        }

        if ((active && useType === useOn) || (!active && useType === useOff))
            return

        active = !active
        if (active) {
            activator = other
            makerThink()
        } else {
            th.nextthink = 0
        }
    }

    function makerThink() {
        th.next(makerThink, Math.max(0, delay))
        attempt()
    }

    function attempt() {
        if (removed || exhausted || !monstertype || monsterComponent?.status !== Component.Ready)
            return

        made = made.filter(child => child?.health > 0 && !child.removed)
        if (maxLiveChildren > 0 && made.length >= maxLiveChildren)
            return

        const floor = physicsSystem.castRay(position, Qt.vector3d(0, -20.48, 0), Layers.World, [])
        const bottom = floor.fraction < 1 ? Math.min(absmin.y, floor.position.y) : absmin.y
        const low = Qt.vector3d(absmin.x, bottom, absmin.z)
        spawnBox.extents = absmax.minus(low)
        const trans = Qt.matrix4x4()
        trans.translate(low.plus(absmax).times(0.5))
        const hits = physicsSystem.collideShape(spawnBox, trans, Qt.vector3d(0, 0, 0), Layers.Agent, [], 64)
        if (hits.some(hit => {
            const ent = hit.body2?.userData
            return ent && (ent.monster || ent === player) && !ent.removed && ent.health > 0
        })) {
            return
        }

        const initial = { position, eulerRotation }
        if (spawnflags & makerMonsterClip)
            initial.spawnflags = 4

        const child = monsterComponent.createObject(world, initial)
        if (!child)
            return

        ++spawned
        made = made.concat([child])
        if (exhausted) {
            active = false
            th.nextthink = 0
        }
        useTargets(useToggle, 0, true)
    }
}
