// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Monster {
    id: root

    property bool seated: false
    readonly property alias ragdoll: ragdoll
    readonly property alias friendly: friendly

    classname: "monster_sitting_scientist"
    side: "civilians"
    modelComponent: Assets.Scientist {}
    health: 1
    takedamage: damageYes
    view_ofs: Qt.vector3d(0, 0.6, 0)
    // settles once: a moving capsule is pushed out by the chair
    movetype: "none"
    posed: true

    canSaySentence: phrase => friendly.canSaySentence(phrase)
    saySentence: phrase => friendly.saySentence(phrase)

    Connections {
        target: world
        enabled: !root.seated && !root.posed

        function onPhysics() {
            root.sitDown()
        }
    }

    Connections {
        target: root
        enabled: !root.posed

        function onSequenceFinished(name) {
            root.sit()
        }
    }

    Sight {
        id: sight
        range: 20
        fov: 135
    }

    Talk {
        id: talk
    }

    LookAt {
        id: look
    }

    Friendly {
        id: friendly
        senses: [sight]
        actions: [talk, look]
        greetingRecords: (root.spawnflags & friendly.friendlyBeforeDisaster) ? [
            { record: "scientist/hellofreeman.wav", length: 3.5 },
            { record: "scientist/greetings2.wav", length: 2.1 },
            { record: "scientist/goodtoseeyou.wav", length: 3.2 },
            { record: "scientist/greetings.wav", length: 2.3 },
            { record: "scientist/hello.wav", length: 2.5 },
            { record: "scientist/hellothere.wav", length: 0.8 },
            { record: "scientist/freeman.wav", length: 0.5 }
        ] : [
            { record: "scientist/hellothere.wav", length: 0.8 },
            { record: "scientist/freemanalive.wav", length: 3.6 },
            { record: "scientist/afellowsci.wav", length: 1.4 },
            { record: "scientist/greetings2.wav", length: 2.1 },
            { record: "scientist/hello.wav", length: 2.5 },
            { record: "scientist/goodtoseeyou.wav", length: 3.2 },
            { record: "scientist/newhevsuit.wav", length: 4.4 },
            { record: "scientist/hellofromlab.wav", length: 4.4 },
            { record: "scientist/inmesstoo.wav", length: 3.7 }
        ]
        greetingState: () => root.script || root.posed ? "" : "sit"
        greet: (target, duration) => root.lookAside(target)
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: ScientistRagdoll {}
        onStarted: {
            root.posed = false
            const first = ["sitlookleft", "sitlookright", "sitscared", "sitting2", "sitting3"]
            root.animate(first[Math.floor(Math.random() * first.length)])
        }
    }

    Component.onCompleted: {
        if (modelBody < 0)
            modelBody = Math.floor(Math.random() * 4)
        modelSkin = modelBody === 2 ? 1 : 0
    }

    function sit() {
        const pick = Math.random()
        if (pick < 0.6) {
            animate("sitting3")
            idealHeadYaw = (Math.floor(Math.random() * 9) - 4) * 10
            return
        }

        animate(pick < 0.8 ? "sitting2" : "sitscared")
        idealHeadYaw = 0
    }

    function sitDown() {
        seated = true
        const hit = physicsSystem.castRay(position, Qt.vector3d(0, -2.56, 0), Layers.World, [body])
        if (hit.fraction >= 1)
            return
        teleport(Qt.vector3d(position.x, hit.position.y + 0.18, position.z))
    }

    function stand() {
    }

    function lookAside(target) {
        const delta = target.position.minus(position)
        const side = delta.dotProduct(right)
        animate(side > 0 ? "sitlookright" : "sitlookleft")
        idealHeadYaw = 0
    }

    bodyParts: [
        { name: "studio", models: ["studio_0"] },
        { name: "heads", models: ["heads_0", "heads_1", "heads_2", "heads_3"] },
        { name: "needle", models: ["", "needle_1"] }
    ]

    skins: [
        [{ from: "Sci2_Hand1.png", to: "Sci2_Hand(Black)1.png" }, { from: "Sci2_Knuckles.png", to: "Sci2_Knuckles(Blk).png" }]
    ]

    controllers: [
        { bone: "head", type: 0x0008, axis: Qt.vector3d(1, 0, 0), index: 0, start: -60, end: 60 },
        { bone: "mouth", type: 0x0020, axis: Qt.vector3d(0, 0, 1), index: 4, start: 0, end: 20 }
    ]

    sequences: [
        { name: "sitlookleft", index: 71, startFrame: 0, endFrame: 3000, fps: 10, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "sitlookright", index: 72, startFrame: 0, endFrame: 2000, fps: 10, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "sitscared", index: 73, startFrame: 0, endFrame: 6400, fps: 25, numFrames: 161, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "sitting2", index: 74, startFrame: 0, endFrame: 5000, fps: 20, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "sitting3", index: 75, startFrame: 0, endFrame: 8000, fps: 15, numFrames: 121, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]
}
