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
        spine1,
        leftLeg,
        leftLeg1,
        leftFoot,
        rightLeg,
        rightLeg1,
        rightFoot,
        tail,
        tail1,
        tail2,
        tentacle1,
        tentacle2,
        tentacle3,
        tentacle4,
        tentacle5,
        tentacle6
    ]

    RagdollPart {
        id: pelvis
        jointName: "Bip01 Pelvis"
        mass: 8
        position: Qt.vector3d(-0.0285224, 0.300395, 0.035416)
        rotation: Qt.quaternion(0.511725, -0.46531, -0.488532, 0.53194)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(-0.0167, -0.0428, -0.0012)
            shape: BoxShape {
                extents: Qt.vector3d(0.2374, 0.2229, 0.3449)
            }
        }
        RagdollPart {
            id: spine
            jointName: "Bip01 Spine"
            mass: 6
            position: Qt.vector3d(0.0124948, 4.29414e-05, -0.000585938)
            rotation: Qt.quaternion(0.521254, 0.0231667, 0.0119069, 0.853004)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0584, -0.0439, -0.0012)
                shape: BoxShape {
                    extents: Qt.vector3d(0.1169, 0.1292, 0.3701)
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.0124948, 4.29414e-05, -0.000585938)
                position2: Qt.vector3d(0.0124948, 4.29414e-05, -0.000585938)
                twistAxis1: Qt.vector3d(-0.455515, 0.889815, 0.0271095)
                twistAxis2: Qt.vector3d(-0.455515, 0.889815, 0.0271095)
                planeAxis1: Qt.vector3d(0.0519356, -0.0038382, 0.998643)
                planeAxis2: Qt.vector3d(0.0519356, -0.0038382, 0.998643)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
            RagdollPart {
                id: spine1
                jointName: "Bip01 Spine1"
                mass: 6
                position: Qt.vector3d(0.116893, -9.31025e-05, 0)
                rotation: Qt.quaternion(0.999993, 6.35539e-06, 0.00216507, -0.0029349)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.1055, -0.0097, -0.0011)
                    shape: BoxShape {
                        extents: Qt.vector3d(0.2109, 0.1426, 0.3133)
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.116893, -9.31025e-05, 0)
                    position2: Qt.vector3d(0.116893, -9.31025e-05, 0)
                    twistAxis1: Qt.vector3d(0.999973, -0.00586974, -0.00433015)
                    twistAxis2: Qt.vector3d(0.999973, -0.00586974, -0.00433015)
                    planeAxis1: Qt.vector3d(0.00433008, -2.54192e-05, 0.999991)
                    planeAxis2: Qt.vector3d(0.00433008, -2.54192e-05, 0.999991)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 20
                    planeHalfConeAngle: 20
                }
                RagdollPart {
                    id: tentacle1
                    jointName: "Bone14"
                    mass: 0.2
                    position: Qt.vector3d(0.157501, -0.0600661, -0.0219406)
                    rotation: Qt.quaternion(0.592862, 0.355283, -0.611365, 0.385385)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.023, -0.1097, -0.0393)
                        shape: CapsuleShape {
                            diameter: 0.0554
                            height: 0.1641
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.157501, -0.0600661, -0.0219406)
                        position2: Qt.vector3d(0.157501, -0.0600661, -0.0219406)
                        twistAxis1: Qt.vector3d(-0.0445773, 0.0225446, 0.998752)
                        twistAxis2: Qt.vector3d(-0.0445773, 0.0225446, 0.998752)
                        planeAxis1: Qt.vector3d(-0.451068, -0.89249, 1.34239e-05)
                        planeAxis2: Qt.vector3d(-0.451068, -0.89249, 1.34239e-05)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 30
                        planeHalfConeAngle: 30
                    }
                }
                RagdollPart {
                    id: tentacle2
                    jointName: "Bone08"
                    mass: 0.2
                    position: Qt.vector3d(0.170829, -0.0434443, 0.0362602)
                    rotation: Qt.quaternion(0.592862, 0.355283, -0.611365, 0.385385)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0179, -0.0985, -0.0378)
                        shape: CapsuleShape {
                            diameter: 0.048
                            height: 0.1491
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.170829, -0.0434443, 0.0362602)
                        position2: Qt.vector3d(0.170829, -0.0434443, 0.0362602)
                        twistAxis1: Qt.vector3d(-0.0445773, 0.0225446, 0.998752)
                        twistAxis2: Qt.vector3d(-0.0445773, 0.0225446, 0.998752)
                        planeAxis1: Qt.vector3d(-0.451068, -0.89249, 1.34239e-05)
                        planeAxis2: Qt.vector3d(-0.451068, -0.89249, 1.34239e-05)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 30
                        planeHalfConeAngle: 30
                    }
                }
                RagdollPart {
                    id: tentacle3
                    jointName: "Bone32"
                    mass: 0.2
                    position: Qt.vector3d(0.182065, 0.0183249, -0.113727)
                    rotation: Qt.quaternion(0.592862, 0.355283, -0.611365, 0.385385)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(-0.0216, -0.0755, -0.0319)
                        shape: CapsuleShape {
                            diameter: 0.0492
                            height: 0.1018
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.182065, 0.0183249, -0.113727)
                        position2: Qt.vector3d(0.182065, 0.0183249, -0.113727)
                        twistAxis1: Qt.vector3d(-0.0445773, 0.0225446, 0.998752)
                        twistAxis2: Qt.vector3d(-0.0445773, 0.0225446, 0.998752)
                        planeAxis1: Qt.vector3d(-0.451068, -0.89249, 1.34239e-05)
                        planeAxis2: Qt.vector3d(-0.451068, -0.89249, 1.34239e-05)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 30
                        planeHalfConeAngle: 30
                    }
                }
                RagdollPart {
                    id: tentacle4
                    jointName: "Bone02"
                    mass: 0.2
                    position: Qt.vector3d(0.183484, 0.000668601, 0.0913741)
                    rotation: Qt.quaternion(0.592862, 0.355283, -0.611365, 0.385385)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0227, -0.0761, -0.0356)
                        shape: CapsuleShape {
                            diameter: 0.0533
                            height: 0.0989
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.183484, 0.000668601, 0.0913741)
                        position2: Qt.vector3d(0.183484, 0.000668601, 0.0913741)
                        twistAxis1: Qt.vector3d(-0.0445773, 0.0225446, 0.998752)
                        twistAxis2: Qt.vector3d(-0.0445773, 0.0225446, 0.998752)
                        planeAxis1: Qt.vector3d(-0.451068, -0.89249, 1.34239e-05)
                        planeAxis2: Qt.vector3d(-0.451068, -0.89249, 1.34239e-05)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 30
                        planeHalfConeAngle: 30
                    }
                }
                RagdollPart {
                    id: tentacle5
                    jointName: "Bone20"
                    mass: 0.2
                    position: Qt.vector3d(0.183277, 0.022343, -0.0114439)
                    rotation: Qt.quaternion(0.592862, 0.355283, -0.611365, 0.385385)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(-0.0051, -0.0966, -0.0568)
                        shape: CapsuleShape {
                            diameter: 0.0446
                            height: 0.1487
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.183277, 0.022343, -0.0114439)
                        position2: Qt.vector3d(0.183277, 0.022343, -0.0114439)
                        twistAxis1: Qt.vector3d(-0.0445773, 0.0225446, 0.998752)
                        twistAxis2: Qt.vector3d(-0.0445773, 0.0225446, 0.998752)
                        planeAxis1: Qt.vector3d(-0.451068, -0.89249, 1.34239e-05)
                        planeAxis2: Qt.vector3d(-0.451068, -0.89249, 1.34239e-05)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 30
                        planeHalfConeAngle: 30
                    }
                }
                RagdollPart {
                    id: tentacle6
                    jointName: "Bone26"
                    mass: 0.2
                    position: Qt.vector3d(0.156205, -0.0259984, -0.071491)
                    rotation: Qt.quaternion(0.592862, 0.355283, -0.611365, 0.385385)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(-0.0175, -0.1145, -0.0408)
                        shape: CapsuleShape {
                            diameter: 0.0408
                            height: 0.1881
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.156205, -0.0259984, -0.071491)
                        position2: Qt.vector3d(0.156205, -0.0259984, -0.071491)
                        twistAxis1: Qt.vector3d(-0.0445773, 0.0225446, 0.998752)
                        twistAxis2: Qt.vector3d(-0.0445773, 0.0225446, 0.998752)
                        planeAxis1: Qt.vector3d(-0.451068, -0.89249, 1.3424e-05)
                        planeAxis2: Qt.vector3d(-0.451068, -0.89249, 1.3424e-05)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 30
                        planeHalfConeAngle: 30
                    }
                }
            }
        }
        RagdollPart {
            id: leftLeg
            jointName: "Bip01 L Leg"
            mass: 4
            position: Qt.vector3d(0, 0, 0.14562)
            rotation: Qt.quaternion(0.117293, -0.150739, -0.169106, -0.966914)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.094, -0.0249, -0.0036)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0954
                    height: 0.0927
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, 0.14562)
                position2: Qt.vector3d(0, 0, 0.14562)
                twistAxis1: Qt.vector3d(-0.92704, -0.175843, 0.331173)
                twistAxis2: Qt.vector3d(-0.92704, -0.175843, 0.331173)
                planeAxis1: Qt.vector3d(0.251834, 0.362383, 0.897362)
                planeAxis2: Qt.vector3d(0.251834, 0.362383, 0.897362)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: leftLeg1
                jointName: "Bip01 L Leg1"
                mass: 3
                position: Qt.vector3d(0.177317, 0, 0)
                rotation: Qt.quaternion(0.754928, 0, 0, -0.655808)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0778, 0.0322, -0.0116)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.1091
                        height: 0.175
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.177317, 0, 0)
                    position2: Qt.vector3d(0.177317, 0, 0)
                    twistAxis1: Qt.vector3d(0.139832, -0.990175, 0)
                    twistAxis2: Qt.vector3d(0.139832, -0.990175, 0)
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
                    position: Qt.vector3d(0.219873, 0, 0)
                    rotation: Qt.quaternion(0.153423, 0.909948, 0.376045, 0.0839432)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0162, 0.0244, -0.0047)
                        shape: CapsuleShape {
                            diameter: 0.0541
                            height: 0.0333
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.219873, 0, 0)
                        position2: Qt.vector3d(0.219873, 0, 0)
                        twistAxis1: Qt.vector3d(0.703087, 0.71012, 0.03738)
                        twistAxis2: Qt.vector3d(0.703087, 0.71012, 0.03738)
                        planeAxis1: Qt.vector3d(0.268156, -0.216081, -0.93883)
                        planeAxis2: Qt.vector3d(0.268156, -0.216081, -0.93883)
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
            mass: 4
            position: Qt.vector3d(0, 0, -0.14562)
            rotation: Qt.quaternion(0.659078, 0.0331917, 0.173992, -0.730918)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0945, -0.0201, 0.0033)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0989
                    height: 0.0901
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, -0.14562)
                position2: Qt.vector3d(0, 0, -0.14562)
                twistAxis1: Qt.vector3d(-0.129029, -0.951914, -0.277869)
                twistAxis2: Qt.vector3d(-0.129029, -0.951914, -0.277869)
                planeAxis1: Qt.vector3d(0.180828, -0.2981, 0.93725)
                planeAxis2: Qt.vector3d(0.180828, -0.2981, 0.93725)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: rightLeg1
                jointName: "Bip01 R Leg1"
                mass: 3
                position: Qt.vector3d(0.177317, 0, 0)
                rotation: Qt.quaternion(0.847877, 0, 0, -0.530193)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0776, 0.0337, 0.0095)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.1091
                        height: 0.1755
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.177317, 0, 0)
                    position2: Qt.vector3d(0.177317, 0, 0)
                    twistAxis1: Qt.vector3d(0.437791, -0.899077, 0)
                    twistAxis2: Qt.vector3d(0.437791, -0.899077, 0)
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
                    position: Qt.vector3d(0.219873, 0, 0)
                    rotation: Qt.quaternion(0.204532, -0.975088, -0.0853421, 0.00930713)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0162, 0.0256, 0.0071)
                        shape: CapsuleShape {
                            diameter: 0.0541
                            height: 0.035
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.219873, 0, 0)
                        position2: Qt.vector3d(0.219873, 0, 0)
                        twistAxis1: Qt.vector3d(0.98526, 0.170239, 0.0167598)
                        twistAxis2: Qt.vector3d(0.98526, 0.170239, 0.0167598)
                        planeAxis1: Qt.vector3d(-0.0530609, 0.397285, -0.91616)
                        planeAxis2: Qt.vector3d(-0.0530609, 0.397285, -0.91616)
                        twistMinAngle: -2
                        twistMaxAngle: 2
                        normalHalfConeAngle: 15
                        planeHalfConeAngle: 10
                    }
                }
            }
        }
        RagdollPart {
            id: tail
            jointName: "Bip01 Tail"
            mass: 3
            position: Qt.vector3d(-0.00388545, -0.141319, 0.000156593)
            rotation: Qt.quaternion(0.698892, 0.0211483, 0.0554108, -0.712764)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0775, 0.0052, -0.0011)
                eulerRotation: Qt.vector3d(90, 0, 0)
                shape: CapsuleShape {
                    diameter: 0.1501
                    height: 0.0984
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(-0.00388545, -0.141319, 0.000156593)
                position2: Qt.vector3d(-0.00388545, -0.141319, 0.000156593)
                twistAxis1: Qt.vector3d(-0.0222056, -0.993946, -0.1076)
                twistAxis2: Qt.vector3d(-0.0222056, -0.993946, -0.1076)
                planeAxis1: Qt.vector3d(0.0473048, -0.10855, 0.992965)
                planeAxis2: Qt.vector3d(0.0473048, -0.10855, 0.992965)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 30
                planeHalfConeAngle: 30
            }
            RagdollPart {
                id: tail1
                jointName: "Bip01 Tail1"
                mass: 2
                position: Qt.vector3d(0.154903, -0.000123322, 0)
                rotation: Qt.quaternion(0.999749, 0.00208308, 0.00511905, -0.0217303)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0775, 0.0038, -0.0012)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.1082
                        height: 0.0467
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.154903, -0.000123322, 0)
                    position2: Qt.vector3d(0.154903, -0.000123322, 0)
                    twistAxis1: Qt.vector3d(0.999003, -0.0434283, -0.0103261)
                    twistAxis2: Qt.vector3d(0.999003, -0.0434283, -0.0103261)
                    planeAxis1: Qt.vector3d(0.010145, -0.00438759, 0.999939)
                    planeAxis2: Qt.vector3d(0.010145, -0.00438759, 0.999939)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 30
                    planeHalfConeAngle: 30
                }
                RagdollPart {
                    id: tail2
                    jointName: "Bip01 Tail2"
                    mass: 1
                    position: Qt.vector3d(0.154915, -0.000122875, 0)
                    rotation: Qt.quaternion(0.999174, -0.016273, -0.0123913, 0.035102)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0805, -0.003, -0.0012)
                        eulerRotation: Qt.vector3d(0, 0, -90)
                        shape: CapsuleShape {
                            diameter: 0.059
                            height: 0.102
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.154915, -0.000122875, 0)
                        position2: Qt.vector3d(0.154915, -0.000122875, 0)
                        twistAxis1: Qt.vector3d(0.997229, 0.0705494, 0.0236197)
                        twistAxis2: Qt.vector3d(0.997229, 0.0705494, 0.0236197)
                        planeAxis1: Qt.vector3d(-0.0259046, 0.0316492, 0.999163)
                        planeAxis2: Qt.vector3d(-0.0259046, 0.0316492, 0.999163)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 30
                        planeHalfConeAngle: 30
                    }
                }
            }
        }
    }
}
