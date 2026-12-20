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
        position: Qt.vector3d(-0.00662437, 0.369827, -0.00311452)
        rotation: Qt.quaternion(0.499988, -0.500012, -0.500012, 0.499988)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(-0.0351, 0.003, -0.0009)
            shape: BoxShape {
                extents: Qt.vector3d(0.1014, 0.1007, 0.1382)
            }
        }
        RagdollPart {
            id: spine
            jointName: "Bip01 Spine"
            mass: 4
            position: Qt.vector3d(0.0155911, -3.30901e-05, 0)
            rotation: Qt.quaternion(0.988968, -2.39835e-06, -8.64806e-07, 0.148129)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0227, 0.0199, 0.0003)
                shape: BoxShape {
                    extents: Qt.vector3d(0.0538, 0.1075, 0.1278)
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.0155911, -3.30901e-05, 0)
                position2: Qt.vector3d(0.0155911, -3.30901e-05, 0)
                twistAxis1: Qt.vector3d(0.956116, 0.29299, 1e-06)
                twistAxis2: Qt.vector3d(0.956116, 0.29299, 1e-06)
                planeAxis1: Qt.vector3d(-2.42106e-06, 4.48758e-06, 1)
                planeAxis2: Qt.vector3d(-2.42106e-06, 4.48758e-06, 1)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
            RagdollPart {
                id: spine1
                jointName: "Bip01 Spine1"
                mass: 4
                position: Qt.vector3d(0.0495315, -3.32966e-05, 0)
                rotation: Qt.quaternion(0.99905, 0.043587, -3.11054e-05, 1.36475e-06)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0238, 0.0079, 0.0012)
                    shape: BoxShape {
                        extents: Qt.vector3d(0.0477, 0.084, 0.165)
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.0495315, -3.32966e-05, 0)
                    position2: Qt.vector3d(0.0495315, -3.32966e-05, 0)
                    twistAxis1: Qt.vector3d(1, 0, 6.22706e-05)
                    twistAxis2: Qt.vector3d(1, 0, 6.22706e-05)
                    planeAxis1: Qt.vector3d(-6.20327e-05, -0.0870911, 0.9962)
                    planeAxis2: Qt.vector3d(-6.20327e-05, -0.0870911, 0.9962)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 20
                    planeHalfConeAngle: 20
                }
                RagdollPart {
                    id: spine2
                    jointName: "Bip01 Spine2"
                    mass: 4
                    position: Qt.vector3d(0.0476261, -3.32817e-05, 0)
                    rotation: Qt.quaternion(0.998479, 0.0523003, -0.000953764, 0.0174241)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0319, 0.0294, -0.0151)
                        shape: BoxShape {
                            extents: Qt.vector3d(0.0638, 0.0819, 0.1562)
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.0476261, -3.32817e-05, 0)
                        position2: Qt.vector3d(0.0476261, -3.32817e-05, 0)
                        twistAxis1: Qt.vector3d(0.999391, 0.0346954, 0.0037272)
                        twistAxis2: Qt.vector3d(0.999391, 0.0346954, 0.0037272)
                        planeAxis1: Qt.vector3d(-8.20553e-05, -0.104475, 0.994528)
                        planeAxis2: Qt.vector3d(-8.20553e-05, -0.104475, 0.994528)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 20
                        planeHalfConeAngle: 20
                    }
                    RagdollPart {
                        id: spine3
                        jointName: "Bip01 Spine3"
                        mass: 5
                        position: Qt.vector3d(0.0476249, -4.05908e-05, 0)
                        rotation: Qt.quaternion(1, 0, 0, 0)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0502, 0.0014, -0.0039)
                            shape: BoxShape {
                                extents: Qt.vector3d(0.137, 0.1451, 0.1855)
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0476249, -4.05908e-05, 0)
                            position2: Qt.vector3d(0.0476249, -4.05908e-05, 0)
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
                            id: head
                            jointName: "Bip01 Head"
                            mass: 4
                            position: Qt.vector3d(0.0763906, -0.000970296, 0)
                            rotation: Qt.quaternion(0.995402, -0.0957216, 0.00337351, -0.000385441)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0277, 0.0104, 0.0142)
                                shape: CapsuleShape {
                                    diameter: 0.1201
                                    height: 0.0384
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0763906, -0.000970296, 0)
                                position2: Qt.vector3d(0.0763906, -0.000970296, 0)
                                twistAxis1: Qt.vector3d(0.999977, -0.00141317, -0.00664222)
                                twistAxis2: Qt.vector3d(0.999977, -0.00141317, -0.00664222)
                                planeAxis1: Qt.vector3d(0.0067898, 0.19056, 0.981652)
                                planeAxis2: Qt.vector3d(0.0067898, 0.19056, 0.981652)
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
                            position: Qt.vector3d(0.0581112, 0, 0.0337714)
                            rotation: Qt.quaternion(0.000307316, 0.632981, -0.000253081, 0.774167)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0288, -0.0007, 0.0093)
                                shape: CapsuleShape {
                                    diameter: 0.0376
                                    height: 0.044
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0581112, 0, 0.0337714)
                                position2: Qt.vector3d(0.0581112, 0, 0.0337714)
                                twistAxis1: Qt.vector3d(-0.19867, 0.000155437, 0.980067)
                                twistAxis2: Qt.vector3d(-0.19867, 0.000155437, 0.980067)
                                planeAxis1: Qt.vector3d(0.980066, -0.000780905, 0.19867)
                                planeAxis2: Qt.vector3d(0.980066, -0.000780905, 0.19867)
                                twistMinAngle: -5
                                twistMaxAngle: 5
                                normalHalfConeAngle: 10
                                planeHalfConeAngle: 10
                            }
                            RagdollPart {
                                id: leftArm1
                                jointName: "Bip01 L Arm1"
                                mass: 2
                                position: Qt.vector3d(0.0523914, 0, 0)
                                rotation: Qt.quaternion(0.818511, -0.0284189, 0.564206, 0.104423)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0776, -0.0025, 0.0023)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.0547
                                        height: 0.1614
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.0523914, 0, 0)
                                    position2: Qt.vector3d(0.0523914, 0, 0)
                                    twistAxis1: Qt.vector3d(0.341535, 0.138874, -0.929552)
                                    twistAxis2: Qt.vector3d(0.341535, 0.138874, -0.929552)
                                    planeAxis1: Qt.vector3d(0.917682, 0.164354, 0.361728)
                                    planeAxis2: Qt.vector3d(0.917682, 0.164354, 0.361728)
                                    twistMinAngle: -30
                                    twistMaxAngle: 30
                                    normalHalfConeAngle: 70
                                    planeHalfConeAngle: 70
                                }
                                RagdollPart {
                                    id: leftArm2
                                    jointName: "Bip01 L Arm2"
                                    mass: 1.5
                                    position: Qt.vector3d(0.175957, 0, 0)
                                    rotation: Qt.quaternion(0.825908, 0, 0, -0.563805)
                                    shape: RotatedTranslatedShape {
                                        position: Qt.vector3d(0.074, -0.0048, -0.0013)
                                        eulerRotation: Qt.vector3d(0, 0, -90)
                                        shape: CapsuleShape {
                                            diameter: 0.0439
                                            height: 0.1041
                                        }
                                    }
                                    constraintToParent: SwingTwistConstraintSettings {
                                        position1: Qt.vector3d(0.175957, 0, 0)
                                        position2: Qt.vector3d(0.175957, 0, 0)
                                        twistAxis1: Qt.vector3d(0.364248, -0.931302, 0)
                                        twistAxis2: Qt.vector3d(0.364248, -0.931302, 0)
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
                                        position: Qt.vector3d(0.147963, 0, 0)
                                        rotation: Qt.quaternion(0.946822, 0.00986904, -0.0709745, -0.313676)
                                        shape: RotatedTranslatedShape {
                                            position: Qt.vector3d(0.0237, -0.0045, 0.0056)
                                            eulerRotation: Qt.vector3d(0, 0, -90)
                                            shape: CapsuleShape {
                                                diameter: 0.0204
                                                height: 0.0387
                                            }
                                        }
                                        constraintToParent: SwingTwistConstraintSettings {
                                            position1: Qt.vector3d(0.147963, 0, 0)
                                            position2: Qt.vector3d(0.147963, 0, 0)
                                            twistAxis1: Qt.vector3d(0.79314, -0.595392, 0.128209)
                                            twistAxis2: Qt.vector3d(0.79314, -0.595392, 0.128209)
                                            planeAxis1: Qt.vector3d(-0.140592, 0.0258376, 0.98973)
                                            planeAxis2: Qt.vector3d(-0.140592, 0.0258376, 0.98973)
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
                            position: Qt.vector3d(0.0581111, 0, -0.0337714)
                            rotation: Qt.quaternion(0.000308816, -0.632981, 0.000250682, 0.774167)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0293, -0.0154, -0.0282)
                                shape: CapsuleShape {
                                    diameter: 0.0564
                                    height: 0.0056
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0581111, 0, -0.0337714)
                                position2: Qt.vector3d(0.0581111, 0, -0.0337714)
                                twistAxis1: Qt.vector3d(-0.198669, 0.000160796, -0.980067)
                                twistAxis2: Qt.vector3d(-0.198669, 0.000160796, -0.980067)
                                planeAxis1: Qt.vector3d(-0.980066, 0.000779089, 0.198669)
                                planeAxis2: Qt.vector3d(-0.980066, 0.000779089, 0.198669)
                                twistMinAngle: -5
                                twistMaxAngle: 5
                                normalHalfConeAngle: 10
                                planeHalfConeAngle: 10
                            }
                            RagdollPart {
                                id: rightArm1
                                jointName: "Bip01 R Arm1"
                                mass: 2
                                position: Qt.vector3d(0.0523913, 0, 0)
                                rotation: Qt.quaternion(0.805181, 0.303086, -0.509396, 0.018404)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0745, -0.0088, -0.0058)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.0557
                                        height: 0.1709
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.0523913, 0, 0)
                                    position2: Qt.vector3d(0.0523913, 0, 0)
                                    twistAxis1: Qt.vector3d(0.480354, -0.279144, 0.831467)
                                    twistAxis2: Qt.vector3d(0.480354, -0.279144, 0.831467)
                                    planeAxis1: Qt.vector3d(-0.809156, -0.506828, 0.29731)
                                    planeAxis2: Qt.vector3d(-0.809156, -0.506828, 0.29731)
                                    twistMinAngle: -30
                                    twistMaxAngle: 30
                                    normalHalfConeAngle: 70
                                    planeHalfConeAngle: 70
                                }
                                RagdollPart {
                                    id: rightArm2
                                    jointName: "Bip01 R Arm2"
                                    mass: 1.5
                                    position: Qt.vector3d(0.175957, 0, 0)
                                    rotation: Qt.quaternion(0.817046, 0, 0, -0.576572)
                                    shape: RotatedTranslatedShape {
                                        position: Qt.vector3d(0.0782, 0.0006, 0.0057)
                                        eulerRotation: Qt.vector3d(0, 0, -90)
                                        shape: CapsuleShape {
                                            diameter: 0.0293
                                            height: 0.1272
                                        }
                                    }
                                    constraintToParent: SwingTwistConstraintSettings {
                                        position1: Qt.vector3d(0.175957, 0, 0)
                                        position2: Qt.vector3d(0.175957, 0, 0)
                                        twistAxis1: Qt.vector3d(0.335129, -0.942172, 0)
                                        twistAxis2: Qt.vector3d(0.335129, -0.942172, 0)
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
                                        position: Qt.vector3d(0.156506, 0, 0)
                                        rotation: Qt.quaternion(0.974433, 0.0460265, 0.0413818, 0.215984)
                                        shape: RotatedTranslatedShape {
                                            position: Qt.vector3d(0.0237, -0.0045, 0.0056)
                                            eulerRotation: Qt.vector3d(0, 0, -90)
                                            shape: CapsuleShape {
                                                diameter: 0.0204
                                                height: 0.0387
                                            }
                                        }
                                        constraintToParent: SwingTwistConstraintSettings {
                                            position1: Qt.vector3d(0.156506, 0, 0)
                                            position2: Qt.vector3d(0.156506, 0, 0)
                                            twistAxis1: Qt.vector3d(0.903277, 0.424733, -0.0607656)
                                            twistAxis2: Qt.vector3d(0.903277, 0.424733, -0.0607656)
                                            planeAxis1: Qt.vector3d(0.10053, -0.0718239, 0.992338)
                                            planeAxis2: Qt.vector3d(0.10053, -0.0718239, 0.992338)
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
            position: Qt.vector3d(0, 0, 0.044478)
            rotation: Qt.quaternion(7.04305e-07, 0.154026, 0.988067, -6.15829e-07)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0916, -0.0179, 0.0043)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0699
                    height: 0.1134
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, 0.044478)
                position2: Qt.vector3d(0, 0, 0.044478)
                twistAxis1: Qt.vector3d(-0.952552, 0.304376, -1.58151e-06)
                twistAxis2: Qt.vector3d(-0.952552, 0.304376, -1.58151e-06)
                planeAxis1: Qt.vector3d(1.20209e-06, -1.43392e-06, -1)
                planeAxis2: Qt.vector3d(1.20209e-06, -1.43392e-06, -1)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: leftLeg1
                jointName: "Bip01 L Leg1"
                mass: 3.5
                position: Qt.vector3d(0.183287, 0, 0)
                rotation: Qt.quaternion(0.982525, 0, 0, -0.18613)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0916, -0.0187, -0.0023)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0612
                        height: 0.1221
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.183287, 0, 0)
                    position2: Qt.vector3d(0.183287, 0, 0)
                    twistAxis1: Qt.vector3d(0.930711, -0.365755, 0)
                    twistAxis2: Qt.vector3d(0.930711, -0.365755, 0)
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
                    position: Qt.vector3d(0.183287, 0, 0)
                    rotation: Qt.quaternion(0.999469, 0, 0, 0.0325757)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0047, 0.0263, -0.0086)
                        shape: CapsuleShape {
                            diameter: 0.0341
                            height: 0.0759
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.183287, 0, 0)
                        position2: Qt.vector3d(0.183287, 0, 0)
                        twistAxis1: Qt.vector3d(0.997878, 0.0651168, 0)
                        twistAxis2: Qt.vector3d(0.997878, 0.0651168, 0)
                        planeAxis1: Qt.vector3d(0, 0, 1)
                        planeAxis2: Qt.vector3d(0, 0, 1)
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
            position: Qt.vector3d(0, 0, -0.044478)
            rotation: Qt.quaternion(0.00355448, 0.0577146, 0.994491, -0.087433)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0916, -0.0189, -0.0082)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0733
                    height: 0.11
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, -0.044478)
                position2: Qt.vector3d(0, 0, -0.044478)
                twistAxis1: Qt.vector3d(-0.993313, 0.114172, -0.0171621)
                twistAxis2: Qt.vector3d(-0.993313, 0.114172, -0.0171621)
                planeAxis1: Qt.vector3d(-0.00302252, -0.174313, -0.984686)
                planeAxis2: Qt.vector3d(-0.00302252, -0.174313, -0.984686)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: rightLeg1
                jointName: "Bip01 R Leg1"
                mass: 3.5
                position: Qt.vector3d(0.183287, 0, 0)
                rotation: Qt.quaternion(0.982525, 0, 0, -0.18613)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0916, -0.0202, -0.0027)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0603
                        height: 0.123
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.183287, 0, 0)
                    position2: Qt.vector3d(0.183287, 0, 0)
                    twistAxis1: Qt.vector3d(0.930711, -0.365755, 0)
                    twistAxis2: Qt.vector3d(0.930711, -0.365755, 0)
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
                    position: Qt.vector3d(0.183287, 0, 0)
                    rotation: Qt.quaternion(0.987854, -0.0865918, -0.0127664, 0.128388)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0046, 0.0264, -0.0016)
                        shape: CapsuleShape {
                            diameter: 0.0341
                            height: 0.0762
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.183287, 0, 0)
                        position2: Qt.vector3d(0.183287, 0, 0)
                        twistAxis1: Qt.vector3d(0.966707, 0.255868, 0.00298798)
                        twistAxis2: Qt.vector3d(0.966707, 0.255868, 0.00298798)
                        planeAxis1: Qt.vector3d(-0.0474574, 0.167802, 0.984678)
                        planeAxis2: Qt.vector3d(-0.0474574, 0.167802, 0.984678)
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
