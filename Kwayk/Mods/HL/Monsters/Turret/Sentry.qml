// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M

Turret {
    id: root

    property real fallYaw: 0
    property vector3d blow
    property real blowAt: -1

    classname: "monster_sentry"
    modelComponent: Assets.Sentry {}

    bodyShape: SentryShape {
        monster: root
    }

    health: 40
    damage: 4
    bodyWidth: 0.32
    bodyHeight: 1.28
    eyeHeight: 0.48
    pitchDown: 60
    pitchType: 0x0010
    pitchAxis: Qt.vector3d(0, 1, 0)
    pitchStart: -60
    pitchEnd: 60
    folds: false
    wakes: true
    flashOptions: 21
    sparksTime: 8
    collapses: true

    turretRecords: ({
        alert: [],
        deploy: ["turret/tu_deploy"],
        ping: ["turret/tu_ping"],
        shot: ["weapons/hks1", "weapons/hks2", "weapons/hks3"]
    })

    deathRecords: ["turret/tu_die", "turret/tu_die2", "turret/tu_die3"]

    pain: (attacker, damage) => root.wake()
    fallOver: attacker => root.turnToFall(attacker)
    armor: (trace, damage, kind, dir) => root.markBlow(dir)

    sequences: [
        { name: "idle_off", index: 0, startFrame: 0, endFrame: 0, fps: 1, numFrames: 1, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "fire", index: 1, startFrame: 0, endFrame: 800, fps: 20, numFrames: 17, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 0, event: 5001, options: "21" }, { frame: 2, event: 5001, options: "21" }, { frame: 4, event: 5001, options: "31" }, { frame: 6, event: 5001, options: "21" }, { frame: 8, event: 5001, options: "21" }, { frame: 10, event: 5001, options: "31" }, { frame: 12, event: 5001, options: "21" }, { frame: 14, event: 5001, options: "21" }] },
        { name: "spin", index: 2, startFrame: 0, endFrame: 800, fps: 20, numFrames: 17, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "deploy", index: 3, startFrame: 0, endFrame: 350, fps: 20, numFrames: 8, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "retire", index: 4, startFrame: 0, endFrame: 700, fps: 10, numFrames: 8, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "die", index: 5, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]

    function markBlow(dir) {
        blow = dir
        blowAt = time
        return null
    }

    function turnToFall(attacker) {
        const way = blowAt === time ? blow : middle(root).minus(attacker?.position ?? position)
        const across = Qt.vector3d(way.x, 0, way.z)
        if (across.length() < 0.001)
            return
        const turns = Math.round(M.angleDistance(M.vectoyaw(across), eulerRotation.y + fallYaw) / 120)
        const yaw = M.anglemod(eulerRotation.y + turns * 120)
        eulerRotation.y = yaw
        idealYaw = yaw
        gun.yaw = M.angleDistance(gun.yaw - turns * 120, 0)
    }
}
