// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

function bodyContents(body) {
    const skin = body.userData?.skin
    if (skin !== undefined)
        return skin < Defs.contentsEmpty ? skin : Defs.contentsEmpty
    if (body.objectName.startsWith("water"))
        return Defs.contentsWater
    if (body.objectName.startsWith("slime"))
        return Defs.contentsSlime
    if (body.objectName.startsWith("lava"))
        return Defs.contentsLava
    if (body.objectName.startsWith("sky"))
        return Defs.contentsSky
    return Defs.contentsEmpty
}

function isWater(contents) {
    return contents === Defs.contentsWater || contents === Defs.contentsSlime || contents === Defs.contentsLava
}

function pointContents(point) {
    const trace = { inWater: false, contents: Defs.contentsEmpty }
    const hits = physicsSystem.collidePoint(point, Layers.BP_NonSolid, Layers.NonSolid, [])
    for (let i = 0; i < hits.length; ++i) {
        const hit = hits[i].body
        if (!hit)
            continue
        const contents = bodyContents(hit)
        if (contents !== Defs.contentsEmpty) {
            trace.contents = contents
            break
        }
    }
    trace.inWater = isWater(trace.contents)
    return trace
}

function waterSurface(point, reach) {
    const top = point.plus(Qt.vector3d(0, reach, 0))
    const hits = physicsSystem.collectRay(top, Qt.vector3d(0, -2 * reach, 0), Layers.BP_NonSolid, Layers.NonSolid,
                                          [], 64)
    for (const hit of hits) {
        if (hit.normal.y <= 0)
            continue
        if (pointContents(hit.position.plus(Qt.vector3d(0, 0.01, 0))).inWater)
            continue
        if (pointContents(hit.position.minus(Qt.vector3d(0, 0.01, 0))).inWater)
            return hit.position
    }
    return pointContents(point).inWater ? top : null
}
