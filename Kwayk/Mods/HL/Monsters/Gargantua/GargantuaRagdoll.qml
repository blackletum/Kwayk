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
    disableOverlappingPartCollisions: true

    parts: [
        pelvis,
        leftLeg,
        leftLeg1,
        leftFoot,
        rightLeg,
        rightLeg1,
        rightFoot,
        spine,
        spine1,
        spine2,
        spine3,
        spine4,
        head,
        leftArm,
        leftArm1,
        leftArm2,
        rightArm,
        rightArm1,
        rightArm2
    ]

    RagdollPart {
        id: pelvis
        jointName: "Bip01 Pelvis"
        mass: 32
        position: Qt.vector3d(0.00593621, 0.931773, 0.114168)
        rotation: Qt.quaternion(0.463912, -0.533657, -0.463934, 0.533631)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(0.35, 0.0091, 0.0124)
            shape: BoxShape {
                extents: Qt.vector3d(1.3428, 0.858, 0.6971)
            }
        }
        RagdollPart {
            id: leftLeg
            jointName: "Bip01 L Leg"
            mass: 20
            position: Qt.vector3d(-5.96046e-07, 0, 0.301069)
            rotation: Qt.quaternion(0.243363, 0.0271089, -0.013883, -0.969457)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.1744, -0.0317, 0.0347)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.2504
                    height: 0.4021
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(-5.96046e-07, 0, 0.301069)
                position2: Qt.vector3d(-5.96046e-07, 0, 0.301069)
                twistAxis1: Qt.vector3d(-0.880079, -0.472613, -0.0458046)
                twistAxis2: Qt.vector3d(-0.880079, -0.472613, -0.0458046)
                planeAxis1: Qt.vector3d(-0.059319, 0.0137233, 0.998145)
                planeAxis2: Qt.vector3d(-0.059319, 0.0137233, 0.998145)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: leftLeg1
                jointName: "Bip01 L Leg1"
                mass: 14
                position: Qt.vector3d(0.45067, 0, 0)
                rotation: Qt.quaternion(0.822422, 0, 0, -0.568879)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.1851, -0.032, 0.016)
                    shape: CapsuleShape {
                        diameter: 0.2162
                        height: 0.1837
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.45067, 0, 0)
                    position2: Qt.vector3d(0.45067, 0, 0)
                    twistAxis1: Qt.vector3d(0.352755, -0.935717, 0)
                    twistAxis2: Qt.vector3d(0.352755, -0.935717, 0)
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
                    mass: 4
                    position: Qt.vector3d(0.370193, 0, 0)
                    rotation: Qt.quaternion(0.00607291, -0.957978, -0.285222, -0.029837)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0989, 0.1089, -0.018)
                        shape: CapsuleShape {
                            diameter: 0.3135
                            height: 0.4647
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.370193, 0, 0)
                        position2: Qt.vector3d(0.370193, 0, 0)
                        twistAxis1: Qt.vector3d(0.835517, 0.54611, 0.0606306)
                        twistAxis2: Qt.vector3d(0.835517, 0.54611, 0.0606306)
                        planeAxis1: Qt.vector3d(0.0537021, 0.0286558, -0.998146)
                        planeAxis2: Qt.vector3d(0.0537021, 0.0286558, -0.998146)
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
            mass: 20
            position: Qt.vector3d(0, 0, -0.30107)
            rotation: Qt.quaternion(0.24336, -0.0334622, 0.00574641, -0.969342)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.1732, -0.0319, -0.0222)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.219
                    height: 0.4302
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, -0.30107)
                position2: Qt.vector3d(0, 0, -0.30107)
                twistAxis1: Qt.vector3d(-0.879313, -0.472183, 0.0620757)
                twistAxis2: Qt.vector3d(-0.879313, -0.472183, 0.0620757)
                planeAxis1: Qt.vector3d(0.0676695, 0.00514625, 0.997695)
                planeAxis2: Qt.vector3d(0.0676695, 0.00514625, 0.997695)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: rightLeg1
                jointName: "Bip01 R Leg1"
                mass: 14
                position: Qt.vector3d(0.45067, 0, 0)
                rotation: Qt.quaternion(0.82282, 0, 0, -0.568303)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.1851, -0.0311, -0.0062)
                    shape: CapsuleShape {
                        diameter: 0.218
                        height: 0.1825
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.45067, 0, 0)
                    position2: Qt.vector3d(0.45067, 0, 0)
                    twistAxis1: Qt.vector3d(0.354064, -0.935222, 0)
                    twistAxis2: Qt.vector3d(0.354064, -0.935222, 0)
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
                    mass: 4
                    position: Qt.vector3d(0.370193, 0, 0)
                    rotation: Qt.quaternion(0.0163874, 0.958073, 0.284507, -0.029724)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0989, 0.0878, 0.0111)
                        shape: CapsuleShape {
                            diameter: 0.3135
                            height: 0.4232
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.370193, 0, 0)
                        position2: Qt.vector3d(0.370193, 0, 0)
                        twistAxis1: Qt.vector3d(0.836345, 0.544183, -0.0662802)
                        twistAxis2: Qt.vector3d(0.836345, 0.544183, -0.0662802)
                        planeAxis1: Qt.vector3d(-0.0476309, -0.048314, -0.997696)
                        planeAxis2: Qt.vector3d(-0.0476309, -0.048314, -0.997696)
                        twistMinAngle: -2
                        twistMaxAngle: 2
                        normalHalfConeAngle: 15
                        planeHalfConeAngle: 10
                    }
                }
            }
        }
        RagdollPart {
            id: spine
            jointName: "Bip01 Spine"
            mass: 20
            position: Qt.vector3d(0.0920486, -0.0352362, 0)
            rotation: Qt.quaternion(0.99689, -2.45282e-06, -6.95474e-07, 0.0788116)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.1622, -0.1403, 0.0095)
                shape: BoxShape {
                    extents: Qt.vector3d(0.382, 0.9184, 0.7152)
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.0920486, -0.0352362, 0)
                position2: Qt.vector3d(0.0920486, -0.0352362, 0)
                twistAxis1: Qt.vector3d(0.987578, 0.157133, 1e-06)
                twistAxis2: Qt.vector3d(0.987578, 0.157133, 1e-06)
                planeAxis1: Qt.vector3d(-1.77324e-06, 4.78076e-06, 1)
                planeAxis2: Qt.vector3d(-1.77324e-06, 4.78076e-06, 1)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
            RagdollPart {
                id: spine1
                jointName: "Bip01 Spine1"
                mass: 20
                position: Qt.vector3d(0.198176, -0.000173986, 0)
                rotation: Qt.quaternion(0.992013, 0, 0, 0.126135)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.1959, -0.0879, 0.0123)
                    shape: BoxShape {
                        extents: Qt.vector3d(0.4727, 1.2578, 0.6932)
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.198176, -0.000173986, 0)
                    position2: Qt.vector3d(0.198176, -0.000173986, 0)
                    twistAxis1: Qt.vector3d(0.96818, 0.250255, 1e-06)
                    twistAxis2: Qt.vector3d(0.96818, 0.250255, 1e-06)
                    planeAxis1: Qt.vector3d(-9.68181e-07, 0, 1)
                    planeAxis2: Qt.vector3d(-9.68181e-07, 0, 1)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 20
                    planeHalfConeAngle: 20
                }
                RagdollPart {
                    id: spine2
                    jointName: "Bip01 Spine2"
                    mass: 20
                    position: Qt.vector3d(0.222011, -0.000153065, 0)
                    rotation: Qt.quaternion(0.963668, 0, -1.09722e-06, 0.267103)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.1865, -0.2979, 0.0124)
                        shape: BoxShape {
                            extents: Qt.vector3d(0.3729, 0.9322, 0.7953)
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.222011, -0.000153065, 0)
                        position2: Qt.vector3d(0.222011, -0.000153065, 0)
                        twistAxis1: Qt.vector3d(0.857312, 0.514797, 2e-06)
                        twistAxis2: Qt.vector3d(0.857312, 0.514797, 2e-06)
                        planeAxis1: Qt.vector3d(-2.22942e-06, 0, 1)
                        planeAxis2: Qt.vector3d(-2.22942e-06, 0, 1)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 20
                        planeHalfConeAngle: 20
                    }
                    RagdollPart {
                        id: spine3
                        jointName: "Bip01 Spine3"
                        mass: 24
                        position: Qt.vector3d(0.222026, -0.000144005, 0)
                        rotation: Qt.quaternion(0.963667, 0, -1.09722e-06, 0.267107)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0696, -0.1279, 0.0081)
                            shape: BoxShape {
                                extents: Qt.vector3d(0.3826, 0.9938, 0.8839)
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.222026, -0.000144005, 0)
                            position2: Qt.vector3d(0.222026, -0.000144005, 0)
                            twistAxis1: Qt.vector3d(0.857308, 0.514804, 2e-06)
                            twistAxis2: Qt.vector3d(0.857308, 0.514804, 2e-06)
                            planeAxis1: Qt.vector3d(-2.22942e-06, 0, 1)
                            planeAxis2: Qt.vector3d(-2.22942e-06, 0, 1)
                            twistMinAngle: -10
                            twistMaxAngle: 10
                            normalHalfConeAngle: 20
                            planeHalfConeAngle: 20
                        }
                        RagdollPart {
                            id: spine4
                            jointName: "Bip01 Spine4"
                            mass: 24
                            position: Qt.vector3d(0.221962, -9.32217e-05, 0)
                            rotation: Qt.quaternion(0.980805, 0, 0, 0.194993)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0244, -0.066, 0.0123)
                                shape: BoxShape {
                                    extents: Qt.vector3d(0.3394, 0.8003, 0.7237)
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.221962, -9.32217e-05, 0)
                                position2: Qt.vector3d(0.221962, -9.32217e-05, 0)
                                twistAxis1: Qt.vector3d(0.923956, 0.3825, 1e-06)
                                twistAxis2: Qt.vector3d(0.923956, 0.3825, 1e-06)
                                planeAxis1: Qt.vector3d(-9.23955e-07, 0, 1)
                                planeAxis2: Qt.vector3d(-9.23955e-07, 0, 1)
                                twistMinAngle: -10
                                twistMaxAngle: 10
                                normalHalfConeAngle: 20
                                planeHalfConeAngle: 20
                            }
                            RagdollPart {
                                id: head
                                jointName: "Bip01 Head"
                                mass: 16
                                position: Qt.vector3d(0.198974, -0.00763785, 0)
                                rotation: Qt.quaternion(0.999378, 5.4804e-06, -1.28543e-06, -0.0352707)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0724, -0.0452, 0.0144)
                                    shape: BoxShape {
                                        extents: Qt.vector3d(0.1752, 0.3904, 0.2322)
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.198974, -0.00763785, 0)
                                    position2: Qt.vector3d(0.198974, -0.00763785, 0)
                                    twistAxis1: Qt.vector3d(0.997513, -0.0704975, 2.18267e-06)
                                    twistAxis2: Qt.vector3d(0.997513, -0.0704975, 2.18267e-06)
                                    planeAxis1: Qt.vector3d(-2.95586e-06, -1.08633e-05, 1)
                                    planeAxis2: Qt.vector3d(-2.95586e-06, -1.08633e-05, 1)
                                    twistMinAngle: -20
                                    twistMaxAngle: 20
                                    normalHalfConeAngle: 35
                                    planeHalfConeAngle: 35
                                }
                            }
                            RagdollPart {
                                id: leftArm
                                jointName: "Bip01 L Arm"
                                mass: 4
                                position: Qt.vector3d(-0.312288, 0.162584, 0.420719)
                                rotation: Qt.quaternion(0.0554693, 0.630606, 0.0671612, 0.7712)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0402, -0.004, -0.0901)
                                    shape: CapsuleShape {
                                        diameter: 0.1717
                                        height: 0.3543
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(-0.312288, 0.162584, 0.420719)
                                    position2: Qt.vector3d(-0.312288, 0.162584, 0.420719)
                                    twistAxis1: Qt.vector3d(-0.198519, 0.17026, 0.965196)
                                    twistAxis2: Qt.vector3d(-0.198519, 0.17026, 0.965196)
                                    planeAxis1: Qt.vector3d(0.980098, 0.0336309, 0.195652)
                                    planeAxis2: Qt.vector3d(0.980098, 0.0336309, 0.195652)
                                    twistMinAngle: -5
                                    twistMaxAngle: 5
                                    normalHalfConeAngle: 10
                                    planeHalfConeAngle: 10
                                }
                                RagdollPart {
                                    id: leftArm1
                                    jointName: "Bip01 L Arm1"
                                    mass: 8
                                    position: Qt.vector3d(0.0687502, 0, 0)
                                    rotation: Qt.quaternion(0.502864, -0.618971, 0.217729, -0.562669)
                                    shape: RotatedTranslatedShape {
                                        position: Qt.vector3d(0.2515, -0.0127, 0.0171)
                                        eulerRotation: Qt.vector3d(0, 0, -90)
                                        shape: CapsuleShape {
                                            diameter: 0.3518
                                            height: 0.2961
                                        }
                                    }
                                    constraintToParent: SwingTwistConstraintSettings {
                                        position1: Qt.vector3d(0.0687502, 0, 0)
                                        position2: Qt.vector3d(0.0687502, 0, 0)
                                        twistAxis1: Qt.vector3d(0.271995, -0.835428, 0.477575)
                                        twistAxis2: Qt.vector3d(0.271995, -0.835428, 0.477575)
                                        planeAxis1: Qt.vector3d(0.915528, 0.377498, 0.138938)
                                        planeAxis2: Qt.vector3d(0.915528, 0.377498, 0.138938)
                                        twistMinAngle: -30
                                        twistMaxAngle: 30
                                        normalHalfConeAngle: 70
                                        planeHalfConeAngle: 70
                                    }
                                    RagdollPart {
                                        id: leftArm2
                                        jointName: "Bip01 L Arm2"
                                        mass: 6
                                        position: Qt.vector3d(0.541194, 0, 0)
                                        rotation: Qt.quaternion(0.988418, 0, 0, -0.151759)
                                        shape: RotatedTranslatedShape {
                                            position: Qt.vector3d(0.3645, 0.021, 0.0021)
                                            eulerRotation: Qt.vector3d(0, 0, -90)
                                            shape: CapsuleShape {
                                                diameter: 0.3612
                                                height: 0.3844
                                            }
                                        }
                                        constraintToParent: SwingTwistConstraintSettings {
                                            position1: Qt.vector3d(0.541194, 0, 0)
                                            position2: Qt.vector3d(0.541194, 0, 0)
                                            twistAxis1: Qt.vector3d(0.953939, -0.300003, 0)
                                            twistAxis2: Qt.vector3d(0.953939, -0.300003, 0)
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
                            RagdollPart {
                                id: rightArm
                                jointName: "Bip01 R Arm"
                                mass: 4
                                position: Qt.vector3d(-0.318158, 0.166553, -0.403515)
                                rotation: Qt.quaternion(0.0306785, -0.632266, -0.0368753, 0.773265)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0394, 0.0215, 0.0867)
                                    eulerRotation: Qt.vector3d(90, 0, 0)
                                    shape: CapsuleShape {
                                        diameter: 0.1554
                                        height: 0.3496
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(-0.318158, 0.166553, -0.403515)
                                    position2: Qt.vector3d(-0.318158, 0.166553, -0.403515)
                                    twistAxis1: Qt.vector3d(-0.198596, 0.0940752, -0.975556)
                                    twistAxis2: Qt.vector3d(-0.198596, 0.0940752, -0.975556)
                                    planeAxis1: Qt.vector3d(-0.980081, -0.0182347, 0.197759)
                                    planeAxis2: Qt.vector3d(-0.980081, -0.0182347, 0.197759)
                                    twistMinAngle: -5
                                    twistMaxAngle: 5
                                    normalHalfConeAngle: 10
                                    planeHalfConeAngle: 10
                                }
                                RagdollPart {
                                    id: rightArm1
                                    jointName: "Bip01 R Arm1"
                                    mass: 8
                                    position: Qt.vector3d(0.0687502, 0, 0)
                                    rotation: Qt.quaternion(0.484549, 0.60041, -0.248938, -0.58545)
                                    shape: RotatedTranslatedShape {
                                        position: Qt.vector3d(0.25, -0.0116, -0.0249)
                                        eulerRotation: Qt.vector3d(0, 0, -90)
                                        shape: CapsuleShape {
                                            diameter: 0.3645
                                            height: 0.2778
                                        }
                                    }
                                    constraintToParent: SwingTwistConstraintSettings {
                                        position1: Qt.vector3d(0.0687502, 0, 0)
                                        position2: Qt.vector3d(0.0687502, 0, 0)
                                        twistAxis1: Qt.vector3d(0.190558, -0.866288, -0.461775)
                                        twistAxis2: Qt.vector3d(0.190558, -0.866288, -0.461775)
                                        planeAxis1: Qt.vector3d(-0.944265, -0.290375, 0.155077)
                                        planeAxis2: Qt.vector3d(-0.944265, -0.290375, 0.155077)
                                        twistMinAngle: -30
                                        twistMaxAngle: 30
                                        normalHalfConeAngle: 70
                                        planeHalfConeAngle: 70
                                    }
                                    RagdollPart {
                                        id: rightArm2
                                        jointName: "Bip01 R Arm2"
                                        mass: 6
                                        position: Qt.vector3d(0.541194, 0, 0)
                                        rotation: Qt.quaternion(0.988417, 0, 0, -0.151761)
                                        shape: RotatedTranslatedShape {
                                            position: Qt.vector3d(0.3647, 0.0217, -0.0105)
                                            eulerRotation: Qt.vector3d(0, 0, -90)
                                            shape: CapsuleShape {
                                                diameter: 0.3428
                                                height: 0.4025
                                            }
                                        }
                                        constraintToParent: SwingTwistConstraintSettings {
                                            position1: Qt.vector3d(0.541194, 0, 0)
                                            position2: Qt.vector3d(0.541194, 0, 0)
                                            twistAxis1: Qt.vector3d(0.953937, -0.300006, 0)
                                            twistAxis2: Qt.vector3d(0.953937, -0.300006, 0)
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
            }
        }
    }
}
