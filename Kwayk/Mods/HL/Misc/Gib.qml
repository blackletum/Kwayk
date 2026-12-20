// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    property Component model: null
    property int part: 0
    property int stains: 0
    property bool yellow: false
    property real lie: 25
    property real life: 0

    PartHull {
        id: partHull
    }

    Loader3D {
        id: modelLoader
        sourceComponent: root.model
        onLoaded: {
            item.body = root.part
            item.alpha = Qt.binding(() => root.rendermode === RenderMode.Normal ? 1 : root.renderamt / 255)
        }
    }

    Component {
        id: bodyComponent

        Body {
            objectLayer: Layers.Gib
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast

            restitution: 0.45
            friction: 0.8

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                if (root.stains >= 5 || !contactPoints.length)
                    return
                decals.spawnBloodDecal(baseOffset.plus(contactPoints[0]), worldSpaceNormal, root.yellow)
                root.stains += 1
            }
        }
    }

    // the model is loaded by now
    Component.onCompleted: {
        body = bodyComponent.createObject(world, {
            position: root.position,
            eulerRotation: root.eulerRotation,
            shape: partHull.create(root, modelLoader.item.hulls(root.part))
        })
        position = Qt.binding(() => body.position)
        rotation = Qt.binding(() => body.rotation)
        body.setLinearVelocity(velocity)
        body.setAngularVelocity(avelocity)
        if (life > 0)
            lie = life < 4 ? 0 : life
        th.next(settle, life > 0 && life < 4 ? life : 4)
    }

    Component.onDestruction: body?.destroy()

    function settle() {
        const pos = position
        const far = Math.max(Math.abs(pos.x), Math.abs(pos.y), Math.abs(pos.z))
        if (far > 40.96) {
            subRemove()
            return
        }
        if (body.getLinearVelocity().length() >= 0.3) {
            th.next(settle, 0.5)
            return
        }
        world.addFood(root, position)
        th.next(fadeOut, lie)
    }

    function fadeOut() {
        if (rendermode === RenderMode.Normal) {
            rendermode = RenderMode.Texture
            renderamt = 255
        }
        renderamt = Math.max(renderamt - 7, 0)
        if (renderamt > 0)
            th.next(fadeOut, 0.1)
        else
            subRemove()
    }
}
