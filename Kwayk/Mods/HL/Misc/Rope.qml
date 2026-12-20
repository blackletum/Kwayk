// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Node {
    id: root

    readonly property alias lightPoint: lightPoint

    property vector3d origin
    property real length: 0
    property int count: 0
    property real thickness: 0
    property url texture
    property var hold: null

    property var top: null
    property var points: []
    property var links: []

    Component {
        id: topComponent
        Body {
            shape: SphereShape { diameter: 0.02 }
            motionType: Body.Kinematic
            objectLayer: Layers.NonSolid
        }
    }

    Component {
        id: pointComponent
        Body {
            shape: SphereShape { diameter: 0.02 }
            motionType: Body.Dynamic
            objectLayer: Layers.NonSolid
            allowSleeping: false
            linearDamping: 0.5
        }
    }

    Component {
        id: linkComponent
        DistanceConstraint {
            settings: DistanceConstraintSettings {
                numPositionStepsOverride: 10
                space: PhysicsTwoBodyConstraintSettings.LocalToBodyCOM
                minDistance: 0
                maxDistance: 0
            }
        }
    }

    LightPoint {
        id: lightPoint
        position: root.origin
    }

    Repeater3D {
        id: pieces
        model: root.count

        Model {
            source: "#Cylinder"
            visible: false
            castsShadows: false
            receivesShadows: false
            materials: StudioMaterial {
                colorMap: Texture {
                    source: root.texture
                }
                lightmapUV: lightPoint.uv
                lightStyle: lightPoint.style
            }
        }
    }

    Connections {
        target: world
        enabled: root.points.length > 0

        function onPhysics() {
            root.draw()
        }
    }

    onLengthChanged: {
        for (const link of links)
            link.settings.maxDistance = length / count
    }

    Component.onCompleted: {
        top = topComponent.createObject(world, { position: origin, kinematicPosition: Qt.binding(() => root.origin) })
        let previous = top
        const made = []
        const joined = []
        for (let i = 0; i < count; ++i) {
            const point = pointComponent.createObject(world, { position: origin })
            const link = linkComponent.createObject(world, { body1: previous, body2: point })
            link.settings.maxDistance = length / count
            joined.push(link)
            made.push(point)
            previous = point
        }
        points = made
        links = joined
    }

    Component.onDestruction: {
        for (const link of links)
            link.destroy()
        for (const point of points)
            point.destroy()
        top?.destroy()
    }

    function push(velocity) {
        const end = points[points.length - 1]
        end.setLinearVelocity(end.getLinearVelocity().plus(velocity))
    }

    function draw() {
        const held = hold ? hold() : null
        const link = length / count
        const straight = held && link > 0 ? Math.min(count, Math.ceil(held.minus(origin).length() / link)) : 0
        let from = origin
        for (let i = 0; i < count; ++i) {
            const to = i < straight ? origin.plus(held.minus(origin).times((i + 1) / straight)) : points[i].position
            const piece = pieces.objectAt(i)
            const delta = to.minus(from)
            const span = delta.length()
            piece.visible = span > 0.001
            if (piece.visible) {
                const dir = delta.times(1 / span)
                const up = Qt.vector3d(0, 1, 0)
                const axis = up.crossProduct(dir)
                const angle = Math.acos(Math.max(-1, Math.min(1, up.dotProduct(dir)))) * 180 / Math.PI
                piece.position = from.plus(delta.times(0.5))
                piece.rotation = axis.length() > 0.0001
                        ? Quaternion.fromAxisAndAngle(axis.normalized(), angle)
                        : Quaternion.fromAxisAndAngle(Qt.vector3d(1, 0, 0), angle)
                piece.scale = Qt.vector3d(thickness / 100, span / 100, thickness / 100)
            }
            from = to
        }
    }
}
