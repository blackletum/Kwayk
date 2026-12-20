// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

GenericMonster {
    id: root

    readonly property int fxHologram: 16

    property real flicker: 0

    mins: Qt.vector3d(-0.16, -0.36, -0.16)
    maxs: Qt.vector3d(0.16, 0.36, 0.16)

    modelComponent: Assets.Holo {
        id: projection

        Component.onCompleted: {
            for (const material of projection.data) {
                if (material instanceof StudioMaterial) {
                    material.alpha = Qt.binding(() => material.renderMode === RenderMode.Normal ? 1
                        : Math.max(0, Math.min(1, material.alphaFactor + root.flicker / 255)))
                }
            }
        }
    }

    saySentence: phrase => startAction(talk, { duration: phrase.duration, voice: phrase.voice })

    moveTo {
        walk: "walk"
        run: "walk"
        walkYawSpeed: 36000
        runYawSpeed: 36000
        standYawSpeed: 36000
    }

    FrameAnimation {
        running: root.visible && !root.asleep && root.modelItem && root.renderfx === root.fxHologram
        onTriggered: root.updateFlicker()
        onRunningChanged: {
            if (!running)
                root.resetFlicker()
        }
    }

    Talk {
        id: talk
    }

    function goTo(params) {
        startAction(moveTo, params)
        return moveTo
    }

    function updateFlicker() {
        flicker = Math.floor(Math.random() * 64) - 32
        const chance = Math.random()
        const stretch = chance < 0.02 ? 1 + Math.random() * 0.48 : 1
        modelItem.scale = Math.random() < 0.5 ? Qt.vector3d(stretch, 1, 1) : Qt.vector3d(1, 1, stretch)

        const shift = chance >= 0.02 && chance < 0.04 ? (Math.random() * 2 - 1) * 0.1 : 0
        const axis = Math.floor(Math.random() * 3)
        modelItem.position = Qt.vector3d(axis === 0 ? shift : 0, axis === 1 ? shift : 0, axis === 2 ? shift : 0)
    }

    function resetFlicker() {
        flicker = 0
        if (modelItem) {
            modelItem.position = Qt.vector3d(0, 0, 0)
            modelItem.scale = Qt.vector3d(1, 1, 1)
        }
    }

    controllers: [
        { bone: "mouth", type: 0x0020, axis: Qt.vector3d(0, 0, 1), index: 4, start: 0, end: 16 }
    ]

    sequences: [
        { name: "walk", index: 0, startFrame: 0, endFrame: 923, fps: 26, numFrames: 25, linearMovement: Qt.vector3d(68.8654022216797, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "longjump", index: 1, startFrame: 0, endFrame: 1600, fps: 30, numFrames: 49, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "troom_talkidle", index: 2, startFrame: 0, endFrame: 4286, fps: 14, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "troom_quadjump", index: 3, startFrame: 0, endFrame: 5119, fps: 42, numFrames: 216, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1001, options: "" }] },
        { name: "troom_intro", index: 4, startFrame: 0, endFrame: 11000, fps: 20, numFrames: 221, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holointro.wav" }] },
        { name: "quadtalk", index: 5, startFrame: 0, endFrame: 4286, fps: 14, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn2.wav" }] },
        { name: "troom_talkidle2", index: 6, startFrame: 0, endFrame: 4286, fps: 14, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "cjump_hole", index: 7, startFrame: 0, endFrame: 1833, fps: 18, numFrames: 34, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1001, options: "" }] },
        { name: "scharge", index: 8, startFrame: 0, endFrame: 8571, fps: 14, numFrames: 121, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn1.wav" }] },
        { name: "crouch_hole", index: 9, startFrame: 0, endFrame: 4286, fps: 14, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn3.wav" }] },
        { name: "jump_module", index: 10, startFrame: 0, endFrame: 8571, fps: 14, numFrames: 121, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn4.wav" }] },
        { name: "longjumptalk", index: 11, startFrame: 0, endFrame: 4286, fps: 14, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn5.wav" }] },
        { name: "healthkit", index: 12, startFrame: 0, endFrame: 8571, fps: 14, numFrames: 121, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn6.wav" }] },
        { name: "completed", index: 13, startFrame: 0, endFrame: 4286, fps: 14, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn7.wav" }] },
        { name: "target", index: 14, startFrame: 0, endFrame: 4286, fps: 14, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn16.wav" }] },
        { name: "kickup", index: 15, startFrame: 0, endFrame: 2542, fps: 24, numFrames: 62, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "treadwater", index: 16, startFrame: 0, endFrame: 2786, fps: 14, numFrames: 40, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn14.wav" }] },
        { name: "dive", index: 17, startFrame: 0, endFrame: 2200, fps: 30, numFrames: 67, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "divetalk", index: 18, startFrame: 0, endFrame: 4286, fps: 14, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn13.wav" }] },
        { name: "aqua_exit", index: 19, startFrame: 0, endFrame: 4286, fps: 14, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn15.wav" }] },
        { name: "divetalk2", index: 20, startFrame: 0, endFrame: 4286, fps: 14, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn13.wav" }] },
        { name: "train", index: 21, startFrame: 0, endFrame: 4286, fps: 14, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn12.wav" }] },
        { name: "crate", index: 22, startFrame: 0, endFrame: 4286, fps: 14, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn10.wav" }] },
        { name: "pull_box", index: 23, startFrame: 0, endFrame: 4286, fps: 14, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn10a.wav" }] },
        { name: "crate_exit", index: 24, startFrame: 0, endFrame: 4286, fps: 14, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn11.wav" }] },
        { name: "bust_wall", index: 25, startFrame: 0, endFrame: 3750, fps: 16, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn9.wav" }] },
        { name: "ladder", index: 26, startFrame: 0, endFrame: 4063, fps: 16, numFrames: 66, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 1, event: 1008, options: "*holo/holostn8.wav" }] }
    ]
}
