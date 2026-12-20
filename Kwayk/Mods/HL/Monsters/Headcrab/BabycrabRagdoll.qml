// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

Ragdoll {
    id: root

    readonly property string headJoint: ""

    readonly property string pelvisJoint: spine.jointName

    motionType: Body.Kinematic
    motionQuality: Body.LinearCast

    parts: [
        spine,
        leftClaw1,
        leftClaw2,
        rightClaw1,
        rightClaw2,
        leftLeg,
        leftLeg1,
        rightLeg,
        rightLeg1
    ]

    RagdollPart {
        id: spine
        jointName: "Bip01 Spine"
        mass: 0.24
        position: Qt.vector3d(0.000178, 0.060887, 0.041821)
        rotation: Qt.quaternion(-0.224256, -0.670615, 0.224261, 0.67059)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(0.0377, 0.0144, -0.0005)
            eulerRotation: Qt.vector3d(0, 0, -90)
            shape: CapsuleShape {
                diameter: 0.046
                height: 0.018
            }
        }
        RagdollPart {
            id: leftClaw1
            jointName: "Bone05"
            mass: 0.03
            position: Qt.vector3d(0.064982, -0.005235, -0.028153)
            rotation: Qt.quaternion(0.632762, 0.315613, -0.632761, 0.315613)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-0.0019, -0.024, -0.0008)
                shape: CapsuleShape {
                    diameter: 0.0087
                    height: 0.0137
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.064982, -0.005235, -0.028153)
                position2: Qt.vector3d(0.064982, -0.005235, -0.028153)
                twistAxis1: Qt.vector3d(0.798831, -0.601553, -0.000001)
                twistAxis2: Qt.vector3d(0.798831, -0.601553, -0.000001)
                planeAxis1: Qt.vector3d(-0.601553, -0.798831, 0.000001)
                planeAxis2: Qt.vector3d(-0.601553, -0.798831, 0.000001)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 30
                planeHalfConeAngle: 30
            }
            RagdollPart {
                id: leftClaw2
                jointName: "Bone06"
                mass: 0.03
                position: Qt.vector3d(-0.002233, -0.035316, 0)
                rotation: Qt.quaternion(0.999999, 0, 0, 0)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(-0.0028, -0.0184, -0.0158)
                    eulerRotation: Qt.vector3d(90, 0, 0)
                    shape: CapsuleShape {
                        diameter: 0.0062
                        height: 0.0118
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(-0.002233, -0.035316, 0)
                    position2: Qt.vector3d(-0.002233, -0.035316, 0)
                    twistAxis1: Qt.vector3d(0, 0, -0.999998)
                    twistAxis2: Qt.vector3d(0, 0, -0.999998)
                    planeAxis1: Qt.vector3d(0.999998, 0, 0)
                    planeAxis2: Qt.vector3d(0.999998, 0, 0)
                    twistMinAngle: -5
                    twistMaxAngle: 5
                    normalHalfConeAngle: 30
                    planeHalfConeAngle: 30
                }
            }
        }
        RagdollPart {
            id: rightClaw1
            jointName: "Bone03"
            mass: 0.03
            position: Qt.vector3d(0.064337, -0.005185, 0.025978)
            rotation: Qt.quaternion(0.632762, 0.315613, -0.632761, 0.315613)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0031, -0.0245, -0.0012)
                shape: CapsuleShape {
                    diameter: 0.0086
                    height: 0.0138
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.064337, -0.005185, 0.025978)
                position2: Qt.vector3d(0.064337, -0.005185, 0.025978)
                twistAxis1: Qt.vector3d(0.798831, -0.601553, -0.000001)
                twistAxis2: Qt.vector3d(0.798831, -0.601553, -0.000001)
                planeAxis1: Qt.vector3d(-0.601553, -0.798831, 0.000001)
                planeAxis2: Qt.vector3d(-0.601553, -0.798831, 0.000001)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 30
                planeHalfConeAngle: 30
            }
            RagdollPart {
                id: rightClaw2
                jointName: "Bone08"
                mass: 0.03
                position: Qt.vector3d(0.004315, -0.036794, 0)
                rotation: Qt.quaternion(0.999999, 0, 0, 0)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0019, -0.0174, -0.0161)
                    eulerRotation: Qt.vector3d(90, 0, 0)
                    shape: CapsuleShape {
                        diameter: 0.0063
                        height: 0.0117
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.004315, -0.036794, 0)
                    position2: Qt.vector3d(0.004315, -0.036794, 0)
                    twistAxis1: Qt.vector3d(0, 0, -0.999998)
                    twistAxis2: Qt.vector3d(0, 0, -0.999998)
                    planeAxis1: Qt.vector3d(0.999998, 0, 0)
                    planeAxis2: Qt.vector3d(0.999998, 0, 0)
                    twistMinAngle: -5
                    twistMaxAngle: 5
                    normalHalfConeAngle: 30
                    planeHalfConeAngle: 30
                }
            }
        }
        RagdollPart {
            id: leftLeg
            jointName: "Bip01 L Leg"
            mass: 0.04
            position: Qt.vector3d(0.00119, 0.001632, 0.028522)
            rotation: Qt.quaternion(-0.035286, 0.910817, 0.403513, 0.079646)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0144, 0.0003, 0.0013)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0086
                    height: 0.004
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.00119, 0.001632, 0.028522)
                position2: Qt.vector3d(0.00119, 0.001632, 0.028522)
                twistAxis1: Qt.vector3d(0.661666, 0.729432, 0.173563)
                twistAxis2: Qt.vector3d(0.661666, 0.729432, 0.173563)
                planeAxis1: Qt.vector3d(0.740673, -0.671863, -0.000002)
                planeAxis2: Qt.vector3d(0.740673, -0.671863, -0.000002)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 45
            }
            RagdollPart {
                id: leftLeg1
                jointName: "Bip01 L Leg1"
                mass: 0.03
                position: Qt.vector3d(0.029103, 0, 0)
                rotation: Qt.quaternion(0.980005, 0, 0, -0.198969)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0161, -0.0009, -0.0021)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0086
                        height: 0.018
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.029103, 0, 0)
                    position2: Qt.vector3d(0.029103, 0, 0)
                    twistAxis1: Qt.vector3d(0.920822, -0.389981, 0)
                    twistAxis2: Qt.vector3d(0.920822, -0.389981, 0)
                    planeAxis1: Qt.vector3d(0.389981, 0.920822, 0)
                    planeAxis2: Qt.vector3d(0.389981, 0.920822, 0)
                    twistMinAngle: -5
                    twistMaxAngle: 5
                    normalHalfConeAngle: 60
                    planeHalfConeAngle: 60
                }
            }
        }
        RagdollPart {
            id: rightLeg
            jointName: "Bip01 R Leg"
            mass: 0.04
            position: Qt.vector3d(0.00119, 0.001632, -0.028522)
            rotation: Qt.quaternion(0.035283, 0.910817, 0.403513, -0.079645)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0145, 0.0003, -0.0003)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0087
                    height: 0.0038
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.00119, 0.001632, -0.028522)
                position2: Qt.vector3d(0.00119, 0.001632, -0.028522)
                twistAxis1: Qt.vector3d(0.661667, 0.729433, -0.173558)
                twistAxis2: Qt.vector3d(0.661667, 0.729433, -0.173558)
                planeAxis1: Qt.vector3d(0.740673, -0.671864, -0.000002)
                planeAxis2: Qt.vector3d(0.740673, -0.671864, -0.000002)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 45
            }
            RagdollPart {
                id: rightLeg1
                jointName: "Bip01 R Leg1"
                mass: 0.03
                position: Qt.vector3d(0.029103, 0, 0)
                rotation: Qt.quaternion(0.980006, 0, 0, -0.198969)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0163, -0.0008, 0.003)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0086
                        height: 0.0181
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.029103, 0, 0)
                    position2: Qt.vector3d(0.029103, 0, 0)
                    twistAxis1: Qt.vector3d(0.920822, -0.389981, 0)
                    twistAxis2: Qt.vector3d(0.920822, -0.389981, 0)
                    planeAxis1: Qt.vector3d(0.389981, 0.920822, 0)
                    planeAxis2: Qt.vector3d(0.389981, 0.920822, 0)
                    twistMinAngle: -5
                    twistMaxAngle: 5
                    normalHalfConeAngle: 60
                    planeHalfConeAngle: 60
                }
            }
        }
    }
}
