// Adapted from Xash3D FWGS, original code Copyright (C) 2010 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

Node {
    id: root

    property vector2d uv: Qt.vector2d(-1, -1)
    
    property vector4d style: Qt.vector4d(0, 0, 0, 0)
    readonly property Texture colorMap: world ? world.lightmap : null
    readonly property Texture styleMap: world ? world.lightStyleTexture : null

    readonly property real maxDistance: 20.48
    readonly property real sunDistance: 81.92
    property bool fromAbove: false

    property vector3d lastPos: Qt.vector3d(NaN, NaN, NaN)
    property real sampleFinished: 0

    onVisibleChanged: {
        if (visible)
            sample()
    }

    Connections {
        target: world
        enabled: visible
        function onPhysics() {
            sample();
        }
    }

    function sample() {
        if (!visible || time < sampleFinished)
            return;

        sampleFinished = time + 0.1;

        const p = scenePosition;

        if (p.minus(lastPos).length() < 0.08)
            return;

        const start = p.plus(Qt.vector3d(0, fromAbove ? -0.08 : 0.08, 0));
        if (inSunlight(start)) {
            lastPos = p;
            uv = Qt.vector2d(-1, -1);
            return;
        }

        const first = Qt.vector3d(0, fromAbove ? maxDistance : -maxDistance, 0);
        let hit = castLight(start, first);
        if (!hit.body)
            hit = castLight(start, first.times(-1));
        if (!hit.body)
            return;

        const next = hit.body.getTriangleAttribute(MeshShape.TexCoord0, hit.subShapeID2, hit.position);
        if (next.x < 0)
            return;

        lastPos = p;
        style = hit.body.getTriangleAttribute(MeshShape.Color, hit.subShapeID2, hit.position);
        if (next.x === uv.x && next.y === uv.y)
            return;

        uv = Qt.vector2d(next.x, next.y);
    }

    // Adapted from xash3d-fwgs (GPLv3): ref/common/ref_light.c, sky light
    function inSunlight(start) {
        if (!world || world.sunDirection.length() === 0)
            return false;

        const hit = castLight(start, world.sunDirection.times(sunDistance));
        if (!hit.body)
            return false;

        return hit.body.getTriangleAttribute(MeshShape.TexCoord0, hit.subShapeID2, hit.position).x < 0;
    }

    // Adapted from xash3d-fwgs (GPLv3): ref/common/ref_light.c, light through liquids
    function castLight(start, ray) {
        const hits = physicsSystem.collectRay(start, ray, Layers.BP_Lightmap, Layers.Lightmap, [], 4);
        for (const hit of hits) {
            if (!isWaterSurface(hit.position, ray))
                return hit;
        }
        return { body: null };
    }

    function isWaterSurface(point, ray) {
        if (!world)
            return false;

        const step = ray.normalized().times(0.01);
        return world.inWater(point.minus(step)) !== world.inWater(point.plus(step));
    }
}
