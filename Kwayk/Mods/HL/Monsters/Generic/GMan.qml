// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

WalkingMonster {
    classname: "monster_gman"
    modelComponent: Assets.Gman {}
    health: 100
    view_ofs: Qt.vector3d(0, 0.5, 0)
    saySentence: phrase => say(phrase)

    Talk {
        id: talk
    }

    LookAt {
        id: look
    }

    function say(phrase) {
        startAction(talk, { duration: phrase.duration, voice: phrase.voice })
        if (phrase.listener)
            startAction(look, { target: phrase.listener, duration: phrase.duration })
    }

    controllers: [
        { bone: "head", type: 0x0008, axis: Qt.vector3d(1, 0, 0), index: 0, start: -60, end: 60 },
        { bone: "mouth", type: 0x0008, axis: Qt.vector3d(1, 0, 0), index: 4, start: 0, end: 30 }
    ]

    sequences: [
        { name: "idle01", index: 0, startFrame: 0, endFrame: 3692, fps: 13, numFrames: 49, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 40 },
        { name: "idlebrush", index: 1, startFrame: 0, endFrame: 3611, fps: 18, numFrames: 66, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 4 },
        { name: "idlelook", index: 2, startFrame: 0, endFrame: 2857, fps: 14, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "idle02", index: 3, startFrame: 0, endFrame: 3429, fps: 14, numFrames: 49, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 35 },
        { name: "open", index: 4, startFrame: 0, endFrame: 2273, fps: 22, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "stand", index: 5, startFrame: 0, endFrame: 2500, fps: 20, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 14 },
        { name: "walk", index: 6, startFrame: 0, endFrame: 909, fps: 22, numFrames: 21, linearMovement: Qt.vector3d(70.21, 0, 0), loop: true, activity: 3, actWeight: 1, events: [{ frame: 3, event: 1004, options: "common/npc_step1.wav" }, { frame: 13, event: 1004, options: "common/npc_step3.wav" }] },
        { name: "yes", index: 7, startFrame: 0, endFrame: 563, fps: 16, numFrames: 10, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "no", index: 8, startFrame: 0, endFrame: 643, fps: 14, numFrames: 10, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "bigno", index: 9, startFrame: 0, endFrame: 3333, fps: 18, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "bigyes", index: 10, startFrame: 0, endFrame: 3333, fps: 18, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "listen", index: 11, startFrame: 0, endFrame: 4286, fps: 14, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "lookdown", index: 12, startFrame: 0, endFrame: 1857, fps: 14, numFrames: 27, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "lookdown2", index: 13, startFrame: 0, endFrame: 2500, fps: 14, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 }
    ]
}
