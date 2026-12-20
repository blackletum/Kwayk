// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

import "qrc:/Kwayk/Core/js/math.js" as M
import "../js/helpers.js" as Helpers

Wall {
    id: root

    readonly property int breakTriggerOnly: 1
    readonly property int breakTouch: 2
    readonly property int breakPressure: 4
    readonly property int breakCrowbar: 256

    property int material: 0
    property int spawnobject: 0
    property int explodemagnitude: 0
    property bool floor: false

    readonly property var gibModels: [glassGibs, woodGibs, metalGibs, fleshGibs, cinderGibs, ceilingGibs,
                                      computerGibs, null, rockGibs, null]
    readonly property var gibParts: [7, 3, 13, 4, 9, 4, 15, 0, 3, 0]
    readonly property var painRecords: ({
        [Defs.materialGlass]: ["glass1", "glass2", "glass3"],
        [Defs.materialWood]: ["wood1", "wood2", "wood3"],
        [Defs.materialMetal]: ["metal1", "metal3"],
        [Defs.materialFlesh]: ["flesh1", "flesh2", "flesh3", "flesh5", "flesh6", "flesh7"],
        [Defs.materialCinderBlock]: ["concrete1", "concrete2", "concrete3"],
        [Defs.materialComputer]: ["glass1", "glass2", "glass3"],
        [Defs.materialRocks]: ["concrete1", "concrete2", "concrete3"]
    })
    readonly property var breakRecords: ({
        [Defs.materialGlass]: ["bustglass1", "bustglass2"],
        [Defs.materialWood]: ["bustcrate1", "bustcrate2"],
        [Defs.materialMetal]: ["bustmetal1", "bustmetal2"],
        [Defs.materialFlesh]: ["bustflesh1", "bustflesh2"],
        [Defs.materialCinderBlock]: ["bustconcrete1", "bustconcrete2"],
        [Defs.materialCeilingTile]: ["bustceiling"],
        [Defs.materialComputer]: ["bustmetal1", "bustmetal2"],
        [Defs.materialRocks]: ["bustconcrete1", "bustconcrete2"]
    })
    readonly property var hitRecords: ({
        [Defs.materialGlass]: ["glass1", "glass2", "glass3", "glass4"],
        [Defs.materialWood]: ["wood1", "wood2", "wood3", "wood4"],
        [Defs.materialMetal]: ["metal1", "metal2", "metal3", "metal4", "metal5", "metal6"],
        [Defs.materialFlesh]: ["flesh1", "flesh2", "flesh3", "flesh5", "flesh6", "flesh7"],
        [Defs.materialCinderBlock]: ["concrete1", "concrete2", "concrete3"],
        [Defs.materialComputer]: ["glass1", "glass2", "glass3", "glass4"],
        [Defs.materialRocks]: ["concrete1", "concrete2", "concrete3"]
    })

    readonly property var spawnObjects: [null, battery, healthkit, glockItem, glockclipItem, mp5Item,
                                         mp5clipItem, mp5grenadesItem, shotgunItem, buckshotItem, crossbowItem,
                                         crossbowAmmoItem, pythonItem, pythonAmmoItem, rpgItem, rpgclipItem,
                                         gaussclipItem, handgrenadeItem, tripmineItem, satchelItem, snarkItem,
                                         hornetgunItem]

    navigationSource: floor && body ? Qt.resolvedUrl(body.shape.source, body.shape) : ""

    classname: "func_breakable"

    use: breakUse
    touch: (spawnflags & breakTriggerOnly) ? null : breakableTouch
    takedamage: (spawnflags & breakTriggerOnly) || material === Defs.materialUnbreakableGlass ? damageNo : damageYes
    pain: breakablePain
    die: attacker => root.breakApart()

    Component { id: glassGibs; Assets.Glassgibs {} }
    Component { id: woodGibs; Assets.Woodgibs {} }
    Component { id: metalGibs; Assets.Metalplategibs {} }
    Component { id: fleshGibs; Assets.Fleshgibs {} }
    Component { id: cinderGibs; Assets.Cindergibs {} }
    Component { id: ceilingGibs; Assets.Ceilinggibs {} }
    Component { id: computerGibs; Assets.Computergibs {} }
    Component { id: rockGibs; Assets.Rockgibs {} }

    Component { id: battery; Battery {} }
    Component { id: healthkit; Healthkit {} }
    Component { id: glockItem; GlockItem {} }
    Component { id: glockclipItem; GlockclipItem {} }
    Component { id: mp5Item; Mp5Item {} }
    Component { id: mp5clipItem; Mp5clipItem {} }
    Component { id: mp5grenadesItem; Mp5grenadesItem {} }
    Component { id: shotgunItem; ShotgunItem {} }
    Component { id: buckshotItem; BuckshotItem {} }
    Component { id: crossbowItem; CrossbowItem {} }
    Component { id: crossbowAmmoItem; CrossbowAmmoItem {} }
    Component { id: pythonItem; PythonItem {} }
    Component { id: pythonAmmoItem; PythonAmmoItem {} }
    Component { id: rpgItem; RpgItem {} }
    Component { id: rpgclipItem; RpgclipItem {} }
    Component { id: gaussclipItem; GaussclipItem {} }
    Component { id: handgrenadeItem; HandgrenadeItem {} }
    Component { id: tripmineItem; TripmineItem {} }
    Component { id: satchelItem; SatchelItem {} }
    Component { id: snarkItem; SnarkItem {} }
    Component { id: hornetgunItem; HornetgunItem {} }

    Sound {
        id: painSound
        ent: root
        offset: root.center
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.9
    }

    Sound {
        id: breakSound
        ent: root
        offset: root.center
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.9
    }

    Sound {
        id: sparkSound
        ent: root
        offset: root.center
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
    }

    Shooter {
        id: gibShooter
        movedir: Qt.vector3d(0, 1, 0)
        extent: root.size
        count: Math.min(Math.floor((root.size.x * root.size.y + root.size.y * root.size.z
                                    + root.size.z * root.size.x) / 0.0432), 100)
        speed: 1
        variance: 1
        life: 3
        shot: Debris {
            readonly property bool glass: root.material === Defs.materialGlass

            model: root.gibModels[root.material]
            hitRecords: (root.hitRecords[root.material] ?? []).map(name => root.debrisRecord(name))
            part: Math.floor(Math.random() * root.gibParts[root.material])
            spin: Math.random() < 200 / 256 ? Qt.vector3d(M.crandom(), M.crandom(), M.crandom()).times(256)
                                            : Qt.vector3d(0, 0, 0)
            rendermode: glass ? RenderMode.Texture : RenderMode.Normal
            renderamt: glass ? 128 : 255
        }
    }

    Component.onCompleted: {
        if (material < Defs.materialGlass || material > Defs.materialNone)
            material = Defs.materialWood
    }

    function breakablePain(attacker, damage) {
        let records = painRecords[material] ?? []
        if (material === Defs.materialComputer && Math.random() < 0.5)
            records = painRecords[Defs.materialMetal]
        if (records.length === 0)
            return
        painSound.source = debrisRecord(Helpers.randomItem(records))
        painSound.volume = 0.75 + Math.random() * 0.25
        painSound.play()
        if (material === Defs.materialComputer) {
            particles.sparkEffect(absmin.plus(absmax).times(0.5))
            sparkSound.source = Qt.resolvedUrl("../Assets/sounds/buttons/" + Helpers.randomItem(["spark5", "spark6"]) + ".wav")
            sparkSound.volume = 0.7 + Math.random() * 0.3
            sparkSound.play()
        }
    }

    function debrisRecord(name) {
        return Qt.resolvedUrl("../Assets/sounds/debris/" + name + ".wav")
    }

    function breakUse(other, caller, useType, value) {
        if (material === Defs.materialUnbreakableGlass)
            return

        breakApart()
    }

    function breakableTouch(other) {
        if (other.classname !== "player" || material === Defs.materialUnbreakableGlass)
            return

        if ((spawnflags & breakTouch) && other.velocity.length() >= health) {
            breakApart()
            return
        }

        if ((spawnflags & breakPressure) && other.absmin.y >= absmax.y - 0.02) {
            touch = null
            th.think = breakApart
            th.nextthink = ltime + (delay > 0 ? delay : 0.1)
        }
    }

    function saveGlobal() {
        return { broken: removed, health }
    }

    function restoreGlobal(state, shift) {
        if (state.broken)
            subRemove()
        else
            health = state.health
    }

    function breakApart() {
        if (!solid)
            return

        subRemove()

        const records = breakRecords[material] ?? []
        if (records.length > 0) {
            breakSound.source = debrisRecord(Helpers.randomItem(records))
            breakSound.play()
        }

        spawnDebris()

        activator = null
        useTargets()

        const center = absmin.plus(absmax).times(0.5)
        const object = spawnObjects[spawnobject] ?? null
        if (object)
            object.createObject(world, { position: center })

        if (explodemagnitude > 0) {
            const explosionComponent = world.createComponent(Qt.resolvedUrl("../Env/Explosion.qml"))
            const explosion = explosionComponent.createObject(world, { position: center, magnitude: explodemagnitude })
            explosion.release.connect(explosion.destroy)
            explosion.explosionUse(root, root, useToggle, 0)
        }
    }

    function spawnDebris() {
        if (!gibModels[material])
            return
        gibShooter.position = mapPositionFromScene(absmin.plus(absmax).times(0.5))
        gibShooter.burst()
    }
}
