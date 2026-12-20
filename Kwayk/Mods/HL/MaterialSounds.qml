// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import "js/helpers.js" as Helpers

Node {
    id: root

    readonly property var kinds: ({
        concrete: { records: ["player/pl_step1", "player/pl_step2"], volume: 0.9, crowbar: 0.6 },
        metal: { records: ["player/pl_metal1", "player/pl_metal2"], volume: 0.9, crowbar: 0.3 },
        dirt: { records: ["player/pl_dirt1", "player/pl_dirt2", "player/pl_dirt3"], volume: 0.9, crowbar: 0.1 },
        vent: { records: ["player/pl_duct1"], volume: 0.5, crowbar: 0.3 },
        grate: { records: ["player/pl_grate1", "player/pl_grate4"], volume: 0.9, crowbar: 0.5 },
        tile: { records: ["player/pl_tile1", "player/pl_tile2", "player/pl_tile3", "player/pl_tile4"], volume: 0.8,
                crowbar: 0.2 },
        slosh: { records: ["player/pl_slosh1", "player/pl_slosh2", "player/pl_slosh3", "player/pl_slosh4"],
                 volume: 0.9, crowbar: 0 },
        wood: { records: ["debris/wood1", "debris/wood2", "debris/wood3"], volume: 0.9, crowbar: 0.2 },
        glass: { records: ["debris/glass1", "debris/glass2", "debris/glass3"], volume: 0.8, crowbar: 0.2 },
        computer: { records: ["debris/glass1", "debris/glass2", "debris/glass3"], volume: 0.8, crowbar: 0.2 }
    })
    property int next: 0

    Sound {
        id: sound1
        ent: world
        attenuationType: Defs.attnNorm
        length: 1
    }

    Sound {
        id: sound2
        ent: world
        attenuationType: Defs.attnNorm
        length: 1
    }

    Sound {
        id: sound3
        ent: world
        attenuationType: Defs.attnNorm
        length: 1
    }

    Sound {
        id: sound4
        ent: world
        attenuationType: Defs.attnNorm
        length: 1
    }

    function materialAt(hit, direction) {
        if (hit.material)
            return hit.material
        const from = hit.position.minus(direction.times(0.05))
        return physicsSystem.castRay(from, direction.times(0.1), Layers.BP_Lightmap, Layers.Lightmap, []).material
    }

    function kind(material) {
        return kinds[material?.objectName] ?? kinds.concrete
    }

    function play(material, position) {
        const surface = kind(material)
        playRecord(Helpers.randomItem(surface.records), surface.volume, position)
    }

    function bulletHit(position) {
        playRecord(Helpers.randomItem(["weapons/bullet_hit1", "weapons/bullet_hit2"]), 1, position)
    }

    function ric(position) {
        playRecord("weapons/ric" + Math.floor(1 + Math.random() * 5), 1, position)
    }

    function playRecord(record, volume, position) {
        const sound = [sound1, sound2, sound3, sound4][next]
        next = (next + 1) % 4
        sound.stop()
        sound.source = Qt.resolvedUrl("Assets/sounds/" + record + ".wav")
        sound.offset = position.minus(world.position)
        sound.volume = volume
        sound.play()
    }

    function crowbarVolume(material) {
        return kind(material).crowbar
    }
}
