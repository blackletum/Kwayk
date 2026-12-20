// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

SpriteModel {
    id: root

    property real shownTime: -1

    visible: shownTime === time
    renderMode: RenderMode.Add

    function show(pos, options) {
        const sprite = options % 10
        let scale = Math.floor(options / 10) * 0.1
        if (scale === 0)
            scale = 0.5

        source = Qt.resolvedUrl(`../Assets/sprites/muzzleflash${sprite + 1}.png`)
        frameCount = [2, 2, 1][sprite]
        currentFrame = Math.floor(Math.random() * frameCount)
        roll = sprite === 0 ? Math.random() * 20 : Math.random() * 360
        width = 0.64 * scale
        height = 0.64 * scale

        position = pos
        shownTime = time
    }
}
