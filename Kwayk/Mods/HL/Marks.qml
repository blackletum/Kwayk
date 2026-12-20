// Adapted from Xash3D FWGS, original code Copyright (C) 2010 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Node {
    readonly property var bulletSources: [
        Qt.resolvedUrl("Assets/decals/_shot1.png"),
        Qt.resolvedUrl("Assets/decals/_shot2.png"),
        Qt.resolvedUrl("Assets/decals/_shot3.png"),
        Qt.resolvedUrl("Assets/decals/_shot4.png"),
        Qt.resolvedUrl("Assets/decals/_shot5.png")
    ]

    readonly property var glassSources: [
        Qt.resolvedUrl("Assets/decals/_break1.png"),
        Qt.resolvedUrl("Assets/decals/_break2.png"),
        Qt.resolvedUrl("Assets/decals/_break3.png")
    ]

    readonly property var bulletproofSources: [
        Qt.resolvedUrl("Assets/decals/_bproof1.png")
    ]

    readonly property var scorchSources: [
        Qt.resolvedUrl("Assets/decals/_scorch1.png"),
        Qt.resolvedUrl("Assets/decals/_scorch2.png")
    ]

    readonly property var smallScorchSources: [
        Qt.resolvedUrl("Assets/decals/_smscorch1.png"),
        Qt.resolvedUrl("Assets/decals/_smscorch2.png"),
        Qt.resolvedUrl("Assets/decals/_smscorch3.png")
    ]

    readonly property var bloodSources: [
        Qt.resolvedUrl("Assets/decals/_blood1.png"),
        Qt.resolvedUrl("Assets/decals/_blood2.png"),
        Qt.resolvedUrl("Assets/decals/_blood3.png"),
        Qt.resolvedUrl("Assets/decals/_blood4.png"),
        Qt.resolvedUrl("Assets/decals/_blood5.png"),
        Qt.resolvedUrl("Assets/decals/_blood6.png")
    ]

    readonly property var yellowBloodSources: [
        Qt.resolvedUrl("Assets/decals/_yblood1.png"),
        Qt.resolvedUrl("Assets/decals/_yblood2.png"),
        Qt.resolvedUrl("Assets/decals/_yblood3.png"),
        Qt.resolvedUrl("Assets/decals/_yblood4.png"),
        Qt.resolvedUrl("Assets/decals/_yblood5.png"),
        Qt.resolvedUrl("Assets/decals/_yblood6.png")
    ]

    readonly property var spitSources: [
        Qt.resolvedUrl("Assets/decals/_spit1.png"),
        Qt.resolvedUrl("Assets/decals/_spit2.png")
    ]

    readonly property var bloodSizes: [0.48, 0.48, 0.48, 0.48, 0.64, 0.48]
    readonly property var yellowBloodSizes: [0.48, 0.32, 0.32, 0.32, 0.32, 0.16]
    readonly property var sets: [bulletMarks, explosionMarks, bloodMarks, paintedMarks]
    property var hits: []

    Decals {
        id: bulletMarks
        rotationVariation: Qt.vector3d(0, 0, 180)
        lifeSpan: 25000
        lifeSpanVariation: 5000
        onDecalRemoved: model => removeHit(model)
    }

    Decals {
        id: explosionMarks
        lifeSpan: 25000
        lifeSpanVariation: 5000
        onDecalRemoved: model => removeHit(model)
    }

    Decals {
        id: bloodMarks
        rotationVariation: Qt.vector3d(0, 0, 180)
        lifeSpan: 25000
        lifeSpanVariation: 5000
        onDecalRemoved: model => removeHit(model)
    }

    Decals {
        id: paintedMarks
        onDecalRemoved: model => removeHit(model)
    }

    Decals {
        id: waterMarks
        source: bulletproofSources[0]
        rotationVariation: Qt.vector3d(0, 0, 180)
        lifeSpan: 100
        fadeDuration: 900
        startScale: 0.25
        objectLayer: Layers.Water
    }

    function saveState() {
        const marks = []
        for (const hit of hits) {
            const decals = sets[hit.set].decals
            const model = hit.models.find(next => decals.includes(next))
            if (!model)
                continue
            marks.push({
                id: hit.id,
                set: hit.set,
                source: model.source.toString(),
                org: model.scenePosition.times(1),
                rotation: model.sceneRotation.toEulerAngles(),
                dimensions: model.dimensions.times(1),
                fadeDelay: model.fadeStartTime - main.time,
                deathDelay: model.deathTime - main.time
            })
        }
        return marks
    }

    function restore(marks, shift) {
        world.callLater(() => {
            for (const mark of marks) {
                if (hits.some(hit => hit.id === mark.id))
                    continue
                const set = sets[mark.set]
                if (set.lifeSpan > 0 && mark.deathDelay !== undefined && mark.deathDelay <= 0)
                    continue
                set.source = mark.source
                const models = set.place(mark.org.plus(shift), mark.rotation, mark.dimensions, set.lifeSpan, [])
                if (set.lifeSpan > 0 && mark.deathDelay !== undefined) {
                    for (const model of models) {
                        model.fadeStartTime = main.time + mark.fadeDelay
                        model.deathTime = main.time + mark.deathDelay
                        const fadeProgress = Math.max(0, -mark.fadeDelay) / (model.fadeDuration / 1000)
                        model.alpha = model.initialAlpha * (1 - Math.min(1, fadeProgress))
                    }
                }
                addHit(set, models, mark.id)
            }
        })
    }

    function addHit(set, models, id) {
        if (models.length > 0)
            hits = hits.concat([{ id, set: sets.indexOf(set), models }])
    }

    function removeHit(model) {
        for (const hit of hits) {
            const index = hit.models.indexOf(model)
            if (index < 0)
                continue
            hit.models.splice(index, 1)
            if (hit.models.length === 0)
                hits = hits.filter(next => next !== hit)
            return
        }
    }

    function spawn(decals, sources, org, normal, size) {
        spawnSource(decals, sources[Math.floor(Math.random() * sources.length)], org, normal, size)
    }

    function spawnSource(decals, source, org, normal, size) {
        decals.source = source
        let orientation = Quaternion.lookAt(Qt.vector3d(0, 0, 0), normal)
        if (decals === paintedMarks)
            orientation = paintedOrientation(org, normal, orientation)
        const models = decals.spawn(org, orientation.toEulerAngles(), size, [])
        const id = Math.random().toString(36).slice(2)
        addHit(decals, models, id)
    }

    function spawnPainted(source, org, normal, size) {
        spawnSource(paintedMarks, source, org, normal, size)
    }

    // Adapted from xash3d-fwgs (GPLv3): ref/gl/gl_decals.c, orient map decals by the surface texture axes.
    function paintedOrientation(org, normal, orientation) {
        const step = 0.05
        const offset = normal.times(step)
        const hit = physicsSystem.castRay(org.plus(offset), offset.times(-2), Layers.BP_Lightmap, Layers.Lightmap, [])
        if (!hit.body || hit.normal.dotProduct(normal) < 0.98)
            return orientation

        const right = orientation.times(Qt.vector3d(step, 0, 0))
        const up = orientation.times(Qt.vector3d(0, step, 0))
        const centerUv = hit.body.getTriangleAttribute(MeshShape.TexCoord1, hit.subShapeID2, hit.position)
        const rightUv = hit.body.getTriangleAttribute(MeshShape.TexCoord1, hit.subShapeID2, hit.position.plus(right))
        const upUv = hit.body.getTriangleAttribute(MeshShape.TexCoord1, hit.subShapeID2, hit.position.plus(up))
        const alongRight = rightUv.y - centerUv.y
        const alongUp = upUv.y - centerUv.y
        if (Math.hypot(alongRight, alongUp) < 0.0001)
            return orientation

        const angle = Math.atan2(alongRight, alongUp) * 180 / Math.PI
        return Quaternion.fromAxisAndAngle(normal, angle).times(orientation)
    }

    function spawnBulletHole(org, normal) {
        spawn(bulletMarks, bulletSources, org, normal, Qt.vector3d(0.16, 0.16, 0.16))
    }

    function spawnShot(org, normal, ent) {
        if (ent && ent.classname === "func_breakable" && ent.material === Defs.materialGlass)
            spawn(bulletMarks, glassSources, org, normal, Qt.vector3d(0.64, 0.64, 0.16))
        else if (ent && ent.rendermode)
            spawn(bulletMarks, bulletproofSources, org, normal, Qt.vector3d(0.16, 0.16, 0.16))
        else
            spawnBulletHole(org, normal)
    }

    function spawnBlow(org, normal, ent) {
        if (ent && ent.rendermode === RenderMode.Alpha)
            return
        if (ent && ent.classname === "func_breakable" && ent.material === Defs.materialUnbreakableGlass)
            spawn(bulletMarks, bulletproofSources, org, normal, Qt.vector3d(0.16, 0.16, 0.16))
        else
            spawnShot(org, normal, ent)
    }

    function spawnRipple(org) {
        const orientation = Quaternion.lookAt(Qt.vector3d(0, 0, 0), Qt.vector3d(0, 1, 0))
        waterMarks.spawn(org, orientation.toEulerAngles(), Qt.vector3d(0.64, 0.64, 0.08), [])
    }

    function spawnExplosionDecal(org, normal) {
        spawn(explosionMarks, scorchSources, org, normal, Qt.vector3d(1.28, 1.28, 0.08))
    }

    function spawnSmallScorch(org, normal) {
        spawn(explosionMarks, smallScorchSources, org, normal, Qt.vector3d(0.32, 0.32, 0.08))
    }

    function spawnStompDecal(org, normal) {
        spawnSource(explosionMarks, Qt.resolvedUrl("Assets/decals/_gargstomp.png"), org, normal, Qt.vector3d(0.64, 0.64, 0.08))
    }

    function spawnSpit(org, normal) {
        spawn(bloodMarks, spitSources, org, normal, Qt.vector3d(0.32, 0.32, 0.32))
    }

    function spawnMommaBlob(org, normal) {
        spawnSource(bloodMarks, Qt.resolvedUrl("Assets/decals/_mommablob.png"), org, normal, Qt.vector3d(1.28, 1.28, 0.32))
    }

    function spawnBloodDecal(org, normal, yellow = false) {
        const sources = yellow ? yellowBloodSources : bloodSources
        const index = Math.floor(Math.random() * sources.length)
        const size = (yellow ? yellowBloodSizes : bloodSizes)[index]
        spawnSource(bloodMarks, sources[index], org, normal, Qt.vector3d(size, size, size))
    }
}
