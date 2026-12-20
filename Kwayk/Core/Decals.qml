// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.Helpers
import QtQuick3D.JoltPhysics

import Kwayk.Core

import "js/clipper.js" as C

Node {
    id: root

    property url source
    property vector3d rotationVariation: Qt.vector3d(0, 0, 0)
    property int lifeSpan: 0
    property int lifeSpanVariation: 0
    property bool generateMipmaps: true
    property real alpha: 1.0
    property int fadeDuration: 2000
    property real startScale: 1.0
    property int objectLayer: Layers.Mark

    property var decals: []

    signal decalAdded(var model)
    signal decalRemoved(var model)

    Component {
        id: decalComponent

        Model {
            id: decal

            property var triangles: []
            property vector3d dimensions: Qt.vector3d(0, 0, 0)
            property real spawnTime: 0
            property real fadeStartTime: 0
            property real deathTime: 0
            property int lifeSpan: 0
            property int fadeDuration: 2000
            property real initialAlpha: 1.0
            property real startScale: 1.0

            property alias source: decalTexture.source
            property alias bias: decalMaterial.depthBias
            property alias alpha: decalMaterial.alpha

            readonly property var cubePlanes: [
                { n: Qt.vector3d( 1,  0,  0), d: 0 },
                { n: Qt.vector3d(-1,  0,  0), d: 0 },
                { n: Qt.vector3d( 0,  1,  0), d: 0 },
                { n: Qt.vector3d( 0, -1,  0), d: 0 },
                { n: Qt.vector3d( 0,  0,  1), d: 0 },
                { n: Qt.vector3d( 0,  0, -1), d: 0 },
            ]

            geometry: DecalGeometry {
                id: decalGeometry
            }

            materials: DecalMaterial {
                id: decalMaterial
                depthBias: 0.015
                alpha: root.alpha

                colorMap: Texture {
                    id: decalTexture
                    generateMipmaps: root.generateMipmaps
                    mipFilter: Texture.Linear
                    tilingModeHorizontal: Texture.ClampToEdge
                    tilingModeVertical: Texture.ClampToEdge
                }
            }

            Component.onDestruction: {
                const index = decals.indexOf(decal);
                if (index >= 0)
                    decals.splice(index, 1);
                root.decalRemoved(decal);
            }

            Component.onCompleted: {
                calculateDecal();
                initialAlpha = alpha;
                if (startScale < 1.0)
                    scale = Qt.vector3d(startScale, startScale, 1);

                if (lifeSpan > 0) {
                    spawnTime = main.time;
                    fadeStartTime = spawnTime + lifeSpan / 1000.0;
                    deathTime = fadeStartTime + fadeDuration / 1000.0;
                }
            }

            Connections {
                target: main
                function onTimeChanged() {
                    if (deathTime > 0) {
                        if (startScale < 1.0) {
                            const size = startScale + (1.0 - startScale) * Math.min(1.0, (main.time - spawnTime) / (deathTime - spawnTime));
                            decal.scale = Qt.vector3d(size, size, 1);
                        }
                        if (main.time >= deathTime) {
                            const index = decals.indexOf(decal);
                            decals.splice(index, 1);
                            decal.destroy();
                        } else if (main.time >= fadeStartTime) {
                            const fadeProgress = (main.time - fadeStartTime) / (fadeDuration / 1000.0);
                            decal.alpha = initialAlpha * (1.0 - Math.min(1.0, fadeProgress));
                        }
                    }
                }
            }

            function calculateCubePlanes() {
                for (const plane of cubePlanes)
                    plane.d = -Math.abs(dimensions.dotProduct(plane.n)) / 2;
            }

            function calculateFade(z) {
                const fade = 1.0 - Math.abs(z) / (dimensions.z / 2);
                return Math.max(0.0, Math.min(1.0, fade));
            }

            function calculateDecal() {
                calculateCubePlanes();

                const vertices = [];
                const texCoords = [];
                const fades = [];

                for (const triangle of triangles) {
                    if (triangle.body !== parent)
                        continue;

                    const v0 = decal.mapPositionFromScene(triangle.vertex0);
                    const v1 = decal.mapPositionFromScene(triangle.vertex1);
                    const v2 = decal.mapPositionFromScene(triangle.vertex2);

                    let verts = [v0, v1, v2];
                    for (let i = 0; i < 6; ++i)
                        verts = C.clipFace(verts, cubePlanes[i]);

                    for (let j = 0; j < verts.length; j+= 3) {
                        const v0 = verts[j + 0];
                        const v1 = verts[j + 1];
                        const v2 = verts[j + 2];

                        texCoords.push(Qt.vector2d(0.5 - v0.x / dimensions.x, v0.y / dimensions.y + 0.5),
                                       Qt.vector2d(0.5 - v1.x / dimensions.x, v1.y / dimensions.y + 0.5),
                                       Qt.vector2d(0.5 - v2.x / dimensions.x, v2.y / dimensions.y + 0.5));

                        fades.push(calculateFade(v0.z), calculateFade(v1.z), calculateFade(v2.z));

                        vertices.push(v0, v1, v2);
                    }
                }

                decalGeometry.setTriangles(vertices, texCoords, fades);
            }
        }
    }

    function reset() {
        decals.forEach(decal => decal.destroy());
        decals = [];
    }

    function spawn(org, rotation, dimensions, ignore) {
        if (!vars.r_decals.value)
            return [];

        rotation = Qt.vector3d(rotation.x + (Math.random() - 0.5) * 2 * rotationVariation.x,
                               rotation.y + (Math.random() - 0.5) * 2 * rotationVariation.y,
                               rotation.z + (Math.random() - 0.5) * 2 * rotationVariation.z);
        const variedLife = lifeSpan + (Math.random() - 0.5) * 2 * lifeSpanVariation;

        return place(org, rotation, dimensions, variedLife, ignore);
    }

    function place(org, rotation, dimensions, lifeSpan, ignore) {
        if (!vars.r_decals.value)
            return [];

        const triangles = physicsSystem.getTriangles(org, dimensions,
                                                     org, root.objectLayer, ignore);
        const bodyTriangles = new Map()
        for (const triangle of triangles) {
            let list = bodyTriangles.get(triangle.body);
            if (!list) {
                list = [];
                bodyTriangles.set(triangle.body, list);
            }
            list.push(triangle);
        }

        const placed = [];
        for (const [body, triangles] of bodyTriangles) {
            const decal = decalComponent.createObject(body, {
                source: root.source,
                position: body.mapPositionFromScene(org),
                rotation: body.sceneRotation.inverted().times(Quaternion.fromEulerAngles(rotation)),
                triangles,
                dimensions,
                lifeSpan,
                fadeDuration: root.fadeDuration,
                startScale: root.startScale
            });
            decals.push(decal);
            placed.push(decal);
            root.decalAdded(decal);
        }
        return placed;
    }
}
