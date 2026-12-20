// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import "js/math.js" as M

Node {
    id: root

    property var body: null
    property int bodyLayer: 0
    property var anchor: null
    property var joint: null
    property var releasing: null
    property quaternion turn: Qt.quaternion(1, 0, 0, 0)
    property quaternion aligned: Qt.quaternion(1, 0, 0, 0)

    signal released()

    Connections {
        target: world
        enabled: root.releasing !== null
        function onPhysics() {
            root.letGo()
        }
    }

    Component {
        id: anchorComponent
        Body {
            shape: SphereShape {
                diameter: 0.02
            }
            motionType: Body.Static
            simulationEnabled: false
            objectLayer: Layers.NonSolid
        }
    }

    Component {
        id: jointComponent
        SixDOFConstraint {
            settings: SixDOFConstraintSettings {
                translationLimitsMin: Qt.vector3d(0, 0, 0)
                translationLimitsMax: Qt.vector3d(0, 0, 0)
                rotationLimitsMin: Qt.vector3d(0, 0, 0)
                rotationLimitsMax: Qt.vector3d(0, 0, 0)
                limitsSpringSettingsX: SpringSettings {
                    frequency: 15
                    damping: 1
                }
                limitsSpringSettingsY: SpringSettings {
                    frequency: 15
                    damping: 1
                }
                limitsSpringSettingsZ: SpringSettings {
                    frequency: 15
                    damping: 1
                }
            }
        }
    }

    function grab(target, yaw) {
        body = target
        bodyLayer = target.objectLayer
        target.objectLayer = Layers.Held
        target.allowSleeping = false
        target.activate()

        const angles = Qt.vector3d(0, yaw, 0)
        anchor = anchorComponent.createObject(world, { position: target.position, eulerRotation: angles })
        joint = jointComponent.createObject(world, { body1: anchor, body2: target })
        joint.settings.position1 = target.position
        joint.settings.position2 = target.position

        const held = Quaternion.fromEulerAngles(angles).inverted().times(target.rotation)
        aligned = align(held).times(held.inverted())
        turn = Qt.quaternion(1, 0, 0, 0)
    }

    function align(rotation) {
        const axes = [Qt.vector3d(0, 1, 0), Qt.vector3d(0, 0, 1), Qt.vector3d(1, 0, 0)]
        let square = rotation
        for (const target of axes) {
            let nearest = null
            let best = -1
            for (const local of axes) {
                const axis = square.times(local)
                const dot = axis.dotProduct(target)
                if (Math.abs(dot) > best) {
                    nearest = axis.times(Math.sign(dot))
                    best = Math.abs(dot)
                }
            }
            const angle = Math.acos(Math.min(best, 1)) * 180 / Math.PI
            if (angle > 30 || angle < 0.01)
                continue
            const pivot = nearest.crossProduct(target).normalized()
            square = Quaternion.fromAxisAndAngle(pivot, angle).times(square)
        }
        return square
    }

    function moveTo(point, yaw) {
        anchor.position = point

        let rest = aligned.times(turn.inverted())
        if (rest.scalar < 0)
            rest = rest.times(-1)
        const angle = M.quatAngle(rest)
        const step = 180 * frameTime
        if (angle <= step) {
            turn = aligned
        } else {
            const pivot = Qt.vector3d(rest.x, rest.y, rest.z).normalized()
            turn = Quaternion.fromAxisAndAngle(pivot, step).times(turn)
        }
        anchor.rotation = Quaternion.fromEulerAngles(0, yaw, 0).times(turn)
    }

    function release(velocity, angularVelocity) {
        releasing = { velocity, angularVelocity }
    }

    function letGo() {
        joint.settings.enabled = false
        joint.destroy()
        anchor.destroy()
        joint = null
        anchor = null

        if (body) {
            body.objectLayer = bodyLayer
            body.allowSleeping = true
            body.setLinearVelocity(releasing.velocity)
            body.setAngularVelocity(releasing.angularVelocity)
            body.activate()
        }
        body = null
        releasing = null
        released()
    }
}
