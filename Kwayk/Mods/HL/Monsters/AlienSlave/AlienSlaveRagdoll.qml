// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

Ragdoll {
    id: root

    readonly property string headJoint: head.jointName
    readonly property string pelvisJoint: pelvis.jointName

    motionType: Body.Kinematic
    motionQuality: Body.LinearCast

    parts: [
        pelvis,
        spine,
        spine1,
        spine2,
        spine3,
        head,
        leftArm,
        leftArm1,
        leftArm2,
        leftHand,
        rightArm,
        rightArm1,
        rightArm2,
        rightHand,
        leftLeg,
        leftLeg1,
        leftFoot,
        rightLeg,
        rightLeg1,
        rightFoot
    ]

    RagdollPart {
        id: pelvis
        jointName: "Bip01 Pelvis"
        mass: 8
        position: Qt.vector3d(0.020972, 0.351537, 0.00786211)
        rotation: Qt.quaternion(0.559599, -0.437265, -0.554749, 0.433477)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(0.0001, -0.0175, 0.0019)
            shape: BoxShape {
                extents: Qt.vector3d(0.1264, 0.1397, 0.149)
            }
        }
        RagdollPart {
            id: spine
            jointName: "Bip01 Spine"
            mass: 4
            position: Qt.vector3d(0.0341651, -0.00970599, 0.000273503)
            rotation: Qt.quaternion(0.925078, 0.0955995, -0.0423434, 0.3651)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0308, -0.0046, 0.0042)
                shape: BoxShape {
                    extents: Qt.vector3d(0.0615, 0.1112, 0.0986)
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.0341651, -0.00970599, 0.000273503)
                position2: Qt.vector3d(0.0341651, -0.00970599, 0.000273503)
                twistAxis1: Qt.vector3d(0.729818, 0.667396, 0.148149)
                twistAxis2: Qt.vector3d(0.729818, 0.667396, 0.148149)
                planeAxis1: Qt.vector3d(-0.00853514, -0.207793, 0.978136)
                planeAxis2: Qt.vector3d(-0.00853514, -0.207793, 0.978136)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
            RagdollPart {
                id: spine1
                jointName: "Bip01 Spine1"
                mass: 4
                position: Qt.vector3d(0.0615089, -4.76837e-05, 0)
                rotation: Qt.quaternion(0.988374, 0, 0, 0.152042)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0309, -0.0075, 0.0033)
                    shape: BoxShape {
                        extents: Qt.vector3d(0.0618, 0.0149, 0.1161)
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.0615089, -4.76837e-05, 0)
                    position2: Qt.vector3d(0.0615089, -4.76837e-05, 0)
                    twistAxis1: Qt.vector3d(0.953766, 0.300549, 9.92644e-07)
                    twistAxis2: Qt.vector3d(0.953766, 0.300549, 9.92644e-07)
                    planeAxis1: Qt.vector3d(-9.44506e-07, 0, 1)
                    planeAxis2: Qt.vector3d(-9.44506e-07, 0, 1)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 20
                    planeHalfConeAngle: 20
                }
                RagdollPart {
                    id: spine2
                    jointName: "Bip01 Spine2"
                    mass: 4
                    position: Qt.vector3d(0.0618177, -6.27637e-05, 0)
                    rotation: Qt.quaternion(0.986263, 0.00859498, -0.00144289, 0.164952)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0441, -0.0082, 0.0013)
                        shape: BoxShape {
                            extents: Qt.vector3d(0.0882, 0.1844, 0.2632)
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.0618177, -6.27637e-05, 0)
                        position2: Qt.vector3d(0.0618177, -6.27637e-05, 0)
                        twistAxis1: Qt.vector3d(0.945578, 0.325347, 0.00568166)
                        twistAxis2: Qt.vector3d(0.945578, 0.325347, 0.00568166)
                        planeAxis1: Qt.vector3d(-1.06198e-05, -0.0174298, 0.999848)
                        planeAxis2: Qt.vector3d(-1.06198e-05, -0.0174298, 0.999848)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 20
                        planeHalfConeAngle: 20
                    }
                    RagdollPart {
                        id: spine3
                        jointName: "Bip01 Spine3"
                        mass: 5
                        position: Qt.vector3d(0.0803538, -6.6489e-05, 0)
                        rotation: Qt.quaternion(0.967851, -0.0253214, 0.00656653, 0.25016)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0532, -0.0086, 0.0029)
                            shape: BoxShape {
                                extents: Qt.vector3d(0.1064, 0.2443, 0.2694)
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0803538, -6.6489e-05, 0)
                            position2: Qt.vector3d(0.0803538, -6.6489e-05, 0)
                            twistAxis1: Qt.vector3d(0.874754, 0.483903, -0.0253797)
                            twistAxis2: Qt.vector3d(0.874754, 0.483903, -0.0253797)
                            planeAxis1: Qt.vector3d(4.20424e-05, 0.0523001, 0.998631)
                            planeAxis2: Qt.vector3d(4.20424e-05, 0.0523001, 0.998631)
                            twistMinAngle: -10
                            twistMaxAngle: 10
                            normalHalfConeAngle: 20
                            planeHalfConeAngle: 20
                        }
                        RagdollPart {
                            id: head
                            jointName: "Bip01 Head"
                            mass: 4
                            position: Qt.vector3d(0.152156, -0.00498051, 0.0036784)
                            rotation: Qt.quaternion(0.993354, 0.0645608, 0.0936129, 0.0177833)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0569, 0.0203, 0.0021)
                                eulerRotation: Qt.vector3d(90, 0, 0)
                                shape: CapsuleShape {
                                    diameter: 0.1138
                                    height: 0.0452
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.152156, -0.00498051, 0.0036784)
                                position2: Qt.vector3d(0.152156, -0.00498051, 0.0036784)
                                twistAxis1: Qt.vector3d(0.981841, 0.0474176, -0.183685)
                                twistAxis2: Qt.vector3d(0.981841, 0.0474176, -0.183685)
                                planeAxis1: Qt.vector3d(0.188278, -0.124934, 0.974137)
                                planeAxis2: Qt.vector3d(0.188278, -0.124934, 0.974137)
                                twistMinAngle: -20
                                twistMaxAngle: 20
                                normalHalfConeAngle: 35
                                planeHalfConeAngle: 35
                            }
                        }
                        RagdollPart {
                            id: leftArm
                            jointName: "Bip01 L Arm"
                            mass: 1
                            position: Qt.vector3d(0.013247, 0.0294896, 0.035252)
                            rotation: Qt.quaternion(0.00030686, 0.632973, -0.000258815, 0.774174)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0418, 0.0094, -0.0344)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.0188
                                    height: 0.0648
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.013247, 0.0294896, 0.035252)
                                position2: Qt.vector3d(0.013247, 0.0294896, 0.035252)
                                twistAxis1: Qt.vector3d(-0.198691, 0.00014748, 0.980062)
                                twistAxis2: Qt.vector3d(-0.198691, 0.00014748, 0.980062)
                                planeAxis1: Qt.vector3d(0.980062, -0.000789204, 0.198691)
                                planeAxis2: Qt.vector3d(0.980062, -0.000789204, 0.198691)
                                twistMinAngle: -5
                                twistMaxAngle: 5
                                normalHalfConeAngle: 10
                                planeHalfConeAngle: 10
                            }
                            RagdollPart {
                                id: leftArm1
                                jointName: "Bip01 L Arm1"
                                mass: 2
                                position: Qt.vector3d(0.0835607, 0, 0)
                                rotation: Qt.quaternion(0.793153, -0.348176, 0.421151, -0.268913)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.1115, -0.0125, -0.0079)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.0688
                                        height: 0.1543
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.0835607, 0, 0)
                                    position2: Qt.vector3d(0.0835607, 0, 0)
                                    twistAxis1: Qt.vector3d(0.500636, -0.719847, -0.480816)
                                    twistAxis2: Qt.vector3d(0.500636, -0.719847, -0.480816)
                                    planeAxis1: Qt.vector3d(0.855332, 0.325808, 0.402811)
                                    planeAxis2: Qt.vector3d(0.855332, 0.325808, 0.402811)
                                    twistMinAngle: -30
                                    twistMaxAngle: 30
                                    normalHalfConeAngle: 70
                                    planeHalfConeAngle: 70
                                }
                                RagdollPart {
                                    id: leftArm2
                                    jointName: "Bip01 L Arm2"
                                    mass: 1.5
                                    position: Qt.vector3d(0.223142, 0, 0)
                                    rotation: Qt.quaternion(0.457639, 0, 0, -0.889138)
                                    shape: RotatedTranslatedShape {
                                        position: Qt.vector3d(0.0749, -0.0054, 0.0009)
                                        eulerRotation: Qt.vector3d(0, 0, -90)
                                        shape: CapsuleShape {
                                            diameter: 0.0702
                                            height: 0.0795
                                        }
                                    }
                                    constraintToParent: SwingTwistConstraintSettings {
                                        position1: Qt.vector3d(0.223142, 0, 0)
                                        position2: Qt.vector3d(0.223142, 0, 0)
                                        twistAxis1: Qt.vector3d(-0.581133, -0.813809, 0)
                                        twistAxis2: Qt.vector3d(-0.581133, -0.813809, 0)
                                        planeAxis1: Qt.vector3d(0, 0, 1)
                                        planeAxis2: Qt.vector3d(0, 0, 1)
                                        twistMinAngle: -10
                                        twistMaxAngle: 10
                                        normalHalfConeAngle: 80
                                        planeHalfConeAngle: 15
                                    }
                                    RagdollPart {
                                        id: leftHand
                                        jointName: "Bip01 L Hand"
                                        mass: 0.5
                                        position: Qt.vector3d(0.134664, 0, 0)
                                        rotation: Qt.quaternion(0.941628, -0.300954, -0.0176995, -0.149836)
                                        shape: RotatedTranslatedShape {
                                            position: Qt.vector3d(0.039, 0.0032, 0.001)
                                            eulerRotation: Qt.vector3d(0, 0, -90)
                                            shape: CapsuleShape {
                                                diameter: 0.0439
                                                height: 0.0341
                                            }
                                        }
                                        constraintToParent: SwingTwistConstraintSettings {
                                            position1: Qt.vector3d(0.134664, 0, 0)
                                            position2: Qt.vector3d(0.134664, 0, 0)
                                            twistAxis1: Qt.vector3d(0.954472, -0.271526, 0.12352)
                                            twistAxis2: Qt.vector3d(0.954472, -0.271526, 0.12352)
                                            planeAxis1: Qt.vector3d(0.0568548, 0.572077, 0.818227)
                                            planeAxis2: Qt.vector3d(0.0568548, 0.572077, 0.818227)
                                            twistMinAngle: -10
                                            twistMaxAngle: 10
                                            normalHalfConeAngle: 40
                                            planeHalfConeAngle: 20
                                        }
                                    }
                                }
                            }
                        }
                        RagdollPart {
                            id: rightArm
                            jointName: "Bip01 R Arm"
                            mass: 1
                            position: Qt.vector3d(0.0155368, 0.0297953, -0.0310125)
                            rotation: Qt.quaternion(0.000220489, -0.806568, 0.000286854, 0.591141)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0421, 0.0094, 0.0355)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.0187
                                    height: 0.0655
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0155368, 0.0297953, -0.0310125)
                                position2: Qt.vector3d(0.0155368, 0.0297953, -0.0310125)
                                twistAxis1: Qt.vector3d(0.301105, -0.000202054, -0.953591)
                                twistAxis2: Qt.vector3d(0.301105, -0.000202054, -0.953591)
                                planeAxis1: Qt.vector3d(-0.953591, 0.000694821, -0.301106)
                                planeAxis2: Qt.vector3d(-0.953591, 0.000694821, -0.301106)
                                twistMinAngle: -5
                                twistMaxAngle: 5
                                normalHalfConeAngle: 10
                                planeHalfConeAngle: 10
                            }
                            RagdollPart {
                                id: rightArm1
                                jointName: "Bip01 R Arm1"
                                mass: 2
                                position: Qt.vector3d(0.0835607, 0, 0)
                                rotation: Qt.quaternion(0.57708, 0.651865, -0.314973, -0.377946)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.1115, -0.0108, 0.0103)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.0691
                                        height: 0.154
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.0835607, 0, 0)
                                    position2: Qt.vector3d(0.0835607, 0, 0)
                                    twistAxis1: Qt.vector3d(0.515898, -0.84685, -0.12921)
                                    twistAxis2: Qt.vector3d(0.515898, -0.84685, -0.12921)
                                    planeAxis1: Qt.vector3d(-0.856268, -0.514271, -0.0482714)
                                    planeAxis2: Qt.vector3d(-0.856268, -0.514271, -0.0482714)
                                    twistMinAngle: -30
                                    twistMaxAngle: 30
                                    normalHalfConeAngle: 70
                                    planeHalfConeAngle: 70
                                }
                                RagdollPart {
                                    id: rightArm2
                                    jointName: "Bip01 R Arm2"
                                    mass: 1.5
                                    position: Qt.vector3d(0.223142, 0, 0)
                                    rotation: Qt.quaternion(0.792079, 0, 0, -0.610419)
                                    shape: RotatedTranslatedShape {
                                        position: Qt.vector3d(0.0759, -0.0016, 0.0025)
                                        eulerRotation: Qt.vector3d(0, 0, -90)
                                        shape: CapsuleShape {
                                            diameter: 0.0699
                                            height: 0.0828
                                        }
                                    }
                                    constraintToParent: SwingTwistConstraintSettings {
                                        position1: Qt.vector3d(0.223142, 0, 0)
                                        position2: Qt.vector3d(0.223142, 0, 0)
                                        twistAxis1: Qt.vector3d(0.254778, -0.967, 0)
                                        twistAxis2: Qt.vector3d(0.254778, -0.967, 0)
                                        planeAxis1: Qt.vector3d(0, 0, 1)
                                        planeAxis2: Qt.vector3d(0, 0, 1)
                                        twistMinAngle: -10
                                        twistMaxAngle: 10
                                        normalHalfConeAngle: 80
                                        planeHalfConeAngle: 15
                                    }
                                    RagdollPart {
                                        id: rightHand
                                        jointName: "Bip01 R Hand"
                                        mass: 0.5
                                        position: Qt.vector3d(0.134664, 0, 0)
                                        rotation: Qt.quaternion(0.813383, 0.489316, 0.0488879, 0.310785)
                                        shape: RotatedTranslatedShape {
                                            position: Qt.vector3d(0.0377, 0.0037, 0.0012)
                                            eulerRotation: Qt.vector3d(0, 0, -90)
                                            shape: CapsuleShape {
                                                diameter: 0.0442
                                                height: 0.0312
                                            }
                                        }
                                        constraintToParent: SwingTwistConstraintSettings {
                                            position1: Qt.vector3d(0.134664, 0, 0)
                                            position2: Qt.vector3d(0.134664, 0, 0)
                                            twistAxis1: Qt.vector3d(0.802045, 0.553418, 0.224615)
                                            twistAxis2: Qt.vector3d(0.802045, 0.553418, 0.224615)
                                            planeAxis1: Qt.vector3d(0.383674, -0.765616, 0.516359)
                                            planeAxis2: Qt.vector3d(0.383674, -0.765616, 0.516359)
                                            twistMinAngle: -10
                                            twistMaxAngle: 10
                                            normalHalfConeAngle: 40
                                            planeHalfConeAngle: 20
                                        }
                                    }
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
            mass: 5
            position: Qt.vector3d(0, 0, 0.0635338)
            rotation: Qt.quaternion(0.501406, -0.0250187, 0.00905371, -0.864803)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0728, -0.005, 0.0048)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0797
                    height: 0.145
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, 0.0635338)
                position2: Qt.vector3d(0, 0, 0.0635338)
                twistAxis1: Qt.vector3d(-0.495932, -0.867688, 0.0341933)
                twistAxis2: Qt.vector3d(-0.495932, -0.867688, 0.0341933)
                planeAxis1: Qt.vector3d(0.0523517, 0.0094297, 0.998584)
                planeAxis2: Qt.vector3d(0.0523517, 0.0094297, 0.998584)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: leftLeg1
                jointName: "Bip01 L Leg1"
                mass: 3.5
                position: Qt.vector3d(0.185077, 0, 0)
                rotation: Qt.quaternion(0.92145, 0, 0, -0.388497)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0638, 0.0038, -0.0007)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0404
                        height: 0.1001
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.185077, 0, 0)
                    position2: Qt.vector3d(0.185077, 0, 0)
                    twistAxis1: Qt.vector3d(0.69814, -0.715961, 0)
                    twistAxis2: Qt.vector3d(0.69814, -0.715961, 0)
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
                    mass: 1
                    position: Qt.vector3d(0.134114, 0, 0)
                    rotation: Qt.quaternion(0.122681, 0.992131, 0.008451, -0.0235408)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0407, 0.0303, -0.0095)
                        shape: CapsuleShape {
                            diameter: 0.0925
                            height: 0.0245
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.134114, 0, 0)
                        position2: Qt.vector3d(0.134114, 0, 0)
                        twistAxis1: Qt.vector3d(0.998749, 0.010993, -0.0487847)
                        twistAxis2: Qt.vector3d(0.998749, 0.010993, -0.0487847)
                        planeAxis1: Qt.vector3d(-0.0446376, -0.243829, -0.96879)
                        planeAxis2: Qt.vector3d(-0.0446376, -0.243829, -0.96879)
                        twistMinAngle: -2
                        twistMaxAngle: 2
                        normalHalfConeAngle: 15
                        planeHalfConeAngle: 10
                    }
                }
            }
        }
        RagdollPart {
            id: rightLeg
            jointName: "Bip01 R Leg"
            mass: 5
            position: Qt.vector3d(0, 0, -0.0635338)
            rotation: Qt.quaternion(0.0288143, -0.00937628, 0.00052542, -0.999541)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0722, -0.0058, -0.0053)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0798
                    height: 0.146
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, -0.0635338)
                position2: Qt.vector3d(0, 0, -0.0635338)
                twistAxis1: Qt.vector3d(-0.998164, -0.057612, 0.0187137)
                twistAxis2: Qt.vector3d(-0.998164, -0.057612, 0.0187137)
                planeAxis1: Qt.vector3d(0.0187742, -0.000510015, 0.999824)
                planeAxis2: Qt.vector3d(0.0187742, -0.000510015, 0.999824)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: rightLeg1
                jointName: "Bip01 R Leg1"
                mass: 3.5
                position: Qt.vector3d(0.185077, 0, 0)
                rotation: Qt.quaternion(0.926154, 0, 0, -0.377145)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0643, -0.0031, 0.0001)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0403
                        height: 0.0992
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.185077, 0, 0)
                    position2: Qt.vector3d(0.185077, 0, 0)
                    twistAxis1: Qt.vector3d(0.715523, -0.698589, 0)
                    twistAxis2: Qt.vector3d(0.715523, -0.698589, 0)
                    planeAxis1: Qt.vector3d(0, 0, 1)
                    planeAxis2: Qt.vector3d(0, 0, 1)
                    twistMinAngle: -2
                    twistMaxAngle: 2
                    normalHalfConeAngle: 70
                    planeHalfConeAngle: 5
                }
                RagdollPart {
                    id: rightFoot
                    jointName: "Bip01 R Foot"
                    mass: 1
                    position: Qt.vector3d(0.134114, 0, 0)
                    rotation: Qt.quaternion(0.0850833, -0.888593, -0.446626, 0.0607355)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0406, 0.0292, 0.01)
                        shape: CapsuleShape {
                            diameter: 0.092
                            height: 0.0298
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.134114, 0, 0)
                        position2: Qt.vector3d(0.134114, 0, 0)
                        twistAxis1: Qt.vector3d(0.593673, 0.804072, -0.0319374)
                        twistAxis2: Qt.vector3d(0.593673, 0.804072, -0.0319374)
                        planeAxis1: Qt.vector3d(-0.183939, 0.0969567, -0.978144)
                        planeAxis2: Qt.vector3d(-0.183939, 0.0969567, -0.978144)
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
