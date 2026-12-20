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
        spine1,
        spine2,
        spine3,
        neck,
        head,
        leftArm1,
        leftArm2,
        rightArm1,
        rightArm2,
        leftLeg,
        leftLeg1,
        leftFoot
    ]

    RagdollPart {
        id: spine
        jointName: "Bip01 Spine"
        mass: 4
        position: Qt.vector3d(-0.000290405, 0.268676, 0.128756)
        rotation: Qt.quaternion(0.0891868, -0.701479, -0.0891952, 0.701439)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(0.0336, -0.024, -0.0007)
            shape: BoxShape {
                extents: Qt.vector3d(0.0751, 0.1336, 0.1454)
            }
        }
        RagdollPart {
            id: spine1
            jointName: "Bip01 Spine1"
            mass: 2
            position: Qt.vector3d(0.0711681, -5.51939e-05, 0)
            rotation: Qt.quaternion(0.993577, 0, 0, 0.113157)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0192, -0.0201, -0.0007)
                shape: BoxShape {
                    extents: Qt.vector3d(0.104, 0.178, 0.1768)
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.0711681, -5.51939e-05, 0)
                position2: Qt.vector3d(0.0711681, -5.51939e-05, 0)
                twistAxis1: Qt.vector3d(0.974391, 0.22486, 1e-06)
                twistAxis2: Qt.vector3d(0.974391, 0.22486, 1e-06)
                planeAxis1: Qt.vector3d(-9.74394e-07, 0, 1)
                planeAxis2: Qt.vector3d(-9.74394e-07, 0, 1)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
            RagdollPart {
                id: spine2
                jointName: "Bip01 Spine2"
                mass: 2
                position: Qt.vector3d(0.0711573, -5.66244e-05, 0)
                rotation: Qt.quaternion(0.999848, 0, 0, 0.0174436)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0217, -0.0182, -0.0007)
                    shape: BoxShape {
                        extents: Qt.vector3d(0.099, 0.2384, 0.1831)
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.0711573, -5.66244e-05, 0)
                    position2: Qt.vector3d(0.0711573, -5.66244e-05, 0)
                    twistAxis1: Qt.vector3d(0.999391, 0.0348819, 0)
                    twistAxis2: Qt.vector3d(0.999391, 0.0348819, 0)
                    planeAxis1: Qt.vector3d(0, 0, 1)
                    planeAxis2: Qt.vector3d(0, 0, 1)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 20
                    planeHalfConeAngle: 20
                }
                RagdollPart {
                    id: spine3
                    jointName: "Bip01 Spine3"
                    mass: 3
                    position: Qt.vector3d(0.0711558, -4.72069e-05, 0)
                    rotation: Qt.quaternion(0.999991, 0, 0, 0.00435135)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0288, -0.0145, -0.0007)
                        shape: BoxShape {
                            extents: Qt.vector3d(0.1127, 0.2803, 0.2492)
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.0711558, -4.72069e-05, 0)
                        position2: Qt.vector3d(0.0711558, -4.72069e-05, 0)
                        twistAxis1: Qt.vector3d(0.999962, 0.00870261, 0)
                        twistAxis2: Qt.vector3d(0.999962, 0.00870261, 0)
                        planeAxis1: Qt.vector3d(0, 0, 1)
                        planeAxis2: Qt.vector3d(0, 0, 1)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 20
                        planeHalfConeAngle: 20
                    }
                    RagdollPart {
                        id: neck
                        jointName: "Bip01 Neck"
                        mass: 1
                        position: Qt.vector3d(0.0592961, -1.50204e-05, 0)
                        rotation: Qt.quaternion(1, 0, 0, 0)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(-0.0051, -0.0387, -0.0016)
                            shape: BoxShape {
                                extents: Qt.vector3d(0.0479, 0.0774, 0.2411)
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0592961, -1.50204e-05, 0)
                            position2: Qt.vector3d(0.0592961, -1.50204e-05, 0)
                            twistAxis1: Qt.vector3d(1, 0, 0)
                            twistAxis2: Qt.vector3d(1, 0, 0)
                            planeAxis1: Qt.vector3d(0, 0, 1)
                            planeAxis2: Qt.vector3d(0, 0, 1)
                            twistMinAngle: -10
                            twistMaxAngle: 10
                            normalHalfConeAngle: 30
                            planeHalfConeAngle: 30
                        }
                        RagdollPart {
                            id: head
                            jointName: "Bip01 Head"
                            mass: 3
                            position: Qt.vector3d(0.0188741, 0, 0)
                            rotation: Qt.quaternion(0.700924, -6.82456e-07, 2.83448e-06, -0.713236)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0272, 0.0417, -0.0008)
                                shape: BoxShape {
                                    extents: Qt.vector3d(0.265, 0.1061, 0.2371)
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0188741, 0, 0)
                                position2: Qt.vector3d(0.0188741, 0, 0)
                                twistAxis1: Qt.vector3d(-0.0174111, -0.999848, -3.00001e-06)
                                twistAxis2: Qt.vector3d(-0.0174111, -0.999848, -3.00001e-06)
                                planeAxis1: Qt.vector3d(4.94701e-06, -3.08661e-06, 1)
                                planeAxis2: Qt.vector3d(4.94701e-06, -3.08661e-06, 1)
                                twistMinAngle: -20
                                twistMaxAngle: 20
                                normalHalfConeAngle: 35
                                planeHalfConeAngle: 35
                            }
                        }
                        RagdollPart {
                            id: leftArm1
                            jointName: "Bip01 L Arm1"
                            mass: 1.5
                            position: Qt.vector3d(-0.0129664, 2.50492e-05, 0.107942)
                            rotation: Qt.quaternion(0.642645, 0.00430633, -0.0168331, 0.765967)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0941, 0.019, 0.0183)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.0698
                                    height: 0.1271
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(-0.0129664, 2.50492e-05, 0.107942)
                                position2: Qt.vector3d(-0.0129664, 2.50492e-05, 0.107942)
                                twistAxis1: Qt.vector3d(-0.173978, 0.984345, 0.0282324)
                                twistAxis2: Qt.vector3d(-0.173978, 0.984345, 0.0282324)
                                planeAxis1: Qt.vector3d(-0.0150384, -0.0313221, 0.999396)
                                planeAxis2: Qt.vector3d(-0.0150384, -0.0313221, 0.999396)
                                twistMinAngle: -30
                                twistMaxAngle: 30
                                normalHalfConeAngle: 70
                                planeHalfConeAngle: 70
                            }
                            RagdollPart {
                                id: leftArm2
                                jointName: "Bip01 L Arm2"
                                mass: 1
                                position: Qt.vector3d(0.192561, 0, 0)
                                rotation: Qt.quaternion(0.979875, 0, 0, -0.199613)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0497, 0.005, 0.0071)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.0396
                                        height: 0.0598
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.192561, 0, 0)
                                    position2: Qt.vector3d(0.192561, 0, 0)
                                    twistAxis1: Qt.vector3d(0.920309, -0.391191, 0)
                                    twistAxis2: Qt.vector3d(0.920309, -0.391191, 0)
                                    planeAxis1: Qt.vector3d(0, 0, 1)
                                    planeAxis2: Qt.vector3d(0, 0, 1)
                                    twistMinAngle: -10
                                    twistMaxAngle: 10
                                    normalHalfConeAngle: 80
                                    planeHalfConeAngle: 15
                                }
                            }
                        }
                        RagdollPart {
                            id: rightArm1
                            jointName: "Bip01 R Arm1"
                            mass: 1.5
                            position: Qt.vector3d(-0.0129664, 2.56668e-05, -0.107942)
                            rotation: Qt.quaternion(0.638863, -0.0260372, 0.0392537, 0.767877)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0963, 0.0196, -0.0202)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.0711
                                    height: 0.1215
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(-0.0129664, 2.56668e-05, -0.107942)
                                position2: Qt.vector3d(-0.0129664, 2.56668e-05, -0.107942)
                                twistAxis1: Qt.vector3d(-0.182352, 0.979093, -0.0901423)
                                twistAxis2: Qt.vector3d(-0.182352, 0.979093, -0.0901423)
                                planeAxis1: Qt.vector3d(0.0101687, 0.0935525, 0.995562)
                                planeAxis2: Qt.vector3d(0.0101687, 0.0935525, 0.995562)
                                twistMinAngle: -30
                                twistMaxAngle: 30
                                normalHalfConeAngle: 70
                                planeHalfConeAngle: 70
                            }
                            RagdollPart {
                                id: rightArm2
                                jointName: "Bip01 R Arm2"
                                mass: 1
                                position: Qt.vector3d(0.192561, 0, 0)
                                rotation: Qt.quaternion(0.979252, 0, 0, -0.202647)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0496, 0.0056, -0.0083)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.0396
                                        height: 0.0596
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.192561, 0, 0)
                                    position2: Qt.vector3d(0.192561, 0, 0)
                                    twistAxis1: Qt.vector3d(0.917868, -0.396885, 0)
                                    twistAxis2: Qt.vector3d(0.917868, -0.396885, 0)
                                    planeAxis1: Qt.vector3d(0, 0, 1)
                                    planeAxis2: Qt.vector3d(0, 0, 1)
                                    twistMinAngle: -10
                                    twistMaxAngle: 10
                                    normalHalfConeAngle: 80
                                    planeHalfConeAngle: 15
                                }
                            }
                        }
                    }
                }
            }
        }
        RagdollPart {
            id: leftLeg
            jointName: "Bip01 L Leg"
            mass: 2
            position: Qt.vector3d(-0.042025, 0.00223894, 0.0366328)
            rotation: Qt.quaternion(0.0346458, -0.613037, -0.788951, -0.0232885)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0689, -0.014, 0.0377)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.1084
                    height: 0.0376
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(-0.042025, 0.00223894, 0.0366328)
                position2: Qt.vector3d(-0.042025, 0.00223894, 0.0366328)
                twistAxis1: Qt.vector3d(-0.245971, 0.965698, 0.083221)
                twistAxis2: Qt.vector3d(-0.245971, 0.965698, 0.083221)
                planeAxis1: Qt.vector3d(-0.0261143, 0.0792252, -0.996515)
                planeAxis2: Qt.vector3d(-0.0261143, 0.0792252, -0.996515)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: leftLeg1
                jointName: "Bip01 L Leg1"
                mass: 1.5
                position: Qt.vector3d(0.141911, 0, 0)
                rotation: Qt.quaternion(0.997411, 0, 0, -0.0719079)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0474, 0.0032, 0.0242)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0363
                        height: 0.0585
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.141911, 0, 0)
                    position2: Qt.vector3d(0.141911, 0, 0)
                    twistAxis1: Qt.vector3d(0.989659, -0.143444, 0)
                    twistAxis2: Qt.vector3d(0.989659, -0.143444, 0)
                    planeAxis1: Qt.vector3d(0, 0, 1)
                    planeAxis2: Qt.vector3d(0, 0, 1)
                    twistMinAngle: -2
                    twistMaxAngle: 2
                    normalHalfConeAngle: 70
                    planeHalfConeAngle: 5
                }
                RagdollPart {
                    id: leftFoot
                    jointName: "Bip01 L Foot"
                    mass: 0.5
                    position: Qt.vector3d(0.0948309, 0, 0)
                    rotation: Qt.quaternion(0.99666, 0.000148769, -0.041765, 0.0701734)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0097, 0.0228, 0.0262)
                        eulerRotation: Qt.vector3d(90, 0, 0)
                        shape: CapsuleShape {
                            diameter: 0.0248
                            height: 0.0275
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.0948309, 0, 0)
                        position2: Qt.vector3d(0.0948309, 0, 0)
                        twistAxis1: Qt.vector3d(0.986663, 0.139866, 0.0832719)
                        twistAxis2: Qt.vector3d(0.986663, 0.139866, 0.0832719)
                        planeAxis1: Qt.vector3d(-0.0832301, -0.00615813, 0.996511)
                        planeAxis2: Qt.vector3d(-0.0832301, -0.00615813, 0.996511)
                        twistMinAngle: -2
                        twistMaxAngle: 2
                        normalHalfConeAngle: 15
                        planeHalfConeAngle: 10
                    }
                }
            }
        }
    }
}
