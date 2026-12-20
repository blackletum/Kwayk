// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M

WalkingMonster {
    id: root

    readonly property int sackGroup: 1
    readonly property int eventStep1: 1
    readonly property int eventStep2: 2
    readonly property int eventStep3: 3
    readonly property int eventStep4: 4
    readonly property int eventSack: 5
    readonly property int eventRoar: 14
    readonly property int eventFlinch: 15

    property string netname: ""
    property real minHealth: 1
    property var hitbox: null
    property real armorHitAt: -1
    property real sackPainFinished: 0

    classname: "monster_bigmomma"
    side: "alienMonsters"
    modelComponent: Assets.Big_mom {}
    health: 225
    takedamage: damageYes
    yellowBlood: true
    mins: Qt.vector3d(-0.32, 0, -0.32)
    maxs: Qt.vector3d(0.32, 1.9, 0.32)
    view_ofs: Qt.vector3d(0, 1.3, 0)
    bloodScale: 4
    maySleep: !path.walking

    armor: (trace, damage, kind) => root.armorHit(trace, damage, kind)
    pain: (attacker, damage) => root.painFrom(attacker, damage)

    moveTo {
        agent: world.gargantuaAgent
        walk: "walk"
        walkYawSpeed: 90
        run: "run"
        runYawSpeed: 90
        standYawSpeed: 90
    }

    Component.onCompleted: hitbox = hitboxComponent.createObject(world)

    Component.onDestruction: hitbox?.destroy()

    onSequenceEvent: (event, options) => {
        if (event === eventStep1 || event === eventStep3) {
            playOneOf(leftStepSound, ["gonarch/gon_step1", "gonarch/gon_step2", "gonarch/gon_step3"])
        } else if (event === eventStep2 || event === eventStep4) {
            playOneOf(rightStepSound, ["gonarch/gon_step1", "gonarch/gon_step2", "gonarch/gon_step3"])
        } else if (event === eventSack) {
            if (Math.random() < 0.3)
                playOneOf(gonSackSound, ["gonarch/gon_sack1", "gonarch/gon_sack2", "gonarch/gon_sack3"])
        } else if (event === eventRoar) {
            playOneOf(gonAlertSound, ["gonarch/gon_alert1", "gonarch/gon_alert2", "gonarch/gon_alert3"])
        } else if (event === mortar.event) {
            playOneOf(gonAttackWeaponSound, ["gonarch/gon_attack1", "gonarch/gon_attack2", "gonarch/gon_attack3"])
        } else if (event === birth.eventBirth) {
            playOneOf(gonBirthSound, ["gonarch/gon_birth1", "gonarch/gon_birth2", "gonarch/gon_birth3"])
            playOneOf(gonAttackWeaponSound, ["gonarch/gon_attack1", "gonarch/gon_attack2", "gonarch/gon_attack3"])
        } else if (event === eventFlinch) {
            playOneOf(gonPainSound, ["gonarch/gon_pain2", "gonarch/gon_pain4", "gonarch/gon_pain5"])
        }
    }

    Component {
        id: hitboxComponent

        Body {
            shape: BigMommaShape {
                monster: root
            }
            objectLayer: Layers.Hitbox
            motionType: Body.Static
            userData: root
            simulationEnabled: root.solid
            position: root.position
            rotation: root.rotation
        }
    }

    Sight {
        id: sight
        range: 20
        fov: 70
    }

    Chase {
        id: chase
        agent: world.gargantuaAgent
        run: "run"
        runYawSpeed: 90
    }

    Mortar {
        id: mortar
        activity: 28
        range: 8
        yawSpeed: 90
        throwSequence: "mortar"
        event: 11
    }

    Melee {
        id: claw
        activity: 30
        range: 1.7
        measure: "across"
        angle: 45
        yawSpeed: 90
        blows: [
            { event: 10, damage: 60, forward: 2.2, up: 2 },
            { event: 8, damage: 60, forward: 1.5, up: 2.5, side: -2 },
            { event: 9, damage: 60, forward: 1.5, up: 2.5, side: 2 }
        ]
        reach: 1.3
        box: Qt.vector3d(1.3, 0.65, 1.3)
        strikeFrom: () => root.position.plus(Qt.vector3d(0, 0.325, 0))
        viewPunch: -15

        onRunningChanged: {
            if (running)
                root.playOneOf(gonAttackVoiceSound, ["gonarch/gon_attack1", "gonarch/gon_attack2",
                                                     "gonarch/gon_attack3"])
        }
        onStruck: hit => {
            if (hit)
                root.playOneOf(clawStrikeSound, ["zombie/claw_strike1", "zombie/claw_strike2", "zombie/claw_strike3"])
        }
    }

    Birth {
        id: birth
        activity: 31
        yawSpeed: 90

        onBabyDied: {
            if (root.health > 0 && !root.dead)
                root.playOneOf(gonChilddieSound, ["gonarch/gon_childdie1", "gonarch/gon_childdie2",
                                                  "gonarch/gon_childdie3"])
        }
    }

    Hostile {
        id: hostile
        senses: [sight]
        actions: [moveTo, chase, mortar, claw, birth]
    }

    MommaPath {
        id: path
        actions: [moveTo, play, idle]
    }

    // left and right legs apart
    Sound {
        id: leftStepSound
        ent: root
        channel: Defs.chanItem
        attenuationType: Defs.attnNorm
        length: 1
    }

    Sound {
        id: rightStepSound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        length: 1
    }

    Sound {
        id: gonSackSound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        length: 2.2
    }

    Sound {
        id: gonBirthSound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        length: 2.3
    }

    Sound {
        id: gonAttackVoiceSound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.8
    }

    Sound {
        id: gonAlertSound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 2.2
    }

    Sound {
        id: gonPainSound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 3.4
    }

    Sound {
        id: gonAttackWeaponSound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 1.8
    }

    Sound {
        id: clawStrikeSound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 1
    }

    Sound {
        id: gonChilddieSound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 3.5
    }

    function decide() {
        if (path.decide())
            return
        hostile.decide()
    }

    function goTo(params) {
        startAction(moveTo, params)
        return moveTo
    }

    function armorHit(trace, damage, kind) {
        if (trace.body.shape.getSubShapeUserData(trace.subShapeID2) === sackGroup) {
            if (time >= sackPainFinished) {
                sackPainFinished = time + M.random(1, 3)
                playOneOf(gonPainSound, ["gonarch/gon_pain2", "gonarch/gon_pain4", "gonarch/gon_pain5"])
            }
            return null
        }
        if (kind === "blast")
            return damage
        if (armorHitAt !== time) {
            particles.sparkEffect(trace.position)
            materialSounds.ric(trace.position)
        }
        armorHitAt = time
        return 0
    }

    function painFrom(attacker, damage) {
        if (damage > 0 && !path.walking)
            hostile.pain(attacker, damage)
        else
            hurt(attacker)
    }

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1, events: [{ frame: 1, event: 5, options: "" }, { frame: 10, event: 5, options: "" }, { frame: 20, event: 5, options: "" }] },
        { name: "idle2", index: 1, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1, events: [{ frame: 8, event: 5, options: "" }, { frame: 15, event: 5, options: "" }] },
        { name: "walk", index: 2, startFrame: 0, endFrame: 1371, fps: 35, numFrames: 49, linearMovement: Qt.vector3d(178.39651489257812, 0, 0), loop: true, activity: 3, actWeight: 1, events: [{ frame: 20, event: 1, options: "" }, { frame: 24, event: 2, options: "" }, { frame: 47, event: 3, options: "" }, { frame: 48, event: 4, options: "" }] },
        { name: "run", index: 3, startFrame: 0, endFrame: 786, fps: 28, numFrames: 23, linearMovement: Qt.vector3d(314.0459899902344, 0, 0), loop: true, activity: 4, actWeight: 1, events: [{ frame: 7, event: 5, options: "" }, { frame: 4, event: 1, options: "" }, { frame: 8, event: 2, options: "" }, { frame: 21, event: 3, options: "" }, { frame: 22, event: 4, options: "" }] },
        { name: "death", index: 4, startFrame: 0, endFrame: 3750, fps: 16, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 1, events: [{ frame: 1, event: 6, options: "" }] },
        { name: "claw", index: 5, startFrame: 0, endFrame: 1143, fps: 35, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 30, actWeight: 1, events: [{ frame: 15, event: 16, options: "" }, { frame: 20, event: 10, options: "" }, { frame: 30, event: 5, options: "" }] },
        { name: "claw2", index: 6, startFrame: 0, endFrame: 760, fps: 25, numFrames: 20, linearMovement: Qt.vector3d(0, 0, 0), activity: 30, actWeight: 2, events: [{ frame: 8, event: 16, options: "" }, { frame: 8, event: 14, options: "" }, { frame: 8, event: 8, options: "" }] },
        { name: "claw3", index: 7, startFrame: 0, endFrame: 688, fps: 32, numFrames: 23, linearMovement: Qt.vector3d(0, 0, 0), activity: 30, actWeight: 2, events: [{ frame: 8, event: 9, options: "" }, { frame: 8, event: 14, options: "" }] },
        { name: "spawn", index: 8, startFrame: 0, endFrame: 1500, fps: 20, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 31, actWeight: 1, events: [{ frame: 8, event: 12, options: "" }, { frame: 8, event: 17, options: "" }, { frame: 8, event: 16, options: "" }] },
        { name: "mortar", index: 9, startFrame: 0, endFrame: 800, fps: 20, numFrames: 17, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 1, events: [{ frame: 10, event: 11, options: "" }, { frame: 10, event: 16, options: "" }] },
        { name: "flinch", index: 10, startFrame: 0, endFrame: 889, fps: 18, numFrames: 17, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 1, events: [{ frame: 1, event: 15, options: "" }] },
        { name: "defend", index: 11, startFrame: 0, endFrame: 1500, fps: 20, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 2, actWeight: 1 },
        { name: "jump", index: 12, startFrame: 0, endFrame: 1500, fps: 20, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 5, options: "" }, { frame: 10, event: 13, options: "" }, { frame: 15, event: 5, options: "" }] },
        { name: "angry1", index: 13, startFrame: 0, endFrame: 1500, fps: 20, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 10, event: 14, options: "" }] },
        { name: "angry2", index: 14, startFrame: 0, endFrame: 2000, fps: 20, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 10, event: 14, options: "" }] },
        { name: "angry3", index: 15, startFrame: 0, endFrame: 2000, fps: 20, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 10, event: 14, options: "" }] },
        { name: "breakwall", index: 16, startFrame: 0, endFrame: 1333, fps: 30, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 15, event: 50, options: "" }] },
        { name: "fall1", index: 17, startFrame: 0, endFrame: 1520, fps: 25, numFrames: 39, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "fall2", index: 18, startFrame: 0, endFrame: 1320, fps: 25, numFrames: 34, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "falldeath", index: 19, startFrame: 0, endFrame: 3913, fps: 23, numFrames: 91, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]
}
