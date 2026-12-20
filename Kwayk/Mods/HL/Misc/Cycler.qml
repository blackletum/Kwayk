// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    property alias modelComponent: modelLoader.sourceComponent
    property alias sequences: animator.sequences
    property int sequence: 0
    property real frame: 0
    property real animationSpeed: 1

    classname: "cycler"

    Loader3D {
        id: modelLoader
        onLoaded: {
            root.bindRenderMode()
            root.startAnimation()
        }
    }

    StudioAnimator {
        id: animator
        model: modelLoader.item
        running: root.visible
        loop: true
    }

    function bindRenderMode() {
        for (const obj of modelLoader.item.data) {
            if (!(obj instanceof StudioMaterial))
                continue
            obj.renderMode = Qt.binding(function() { return root.rendermode })
            obj.alphaFactor = Qt.binding(function() { return root.renderamt / 255 })
        }
    }

    function startAnimation() {
        const playing = !sequence && !frame
        animator.sequence = sequence
        animator.frame = playing ? Math.random() * 256 : frame
        animator.animTime = time
        animator.frameRate = playing ? animationSpeed : 0
        animator.play(sequence)
    }
}
