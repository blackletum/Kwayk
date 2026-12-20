// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

WalkingMonster {
    id: root

    readonly property alias ragdoll: ragdoll

    property real alertFinished: 0

    classname: "monster_rat"
    componentUrl: Qt.resolvedUrl("Rat.qml")
    side: "vermin"
    modelComponent: Assets.Bigrat {}
    health: 8
    takedamage: damageYes
    mins: Qt.vector3d(-0.04, 0, -0.04)
    maxs: Qt.vector3d(0.04, 0.06, 0.04)
    view_ofs: Qt.vector3d(0, 0.06, 0)
    characterPadding: 0.005
    mass: 1
    yawSpeed: 45

    moveTo {
        agent: world.cockroachAgent
        walk: "walk2"
        walkYawSpeed: 45
        standYawSpeed: 45
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: RatRagdoll {}
    }

    Hearing {
        onSensed: data => root.alert(data.position)
    }

    onHurt: attacker => {
        if (attacker)
            alert(attacker.position)
    }

    function decide() {
        if (!corner || time < alertFinished || moveTo.running)
            return
        startAction(moveTo, { goal: corner.position, motion: "WALK" })
    }

    function alert(point) {
        idealYaw = yawTo(point)
        alertFinished = time + 20
        if (moveTo.running)
            stand()
    }

    function gib() {
        if (removed)
            return
        const floor = physicsSystem.castRay(position.plus(Qt.vector3d(0, 0.04, 0)),
                                            Qt.vector3d(0, -0.2, 0), Layers.World, [])
        if (floor.fraction < 1)
            world.decals.spawnBloodDecal(floor.position, floor.normal, false)

        ragdoll.destroyBody()
        subRemove()
    }

    sequences: [
        { name: "idle4", index: 0, startFrame: 0, endFrame: 2667, fps: 15, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 4 },
        { name: "idle5", index: 1, startFrame: 0, endFrame: 2467, fps: 15, numFrames: 38, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "idle6", index: 2, startFrame: 0, endFrame: 3333, fps: 15, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "idle7", index: 3, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 20 },
        { name: "walk2", index: 4, startFrame: 0, endFrame: 1267, fps: 15, numFrames: 20, linearMovement: Qt.vector3d(7.651832103729248, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "jump", index: 5, startFrame: 0, endFrame: 1133, fps: 15, numFrames: 18, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "eat", index: 6, startFrame: 0, endFrame: 1667, fps: 15, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 35, actWeight: 1 },
        { name: "die1", index: 7, startFrame: 0, endFrame: 2333, fps: 15, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 36, actWeight: 1 }
    ]
}
