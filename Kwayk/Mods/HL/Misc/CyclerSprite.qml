// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Sprite {
    id: root

    classname: "cycler_sprite"

    caps: capPress
    on: true

    mins: Qt.vector3d(-0.16, -0.16, -0.16)
    maxs: Qt.vector3d(0.16, 0.16, 0.16)

    body: hull

    use: cyclerSpriteUse

    Body {
        id: hull
        userData: world

        shape: BoxShape {
            extents: root.size
        }

        position: root.center

        objectLayer: Layers.Solid
        motionType: Body.Static
    }

    function cyclerSpriteUse(activator, caller, useType, value) {
        console.log("Sprite:", source)

        if (framerate <= 0)
            return

        if (running) {
            spriteModel.currentFrame = Math.floor((time - spriteModel.animationStartTime) * framerate) % Math.max(1, frameCount)
            running = false
            return
        }

        running = true
        spriteModel.animationStartTime = time - spriteModel.currentFrame / framerate
    }
}
