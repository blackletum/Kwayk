// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

import "../js/helpers.js" as Helpers

Entity {
    id: root

    property real life: 0
    property real restitution: 0.45
    property real friction: 0.5
    property real gravityFactor: 1
    property int objectLayer: Layers.Item
    property bool fades: true
    property bool fadeAtOnce: false
    property real fadeSpeed: 70
    property var hitRecords: []
    property real hitSoundChance: 1 / 3
    property vector3d lastVelocity: Qt.vector3d(0, 0, 0)
    property var hitSound: null

    Component {
        id: bodyComponent

        Body {
            shape: SphereShape { diameter: 0.02 }

            objectLayer: root.objectLayer
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast
            allowedDOFs: Body.TranslationX | Body.TranslationY | Body.TranslationZ

            restitution: root.restitution
            friction: root.friction
            gravityFactor: root.gravityFactor

            Think {
                running: root.fades
                think: () => {
                    const pos = root.position
                    const far = Math.max(Math.abs(pos.x), Math.abs(pos.y), Math.abs(pos.z))
                    if (far > 40.96)
                        root.subRemove()
                    else if (!root.fadeAtOnce && root.body.getLinearVelocity().length() >= 0.3)
                        nextthink = time + 0.1
                    else
                        fade.running = true
                }
                Component.onCompleted: nextthink = time + root.life
            }

            Think {
                id: fade
                running: false
                think: () => {
                    if (root.rendermode === RenderMode.Normal) {
                        root.rendermode = RenderMode.Texture
                        root.renderamt = 255
                    }

                    root.renderamt -= root.fadeSpeed * 0.1
                    if (root.renderamt <= 0)
                        root.subRemove()
                    else
                        nextthink = time + 0.1
                }
                onRunningChanged: nextthink = time
            }
        }
    }

    Component {
        id: hitSoundComponent

        Sound {
            ent: root
            attenuationType: Defs.attnNorm
            length: 0.8
        }
    }

    Connections {
        target: world
        enabled: root.hitRecords.length > 0
        function onPhysics() {
            root.lastVelocity = root.body?.getLinearVelocity() ?? Qt.vector3d(0, 0, 0)
        }
    }

    Connections {
        target: root.hitRecords.length > 0 ? root.body : null
        function onBodyContact() {
            root.hit()
        }
    }

    function hit() {
        if (Math.random() >= hitSoundChance)
            return
        if (!hitSound)
            hitSound = hitSoundComponent.createObject(root)
        hitSound.source = Helpers.randomItem(hitRecords)
        hitSound.volume = Math.min(0.8 * hitSpeed() / 4.5, 0.8)
        hitSound.play()
    }

    function hitSpeed() {
        return lastVelocity.length()
    }

    function createShape() {
        return null
    }

    Component.onCompleted: {
        const shape = createShape()
        body = bodyComponent.createObject(world, shape ? { position: root.position, eulerRotation: root.eulerRotation,
                                                            shape, allowedDOFs: Body.All }
                                                        : { position: root.position })
        position = Qt.binding(function() { return body.position })
        body.setLinearVelocity(velocity)
        if (shape) {
            rotation = Qt.binding(function() { return body.rotation })
            body.setAngularVelocity(avelocity.times(Math.PI / 180))
        }
    }

    Component.onDestruction: {
        body?.destroy()
    }
}
