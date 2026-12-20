// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

Ragdoll {
    readonly property string headJoint: ""

    readonly property string pelvisJoint: dummy01.jointName

    motionType: Body.Kinematic
    motionQuality: Body.LinearCast
    parts: [dummy01, dummy15, dummy16]

    RagdollPart {
        id: dummy01
        jointName: "Dummy01"
        mass: 0.008
        position: Qt.vector3d(0.00188839, 0, -0.0138379)
        rotation: Qt.quaternion(2.10734e-08, -2.10734e-08, 0.707107, 0.707107)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(-0.00045, 0.021, 0.01085)
            shape: BoxShape {
                extents: Qt.vector3d(0.0509, 0.0656, 0.0217)
            }
        }

        RagdollPart {
            id: dummy15
            jointName: "Dummy15"
            mass: 0.001
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-0.0098, -0.0225, 0.01535)
                shape: BoxShape {
                    extents: Qt.vector3d(0.0226, 0.045, 0.0307)
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, 0)
                position2: Qt.vector3d(0, 0, 0)
                twistAxis1: Qt.vector3d(0, 1, 0)
                twistAxis2: Qt.vector3d(0, 1, 0)
                planeAxis1: Qt.vector3d(1, 0, 0)
                planeAxis2: Qt.vector3d(1, 0, 0)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
        }

        RagdollPart {
            id: dummy16
            jointName: "Dummy16"
            mass: 0.001
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0119, -0.02325, 0.01565)
                shape: BoxShape {
                    extents: Qt.vector3d(0.026, 0.0465, 0.0313)
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, 0)
                position2: Qt.vector3d(0, 0, 0)
                twistAxis1: Qt.vector3d(0, 1, 0)
                twistAxis2: Qt.vector3d(0, 1, 0)
                planeAxis1: Qt.vector3d(1, 0, 0)
                planeAxis2: Qt.vector3d(1, 0, 0)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
        }
    }
}
