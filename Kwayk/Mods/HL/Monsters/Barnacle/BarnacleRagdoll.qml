// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

Ragdoll {
    id: root

    readonly property string headJoint: ""

    readonly property string pelvisJoint: trunk.jointName

    motionType: Body.Kinematic
    motionQuality: Body.LinearCast

    parts: [
        trunk,
        leftJaw,
        leftJaw1,
        rightJaw,
        rightJaw1
    ]

    RagdollPart {
        id: trunk
        jointName: "Bone02"
        mass: 6
        position: Qt.vector3d(0.00910183, 0.0374244, 1.86396e-05)
        rotation: Qt.quaternion(0, 0, 1, 0)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(0.0062, -0.0383, 0)
            shape: BoxShape {
                extents: Qt.vector3d(0.4665, 0.0902, 0.3268)
            }
        }
        RagdollPart {
            id: leftJaw
            jointName: "Bone04"
            mass: 1
            position: Qt.vector3d(-0.125947, -0.224078, 0)
            rotation: Qt.quaternion(1, 0, 0, 0)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.029, -0.0047, -0.0027)
                eulerRotation: Qt.vector3d(90, 0, 0)
                shape: CapsuleShape {
                    diameter: 0.1818
                    height: 0.1664
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(-0.125947, -0.224078, 0)
                position2: Qt.vector3d(-0.125947, -0.224078, 0)
                twistAxis1: Qt.vector3d(1, 0, 0)
                twistAxis2: Qt.vector3d(1, 0, 0)
                planeAxis1: Qt.vector3d(0, 0, 1)
                planeAxis2: Qt.vector3d(0, 0, 1)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
            RagdollPart {
                id: leftJaw1
                jointName: "Bone05"
                mass: 0.5
                position: Qt.vector3d(0.019317, -0.119766, 0)
                rotation: Qt.quaternion(1, 0, 0, 0)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0505, -0.097, -0.0027)
                    eulerRotation: Qt.vector3d(90, 0, 0)
                    shape: CapsuleShape {
                        diameter: 0.1197
                        height: 0.0863
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.019317, -0.119766, 0)
                    position2: Qt.vector3d(0.019317, -0.119766, 0)
                    twistAxis1: Qt.vector3d(1, 0, 0)
                    twistAxis2: Qt.vector3d(1, 0, 0)
                    planeAxis1: Qt.vector3d(0, 0, 1)
                    planeAxis2: Qt.vector3d(0, 0, 1)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 20
                    planeHalfConeAngle: 20
                }
            }
        }
        RagdollPart {
            id: rightJaw
            jointName: "Bone10"
            mass: 1
            position: Qt.vector3d(0.13864, -0.21805, 0)
            rotation: Qt.quaternion(1, 0, 0, 0)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-0.0125, -0.0035, 0)
                eulerRotation: Qt.vector3d(90, 0, 0)
                shape: CapsuleShape {
                    diameter: 0.1558
                    height: 0.2262
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.13864, -0.21805, 0)
                position2: Qt.vector3d(0.13864, -0.21805, 0)
                twistAxis1: Qt.vector3d(1, 0, 0)
                twistAxis2: Qt.vector3d(1, 0, 0)
                planeAxis1: Qt.vector3d(0, 0, 1)
                planeAxis2: Qt.vector3d(0, 0, 1)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
            RagdollPart {
                id: rightJaw1
                jointName: "Bone11"
                mass: 0.5
                position: Qt.vector3d(-0.0316799, -0.127492, 0)
                rotation: Qt.quaternion(1, 0, 0, 0)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(-0.0202, -0.0964, 0)
                    eulerRotation: Qt.vector3d(90, 0, 0)
                    shape: CapsuleShape {
                        diameter: 0.1073
                        height: 0.1325
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(-0.0316799, -0.127492, 0)
                    position2: Qt.vector3d(-0.0316799, -0.127492, 0)
                    twistAxis1: Qt.vector3d(1, 0, 0)
                    twistAxis2: Qt.vector3d(1, 0, 0)
                    planeAxis1: Qt.vector3d(0, 0, 1)
                    planeAxis2: Qt.vector3d(0, 0, 1)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 20
                    planeHalfConeAngle: 20
                }
            }
        }
    }
}
