// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

Ragdoll {
    id: root

    readonly property string headJoint: ""

    readonly property string pelvisJoint: pelvis.jointName

    motionType: Body.Kinematic
    motionQuality: Body.LinearCast

    parts: [
        pelvis,
        spine,
        leftClaw,
        leftClaw1,
        leftClaw2,
        rightClaw,
        rightClaw1,
        rightClaw2,
        leftLeg,
        leftLeg1,
        rightLeg,
        rightLeg1
    ]

    RagdollPart {
        id: pelvis
        jointName: "Bip01"
        mass: 0.4
        position: Qt.vector3d(0.000356, 0.117735, 0.083705)
        rotation: Qt.quaternion(0.500012, -0.500012, 0.499988, 0.499988)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(0.0159, -0.0009, 0.0068)
            shape: CapsuleShape {
                diameter: 0.0149
                height: 0.1117
            }
        }
        RagdollPart {
            id: spine
            jointName: "Bip01 Spine"
            mass: 1.5
            position: Qt.vector3d(0.000062, 0, 0.004039)
            rotation: Qt.quaternion(0.670601, -0.670604, 0.224259, 0.224258)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0799, -0.0056, -0.0009)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.1176
                    height: 0.0422
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.000062, 0, 0.004039)
                position2: Qt.vector3d(0.000062, 0, 0.004039)
                twistAxis1: Qt.vector3d(0.798832, -0.000002, -0.601553)
                twistAxis2: Qt.vector3d(0.798832, -0.000002, -0.601553)
                planeAxis1: Qt.vector3d(-0.601553, -0.000004, -0.798832)
                planeAxis2: Qt.vector3d(-0.601553, -0.000004, -0.798832)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
            RagdollPart {
                id: leftClaw
                jointName: "Bone04"
                mass: 0.2
                position: Qt.vector3d(0.11343, 0.00198, -0.046558)
                rotation: Qt.quaternion(0.632762, 0.315613, -0.632761, 0.315613)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(-0.005, -0.0114, -0.0057)
                    eulerRotation: Qt.vector3d(90, 0, 0)
                    shape: CapsuleShape {
                        diameter: 0.0189
                        height: 0.0295
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.11343, 0.00198, -0.046558)
                    position2: Qt.vector3d(0.11343, 0.00198, -0.046558)
                    twistAxis1: Qt.vector3d(0.601553, 0.798831, -0.000001)
                    twistAxis2: Qt.vector3d(0.601553, 0.798831, -0.000001)
                    planeAxis1: Qt.vector3d(0.000001, 0.000001, 0.999998)
                    planeAxis2: Qt.vector3d(0.000001, 0.000001, 0.999998)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 30
                    planeHalfConeAngle: 30
                }
                RagdollPart {
                    id: leftClaw1
                    jointName: "Bone05"
                    mass: 0.2
                    position: Qt.vector3d(-0.009748, -0.020698, 0)
                    rotation: Qt.quaternion(0.999999, 0, 0, 0)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(-0.0001, -0.034, 0.002)
                        shape: CapsuleShape {
                            diameter: 0.0186
                            height: 0.0547
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(-0.009748, -0.020698, 0)
                        position2: Qt.vector3d(-0.009748, -0.020698, 0)
                        twistAxis1: Qt.vector3d(0, -0.999998, 0)
                        twistAxis2: Qt.vector3d(0, -0.999998, 0)
                        planeAxis1: Qt.vector3d(0, 0, 0.999998)
                        planeAxis2: Qt.vector3d(0, 0, 0.999998)
                        twistMinAngle: -5
                        twistMaxAngle: 5
                        normalHalfConeAngle: 60
                        planeHalfConeAngle: 60
                    }
                    RagdollPart {
                        id: leftClaw2
                        jointName: "Bone06"
                        mass: 0.2
                        position: Qt.vector3d(-0.004466, -0.070631, 0)
                        rotation: Qt.quaternion(0.999999, 0, 0, 0)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(-0.0017, -0.0237, -0.023)
                            shape: CapsuleShape {
                                diameter: 0.0222
                                height: 0.0356
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(-0.004466, -0.070631, 0)
                            position2: Qt.vector3d(-0.004466, -0.070631, 0)
                            twistAxis1: Qt.vector3d(0, -0.999998, 0)
                            twistAxis2: Qt.vector3d(0, -0.999998, 0)
                            planeAxis1: Qt.vector3d(0, 0, 0.999998)
                            planeAxis2: Qt.vector3d(0, 0, 0.999998)
                            twistMinAngle: -5
                            twistMaxAngle: 5
                            normalHalfConeAngle: 30
                            planeHalfConeAngle: 30
                        }
                    }
                }
            }
            RagdollPart {
                id: rightClaw
                jointName: "Bone02"
                mass: 0.2
                position: Qt.vector3d(0.111981, 0.002201, 0.042417)
                rotation: Qt.quaternion(0.632762, 0.315613, -0.632761, 0.315613)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0045, -0.0121, -0.0061)
                    eulerRotation: Qt.vector3d(90, 0, 0)
                    shape: CapsuleShape {
                        diameter: 0.0242
                        height: 0.0248
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.111981, 0.002201, 0.042417)
                    position2: Qt.vector3d(0.111981, 0.002201, 0.042417)
                    twistAxis1: Qt.vector3d(0.601553, 0.798831, -0.000001)
                    twistAxis2: Qt.vector3d(0.601553, 0.798831, -0.000001)
                    planeAxis1: Qt.vector3d(0.000001, 0.000001, 0.999998)
                    planeAxis2: Qt.vector3d(0.000001, 0.000001, 0.999998)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 30
                    planeHalfConeAngle: 30
                }
                RagdollPart {
                    id: rightClaw1
                    jointName: "Bone03"
                    mass: 0.2
                    position: Qt.vector3d(0.009539, -0.020895, 0)
                    rotation: Qt.quaternion(0.999999, 0, 0, 0)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0026, -0.0368, 0.0013)
                        shape: CapsuleShape {
                            diameter: 0.0186
                            height: 0.055
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.009539, -0.020895, 0)
                        position2: Qt.vector3d(0.009539, -0.020895, 0)
                        twistAxis1: Qt.vector3d(0, -0.999998, 0)
                        twistAxis2: Qt.vector3d(0, -0.999998, 0)
                        planeAxis1: Qt.vector3d(0, 0, 0.999998)
                        planeAxis2: Qt.vector3d(0, 0, 0.999998)
                        twistMinAngle: -5
                        twistMaxAngle: 5
                        normalHalfConeAngle: 60
                        planeHalfConeAngle: 60
                    }
                    RagdollPart {
                        id: rightClaw2
                        jointName: "Bone08"
                        mass: 0.2
                        position: Qt.vector3d(0.008631, -0.073587, 0)
                        rotation: Qt.quaternion(0.999999, 0, 0, 0)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0, -0.0218, -0.0238)
                            shape: CapsuleShape {
                                diameter: 0.0222
                                height: 0.0356
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.008631, -0.073587, 0)
                            position2: Qt.vector3d(0.008631, -0.073587, 0)
                            twistAxis1: Qt.vector3d(0, -0.999998, 0)
                            twistAxis2: Qt.vector3d(0, -0.999998, 0)
                            planeAxis1: Qt.vector3d(0, 0, 0.999998)
                            planeAxis2: Qt.vector3d(0, 0, 0.999998)
                            twistMinAngle: -5
                            twistMaxAngle: 5
                            normalHalfConeAngle: 30
                            planeHalfConeAngle: 30
                        }
                    }
                }
            }
        }
        RagdollPart {
            id: leftLeg
            jointName: "Bip01 L Leg"
            mass: 0.3
            position: Qt.vector3d(0, 0.057043, 0)
            rotation: Qt.quaternion(0.478782, 0.561829, 0.520353, -0.429359)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0359, -0.0018, 0.0048)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0298
                    height: 0.042
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0.057043, 0)
                position2: Qt.vector3d(0, 0.057043, 0)
                twistAxis1: Qt.vector3d(0.089768, 0.173559, -0.980723)
                twistAxis2: Qt.vector3d(0.089768, 0.173559, -0.980723)
                planeAxis1: Qt.vector3d(0.995836, -0.000001, 0.091151)
                planeAxis2: Qt.vector3d(0.995836, -0.000001, 0.091151)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 45
            }
            RagdollPart {
                id: leftLeg1
                jointName: "Bip01 L Leg1"
                mass: 0.2
                position: Qt.vector3d(0.058205, 0, 0)
                rotation: Qt.quaternion(0.980005, 0, 0, -0.198969)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0321, -0.0014, -0.0029)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0221
                        height: 0.0422
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.058205, 0, 0)
                    position2: Qt.vector3d(0.058205, 0, 0)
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
            mass: 0.3
            position: Qt.vector3d(0, -0.057043, 0)
            rotation: Qt.quaternion(0.561829, 0.478782, 0.429357, -0.520354)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0361, -0.0025, -0.0031)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0297
                    height: 0.0424
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, -0.057043, 0)
                position2: Qt.vector3d(0, -0.057043, 0)
                twistAxis1: Qt.vector3d(0.089768, -0.173562, -0.980723)
                twistAxis2: Qt.vector3d(0.089768, -0.173562, -0.980723)
                planeAxis1: Qt.vector3d(0.995837, -0.000001, 0.091152)
                planeAxis2: Qt.vector3d(0.995837, -0.000001, 0.091152)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 45
            }
            RagdollPart {
                id: rightLeg1
                jointName: "Bip01 R Leg1"
                mass: 0.2
                position: Qt.vector3d(0.058205, 0, 0)
                rotation: Qt.quaternion(0.980006, 0, 0, -0.198969)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0323, -0.0013, 0.0047)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0221
                        height: 0.0425
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.058205, 0, 0)
                    position2: Qt.vector3d(0.058205, 0, 0)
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
