// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import "js/contents.js" as Contents

Node {
    id: root

    property var player: null
    property int type: 0
    property bool under: false
    property real checkFinished: 0
    readonly property int heard: under ? 14 : type
    property int current: 0
    property real level: 0

    readonly property var types: [
        null,                                           // 0 off
        { tail: 0.3 },                                  // 1 normal
        { tail: 0.4, brightness: 0.5 },                 // 2 metal, small
        { tail: 0.7, brightness: 0.5 },                 // 3 metal, medium
        { tail: 1.3, brightness: 0.5 },                 // 4 metal, large
        { tail: 1.8, brightness: -0.5 },                // 5 pipe, small
        { tail: 2.3, brightness: -0.5 },                // 6 pipe, medium
        { tail: 3.5, brightness: -0.5 },                // 7 pipe, large
        { tail: 1.7, brightness: -0.5 },                // 8 chamber, small
        { tail: 2.8, brightness: -0.5 },                // 9 chamber, medium
        { tail: 5.8, brightness: -0.5 },                // 10 chamber, large
        { tail: 0.8, brightness: 0.5 },                 // 11 bright, small
        { tail: 1.3, brightness: 0.5 },                 // 12 bright, medium
        { tail: 2, brightness: 0.5 },                   // 13 bright, large
        null,                                           // 14 water: under it, all is muffled
        null,                                           // 15 water and echo
        null,                                           // 16 water and far echo
        { tail: 1.3, brightness: -0.5 },                // 17 concrete, small
        { tail: 3.4, brightness: -0.5 },                // 18 concrete, medium
        { tail: 6.7, brightness: -0.5 },                // 19 concrete, large
        null,                                           // 20 outside, small
        null,                                           // 21 outside, medium
        null,                                           // 22 outside, large
        { tail: 2.8, brightness: -0.5 },                // 23 cavern, small
        { tail: 3.9, brightness: -0.5 },                // 24 cavern, medium
        { tail: 5, brightness: -0.5 },                  // 25 cavern, large
        { tail: 0.6, brightness: 0.5 },                 // 26 weird
        { tail: 2.5, brightness: 0.5 },                 // 27 weird, ringing
        { tail: 8, brightness: 0.5 }                    // 28 weird, humming
    ]

    onUnderChanged: SoundPool.occlusionIntensity = under ? 1.5 : 0

    function update() {
        fade()
        if (time < checkFinished)
            return
        checkFinished = time + 0.25

        const eyes = player.position.plus(player.view_ofs)
        under = player.waterlevel === 3
        const point = nearest(eyes)
        if (point)
            type = point.roomtype
    }

    function fade() {
        const step = frameTime / 0.25
        if (current !== heard) {
            level = Math.max(level - step, 0)
            if (level === 0)
                current = heard
        } else {
            level = Math.min(level + step, 1)
        }

        if (!audioRoom)
            return
        const row = types[current] ?? null
        if (!row) {
            audioRoom.reverbGain = 0
            return
        }
        audioRoom.reverbGain = level
        // 200 m cube: 6.5 s
        audioRoom.reverbTime = row.tail / 6.5
        audioRoom.reverbBrightness = row.brightness ?? 0
    }

    function nearest(eyes) {
        const eyesInWater = Contents.pointContents(eyes).inWater
        let found = null
        let foundDistance = Infinity
        for (const point of world.find("classname", "env_sound")) {
            const delta = eyes.minus(point.position)
            const distance = delta.length()
            if (distance > point.radius || distance >= foundDistance)
                continue
            if (Contents.pointContents(point.position).inWater !== eyesInWater)
                continue
            if (physicsSystem.castRay(point.position, delta, Layers.World, []).fraction < 1)
                continue
            found = point
            foundDistance = distance
        }
        return found
    }
}
