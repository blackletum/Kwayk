// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

GenericMonster {
    modelComponent: Assets.Loader {}

    eventBodySoundOffset: {
        if (sequences[sequence]?.name !== "rampwalk" || !modelItem?.motionRoot)
            return Qt.vector3d(0, 0, 0)
        return modelItem.motionRoot.scenePosition.minus(scenePosition)
    }

    moveTo {
        walk: "boxwalk"
        walkYawSpeed: 90
        standYawSpeed: 90
    }

    function goTo(params) {
        startAction(moveTo, params)
        return moveTo
    }

    sequences: [
        { name: "idle", index: 0, startFrame: 0, endFrame: 2000, fps: 30, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 10 },
        { name: "boxwalk", index: 1, startFrame: 0, endFrame: 2000, fps: 24, numFrames: 49, linearMovement: Qt.vector3d(140, 0, 0), loop: true, activity: 3, actWeight: 10, events: [
            { frame: 1, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 18, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 25, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 42, event: 1004, options: "ambience/loader_step1.wav" }
        ] },
        { name: "run2", index: 2, startFrame: 0, endFrame: 800, fps: 45, numFrames: 37, linearMovement: Qt.vector3d(435.84, 0, 0), loop: true, activity: 4, actWeight: 1 },
        { name: "heroidle", index: 3, startFrame: 0, endFrame: 2667, fps: 15, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "freeze", index: 4, startFrame: 0, endFrame: 2667, fps: 15, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "herodie", index: 5, startFrame: 0, endFrame: 3333, fps: 30, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "rampwalk", index: 6, startFrame: 0, endFrame: 33333, fps: 15, numFrames: 501, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [
            { frame: 3, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 12, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 15, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 24, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 27, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 36, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 39, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 48, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 51, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 62, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 65, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 74, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 77, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 88, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 91, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 100, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 103, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 112, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 115, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 126, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 129, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 139, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 142, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 152, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 155, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 174, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 177, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 185, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 188, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 197, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 200, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 211, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 214, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 225, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 228, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 239, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 242, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 257, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 260, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 272, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 275, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 289, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 292, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 305, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 308, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 319, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 322, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 339, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 342, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 354, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 357, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 371, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 374, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 388, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 391, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 406, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 409, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 421, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 424, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 437, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 441, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 456, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 459, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 474, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 477, event: 1004, options: "ambience/loader_hydra1.wav" },
            { frame: 500, event: 1004, options: "ambience/loader_step1.wav" },
            { frame: 500, event: 1000, options: "" }
        ] }
    ]
}
