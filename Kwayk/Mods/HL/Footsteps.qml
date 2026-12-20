// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import "js/contents.js" as Contents
import "js/helpers.js" as Helpers

Node {
    id: root

    property var player: null
    property real nextStep: 0
    property real swimUpFinished: 0
    property bool leftFoot: false

    Sound {
        id: plStep1Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.3
        source: Qt.resolvedUrl("Assets/sounds/player/pl_step1.wav")
    }

    Sound {
        id: plStep2Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.3
        source: Qt.resolvedUrl("Assets/sounds/player/pl_step2.wav")
    }

    Sound {
        id: plStep3Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.3
        source: Qt.resolvedUrl("Assets/sounds/player/pl_step3.wav")
    }

    Sound {
        id: plStep4Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.3
        source: Qt.resolvedUrl("Assets/sounds/player/pl_step4.wav")
    }

    Sound {
        id: plMetal1Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.6
        source: Qt.resolvedUrl("Assets/sounds/player/pl_metal1.wav")
    }

    Sound {
        id: plMetal2Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.6
        source: Qt.resolvedUrl("Assets/sounds/player/pl_metal2.wav")
    }

    Sound {
        id: plMetal3Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.7
        source: Qt.resolvedUrl("Assets/sounds/player/pl_metal3.wav")
    }

    Sound {
        id: plMetal4Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.6
        source: Qt.resolvedUrl("Assets/sounds/player/pl_metal4.wav")
    }

    Sound {
        id: plGrate1Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.9
        source: Qt.resolvedUrl("Assets/sounds/player/pl_grate1.wav")
    }

    Sound {
        id: plGrate2Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.9
        source: Qt.resolvedUrl("Assets/sounds/player/pl_grate2.wav")
    }

    Sound {
        id: plGrate3Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.9
        source: Qt.resolvedUrl("Assets/sounds/player/pl_grate3.wav")
    }

    Sound {
        id: plGrate4Sound
        ent: root.player
        channel: Defs.chanBody
        length: 1
        source: Qt.resolvedUrl("Assets/sounds/player/pl_grate4.wav")
    }

    Sound {
        id: plDuct1Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.9
        source: Qt.resolvedUrl("Assets/sounds/player/pl_duct1.wav")
    }

    Sound {
        id: plDuct2Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.9
        source: Qt.resolvedUrl("Assets/sounds/player/pl_duct2.wav")
    }

    Sound {
        id: plDuct3Sound
        ent: root.player
        channel: Defs.chanBody
        length: 1
        source: Qt.resolvedUrl("Assets/sounds/player/pl_duct3.wav")
    }

    Sound {
        id: plDuct4Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.9
        source: Qt.resolvedUrl("Assets/sounds/player/pl_duct4.wav")
    }

    Sound {
        id: plTile1Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.3
        source: Qt.resolvedUrl("Assets/sounds/player/pl_tile1.wav")
    }

    Sound {
        id: plTile2Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.3
        source: Qt.resolvedUrl("Assets/sounds/player/pl_tile2.wav")
    }

    Sound {
        id: plTile3Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.3
        source: Qt.resolvedUrl("Assets/sounds/player/pl_tile3.wav")
    }

    Sound {
        id: plTile4Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.3
        source: Qt.resolvedUrl("Assets/sounds/player/pl_tile4.wav")
    }

    Sound {
        id: plTile5Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.4
        source: Qt.resolvedUrl("Assets/sounds/player/pl_tile5.wav")
    }

    Sound {
        id: plLadder1Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.4
        source: Qt.resolvedUrl("Assets/sounds/player/pl_ladder1.wav")
    }

    Sound {
        id: plLadder2Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.4
        source: Qt.resolvedUrl("Assets/sounds/player/pl_ladder2.wav")
    }

    Sound {
        id: plLadder3Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.5
        source: Qt.resolvedUrl("Assets/sounds/player/pl_ladder3.wav")
    }

    Sound {
        id: plLadder4Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.5
        source: Qt.resolvedUrl("Assets/sounds/player/pl_ladder4.wav")
    }

    Sound {
        id: plSlosh1Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.9
        source: Qt.resolvedUrl("Assets/sounds/player/pl_slosh1.wav")
    }

    Sound {
        id: plSlosh2Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.9
        source: Qt.resolvedUrl("Assets/sounds/player/pl_slosh2.wav")
    }

    Sound {
        id: plSlosh3Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.9
        source: Qt.resolvedUrl("Assets/sounds/player/pl_slosh3.wav")
    }

    Sound {
        id: plSlosh4Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.7
        source: Qt.resolvedUrl("Assets/sounds/player/pl_slosh4.wav")
    }

    Sound {
        id: plWade1Sound
        ent: root.player
        channel: Defs.chanBody
        length: 1.3
        source: Qt.resolvedUrl("Assets/sounds/player/pl_wade1.wav")
    }

    Sound {
        id: plWade2Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.9
        source: Qt.resolvedUrl("Assets/sounds/player/pl_wade2.wav")
    }

    Sound {
        id: plWade3Sound
        ent: root.player
        channel: Defs.chanBody
        length: 1.2
        source: Qt.resolvedUrl("Assets/sounds/player/pl_wade3.wav")
    }

    Sound {
        id: plWade4Sound
        ent: root.player
        channel: Defs.chanBody
        length: 1.2
        source: Qt.resolvedUrl("Assets/sounds/player/pl_wade4.wav")
    }

    Sound {
        id: plDirt1Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.4
        source: Qt.resolvedUrl("Assets/sounds/player/pl_dirt1.wav")
    }

    Sound {
        id: plDirt2Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.3
        source: Qt.resolvedUrl("Assets/sounds/player/pl_dirt2.wav")
    }

    Sound {
        id: plDirt3Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.4
        source: Qt.resolvedUrl("Assets/sounds/player/pl_dirt3.wav")
    }

    Sound {
        id: plDirt4Sound
        ent: root.player
        channel: Defs.chanBody
        length: 0.5
        source: Qt.resolvedUrl("Assets/sounds/player/pl_dirt4.wav")
    }

    function update() {
        const onLadder = player.ladder.ent
        const velocity = player.velocity
        const speed = onLadder ? velocity.length() : Qt.vector3d(velocity.x, 0, velocity.z).length()
        if (!(player.health > 0) || (!player.onGround && !onLadder) || !(speed > 0)) {
            nextStep = 0
            return
        }
        if (time < nextStep)
            return

        const quiet = player.ducked ? 0.35 : 1
        const slower = player.ducked ? 0.1 : 0
        if (onLadder) {
            foot([plLadder1Sound, plLadder2Sound, plLadder3Sound, plLadder4Sound], 0.35 * quiet)
            nextStep = time + 0.45 + slower
            return
        }

        const knees = player.mins.y + (player.ducked ? 0.07 : 0.15)
        if (Contents.pointContents(player.position.plus(Qt.vector3d(0, knees, 0))).inWater) {
            foot([plWade1Sound, plWade2Sound, plWade3Sound, plWade4Sound], 0.65 * quiet)
            nextStep = time + 0.6 + slower
            return
        }

        const running = speed >= (player.ducked ? 0.8 : 2.1)
        const ground = floor()
        const vent = ground === Materials.vent
        let walk = 0.2
        let run = 0.5
        if (vent) {
            walk = 0.4
            run = 0.7
        } else if (ground === Materials.dirt) {
            walk = 0.25
            run = 0.55
        }
        step((running ? run : walk) * quiet)
        nextStep = time + (running ? 0.3 : 0.4) + slower
    }

    function foot(sounds, loudness) {
        const sound = leftFoot ? Helpers.randomItem([sounds[1], sounds[3]]) : Helpers.randomItem([sounds[0], sounds[2]])
        leftFoot = !leftFoot
        sound.volume = loudness
        sound.play()
    }

    function floor() {
        if (player.waterlevel > 0)
            return Materials.slosh

        const feet = player.position.plus(Qt.vector3d(0, player.mins.y + 0.05, 0))
        const drawn = physicsSystem.castRay(feet, Qt.vector3d(0, -0.15, 0), Layers.BP_Lightmap, Layers.Lightmap, [])
        return player.body?.getGroundMaterial() ?? drawn.material
    }

    function step(loudness) {
        const ground = floor()

        if (ground === Materials.metal) {
            foot([plMetal1Sound, plMetal2Sound, plMetal3Sound, plMetal4Sound], loudness)
        } else if (ground === Materials.dirt) {
            foot([plDirt1Sound, plDirt2Sound, plDirt3Sound, plDirt4Sound], loudness)
        } else if (ground === Materials.grate) {
            foot([plGrate1Sound, plGrate2Sound, plGrate3Sound, plGrate4Sound], loudness)
        } else if (ground === Materials.vent) {
            foot([plDuct1Sound, plDuct2Sound, plDuct3Sound, plDuct4Sound], loudness)
        } else if (ground === Materials.slosh) {
            foot([plSlosh1Sound, plSlosh2Sound, plSlosh3Sound, plSlosh4Sound], loudness)
        } else if (ground === Materials.tile && Math.random() < 0.2) {
            leftFoot = !leftFoot
            plTile5Sound.volume = loudness
            plTile5Sound.play()
        } else if (ground === Materials.tile) {
            foot([plTile1Sound, plTile2Sound, plTile3Sound, plTile4Sound], loudness)
        } else {
            foot([plStep1Sound, plStep2Sound, plStep3Sound, plStep4Sound], loudness)
        }
    }

    function wade(loudness) {
        const sound = Helpers.randomItem([plWade1Sound, plWade2Sound, plWade3Sound, plWade4Sound])
        sound.volume = loudness
        sound.play()
    }

    function swimUp() {
        if (time < swimUpFinished)
            return
        swimUpFinished = time + 1
        wade(1)
    }
}
