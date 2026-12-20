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
        spine4,
        leftArm,
        leftArm1,
        leftArm2,
        rightArm,
        rightArm1,
        rightArm2,
        head,
        tail,
        tail1,
        tail2,
        tail3,
        tail4
    ]

    RagdollPart {
        id: spine
        jointName: "Bip01 Spine"
        mass: 8
        position: Qt.vector3d(-2.79771e-05, 0.00984495, 0.590029)
        rotation: Qt.quaternion(0.000283163, 0.707138, -0.000279652, -0.707076)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(0.0249, 0.0013, -0.0057)
            shape: BoxShape {
                extents: Qt.vector3d(0.2227, 0.3706, 0.2327)
            }
        }
        RagdollPart {
            id: spine1
            jointName: "Bip01 Spine1"
            mass: 8
            position: Qt.vector3d(0.136283, -0.000108521, 0)
            rotation: Qt.quaternion(1, 0, 0, 0)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0683, -0.0068, -0.0084)
                shape: BoxShape {
                    extents: Qt.vector3d(0.1366, 0.4141, 0.2543)
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.136283, -0.000108521, 0)
                position2: Qt.vector3d(0.136283, -0.000108521, 0)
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
                id: spine2
                jointName: "Bip01 Spine2"
                mass: 8
                position: Qt.vector3d(0.136283, -0.00010852, 0)
                rotation: Qt.quaternion(1, 0, 0, 0)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0681, -0.0043, 0.0008)
                    shape: BoxShape {
                        extents: Qt.vector3d(0.1363, 0.4172, 0.3407)
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.136283, -0.00010852, 0)
                    position2: Qt.vector3d(0.136283, -0.00010852, 0)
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
                    id: spine3
                    jointName: "Bip01 Spine3"
                    mass: 8
                    position: Qt.vector3d(0.136283, -0.000108521, 0)
                    rotation: Qt.quaternion(1, 0, 0, 0)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0755, 0.0298, -0.008)
                        shape: BoxShape {
                            extents: Qt.vector3d(0.1603, 0.4929, 0.4582)
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.136283, -0.000108521, 0)
                        position2: Qt.vector3d(0.136283, -0.000108521, 0)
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
                        id: spine4
                        jointName: "Bip01 Spine4"
                        mass: 6
                        position: Qt.vector3d(0.136283, -0.000108521, 0)
                        rotation: Qt.quaternion(1, 0, 0, 0)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.1365, 0.1485, 0.0103)
                            shape: BoxShape {
                                extents: Qt.vector3d(0.273, 0.297, 0.2646)
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.136283, -0.000108521, 0)
                            position2: Qt.vector3d(0.136283, -0.000108521, 0)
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
                            id: leftArm
                            jointName: "Bip01 L Arm"
                            mass: 1
                            position: Qt.vector3d(0.136283, 0, 0.0574744)
                            rotation: Qt.quaternion(0.336678, 0.646417, 0.316004, 0.607402)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.1037, 0.033, -0.0042)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.2187
                                    height: 0.0432
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.136283, 0, 0.0574744)
                                position2: Qt.vector3d(0.136283, 0, 0.0574744)
                                twistAxis1: Qt.vector3d(0.0624107, 0.81754, 0.572486)
                                twistAxis2: Qt.vector3d(0.0624107, 0.81754, 0.572486)
                                planeAxis1: Qt.vector3d(0.998054, -0.0513854, -0.0354238)
                                planeAxis2: Qt.vector3d(0.998054, -0.0513854, -0.0354238)
                                twistMinAngle: -10
                                twistMaxAngle: 10
                                normalHalfConeAngle: 30
                                planeHalfConeAngle: 30
                            }
                            RagdollPart {
                                id: leftArm1
                                jointName: "Bip01 L Arm1"
                                mass: 1
                                position: Qt.vector3d(0.149434, 0, 0)
                                rotation: Qt.quaternion(0.719847, -0.685063, 0.0827957, -0.075226)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.1082, -0.0051, -0.0047)
                                    shape: CapsuleShape {
                                        diameter: 0.1445
                                        height: 0.0864
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.149434, 0, 0)
                                    position2: Qt.vector3d(0.149434, 0, 0)
                                    twistAxis1: Qt.vector3d(0.974976, -0.221743, -0.0161314)
                                    twistAxis2: Qt.vector3d(0.974976, -0.221743, -0.0161314)
                                    planeAxis1: Qt.vector3d(0.22227, 0.973824, 0.0476723)
                                    planeAxis2: Qt.vector3d(0.22227, 0.973824, 0.0476723)
                                    twistMinAngle: -10
                                    twistMaxAngle: 10
                                    normalHalfConeAngle: 30
                                    planeHalfConeAngle: 30
                                }
                                RagdollPart {
                                    id: leftArm2
                                    jointName: "Bip01 L Arm2"
                                    mass: 0.5
                                    position: Qt.vector3d(0.216448, 0, 0)
                                    rotation: Qt.quaternion(0.766286, 0, 0, -0.642503)
                                    shape: RotatedTranslatedShape {
                                        position: Qt.vector3d(0.0439, 0.0277, -0.0008)
                                        eulerRotation: Qt.vector3d(0, 0, -90)
                                        shape: CapsuleShape {
                                            diameter: 0.0973
                                            height: 0.2323
                                        }
                                    }
                                    constraintToParent: SwingTwistConstraintSettings {
                                        position1: Qt.vector3d(0.216448, 0, 0)
                                        position2: Qt.vector3d(0.216448, 0, 0)
                                        twistAxis1: Qt.vector3d(0.174383, -0.984682, 0)
                                        twistAxis2: Qt.vector3d(0.174383, -0.984682, 0)
                                        planeAxis1: Qt.vector3d(0, 0, 1)
                                        planeAxis2: Qt.vector3d(0, 0, 1)
                                        twistMinAngle: -10
                                        twistMaxAngle: 10
                                        normalHalfConeAngle: 30
                                        planeHalfConeAngle: 30
                                    }
                                }
                            }
                        }
                        RagdollPart {
                            id: rightArm
                            jointName: "Bip01 R Arm"
                            mass: 1
                            position: Qt.vector3d(0.136283, 0, -0.0574744)
                            rotation: Qt.quaternion(0.336681, -0.646415, -0.316007, 0.607401)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0309, 0.0764, 0.0438)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.1528
                                    height: 0.1637
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.136283, 0, -0.0574744)
                                position2: Qt.vector3d(0.136283, 0, -0.0574744)
                                twistAxis1: Qt.vector3d(0.0624106, 0.817544, -0.57248)
                                twistAxis2: Qt.vector3d(0.0624106, 0.817544, -0.57248)
                                planeAxis1: Qt.vector3d(-0.998054, 0.0513856, -0.0354234)
                                planeAxis2: Qt.vector3d(-0.998054, 0.0513856, -0.0354234)
                                twistMinAngle: -10
                                twistMaxAngle: 10
                                normalHalfConeAngle: 30
                                planeHalfConeAngle: 30
                            }
                            RagdollPart {
                                id: rightArm1
                                jointName: "Bip01 R Arm1"
                                mass: 1
                                position: Qt.vector3d(0.149434, 0, 0)
                                rotation: Qt.quaternion(0.722922, 0.685174, -0.0840742, -0.0292896)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0929, 0.0229, -0.0042)
                                    shape: CapsuleShape {
                                        diameter: 0.1545
                                        height: 0.1234
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.149434, 0, 0)
                                    position2: Qt.vector3d(0.149434, 0, 0)
                                    twistAxis1: Qt.vector3d(0.984153, -0.157559, 0.0814213)
                                    twistAxis2: Qt.vector3d(0.984153, -0.157559, 0.0814213)
                                    planeAxis1: Qt.vector3d(-0.161695, -0.985729, 0.0469423)
                                    planeAxis2: Qt.vector3d(-0.161695, -0.985729, 0.0469423)
                                    twistMinAngle: -10
                                    twistMaxAngle: 10
                                    normalHalfConeAngle: 30
                                    planeHalfConeAngle: 30
                                }
                                RagdollPart {
                                    id: rightArm2
                                    jointName: "Bip01 R Arm2"
                                    mass: 0.5
                                    position: Qt.vector3d(0.185839, 0, 0)
                                    rotation: Qt.quaternion(0.749213, 0, 0, -0.662334)
                                    shape: RotatedTranslatedShape {
                                        position: Qt.vector3d(0.0608, 0.0414, -0.0015)
                                        eulerRotation: Qt.vector3d(0, 0, -90)
                                        shape: CapsuleShape {
                                            diameter: 0.1138
                                            height: 0.1639
                                        }
                                    }
                                    constraintToParent: SwingTwistConstraintSettings {
                                        position1: Qt.vector3d(0.185839, 0, 0)
                                        position2: Qt.vector3d(0.185839, 0, 0)
                                        twistAxis1: Qt.vector3d(0.122634, -0.992459, 0)
                                        twistAxis2: Qt.vector3d(0.122634, -0.992459, 0)
                                        planeAxis1: Qt.vector3d(0, 0, 1.00001)
                                        planeAxis2: Qt.vector3d(0, 0, 1.00001)
                                        twistMinAngle: -10
                                        twistMaxAngle: 10
                                        normalHalfConeAngle: 30
                                        planeHalfConeAngle: 30
                                    }
                                }
                            }
                        }
                        RagdollPart {
                            id: head
                            jointName: "Bip01 Head"
                            mass: 8
                            position: Qt.vector3d(0.193733, 0.00167823, 0)
                            rotation: Qt.quaternion(0.765789, 5.71935e-07, 2.12466e-06, -0.643094)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0755, -0.0462, 0.0059)
                                shape: BoxShape {
                                    extents: Qt.vector3d(0.4936, 0.5816, 0.3684)
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.193733, 0.00167823, 0)
                                position2: Qt.vector3d(0.193733, 0.00167823, 0)
                                twistAxis1: Qt.vector3d(0.172863, -0.984948, -3.9897e-06)
                                twistAxis2: Qt.vector3d(0.172863, -0.984948, -3.9897e-06)
                                planeAxis1: Qt.vector3d(2.51847e-06, -3.60868e-06, 1)
                                planeAxis2: Qt.vector3d(2.51847e-06, -3.60868e-06, 1)
                                twistMinAngle: -10
                                twistMaxAngle: 10
                                normalHalfConeAngle: 25
                                planeHalfConeAngle: 25
                            }
                        }
                    }
                }
            }
        }
        RagdollPart {
            id: tail
            jointName: "Bip01 Tail"
            mass: 5
            position: Qt.vector3d(-0.105883, -0.00554544, 0)
            rotation: Qt.quaternion(0.0223815, 0, -3.47674e-06, 0.99975)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.1949, -0.0069, -0.0047)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.2061
                    height: 0.1837
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(-0.105883, -0.00554544, 0)
                position2: Qt.vector3d(-0.105883, -0.00554544, 0)
                twistAxis1: Qt.vector3d(-0.998999, 0.0447518, 0)
                twistAxis2: Qt.vector3d(-0.998999, 0.0447518, 0)
                planeAxis1: Qt.vector3d(0, -6.95325e-06, 1)
                planeAxis2: Qt.vector3d(0, -6.95325e-06, 1)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 30
                planeHalfConeAngle: 30
            }
            RagdollPart {
                id: tail1
                jointName: "Bip01 Tail1"
                mass: 3
                position: Qt.vector3d(0.389806, -0.000224397, 0)
                rotation: Qt.quaternion(0.999774, 0, 0, 0.0212484)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.141, -0.0073, -0.0035)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0804
                        height: 0.2017
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.389806, -0.000224397, 0)
                    position2: Qt.vector3d(0.389806, -0.000224397, 0)
                    twistAxis1: Qt.vector3d(0.999096, 0.0424872, 0)
                    twistAxis2: Qt.vector3d(0.999096, 0.0424872, 0)
                    planeAxis1: Qt.vector3d(0, -9.99096e-07, 0.999999)
                    planeAxis2: Qt.vector3d(0, -9.99096e-07, 0.999999)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 30
                    planeHalfConeAngle: 30
                }
                RagdollPart {
                    id: tail2
                    jointName: "Bip01 Tail2"
                    mass: 2
                    position: Qt.vector3d(0.282061, -0.00019028, 0)
                    rotation: Qt.quaternion(0.999749, 0, 0, -0.0223811)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.1196, 0.0013, -0.0035)
                        eulerRotation: Qt.vector3d(0, 0, -90)
                        shape: CapsuleShape {
                            diameter: 0.0612
                            height: 0.178
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.282061, -0.00019028, 0)
                        position2: Qt.vector3d(0.282061, -0.00019028, 0)
                        twistAxis1: Qt.vector3d(0.998996, -0.0447509, 0)
                        twistAxis2: Qt.vector3d(0.998996, -0.0447509, 0)
                        planeAxis1: Qt.vector3d(0, 0, 0.999998)
                        planeAxis2: Qt.vector3d(0, 0, 0.999998)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 30
                        planeHalfConeAngle: 30
                    }
                    RagdollPart {
                        id: tail3
                        jointName: "Bip01 Tail3"
                        mass: 1
                        position: Qt.vector3d(0.239218, -0.000160486, 0)
                        rotation: Qt.quaternion(0.999772, 0, 0, 0.0212484)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.1009, -0.0135, -0.0035)
                            eulerRotation: Qt.vector3d(0, 0, -90)
                            shape: CapsuleShape {
                                diameter: 0.0635
                                height: 0.1382
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.239218, -0.000160486, 0)
                            position2: Qt.vector3d(0.239218, -0.000160486, 0)
                            twistAxis1: Qt.vector3d(0.999094, 0.0424871, 0)
                            twistAxis2: Qt.vector3d(0.999094, 0.0424871, 0)
                            planeAxis1: Qt.vector3d(0, 9.99094e-07, 0.999997)
                            planeAxis2: Qt.vector3d(0, 9.99094e-07, 0.999997)
                            twistMinAngle: -10
                            twistMaxAngle: 10
                            normalHalfConeAngle: 30
                            planeHalfConeAngle: 30
                        }
                        RagdollPart {
                            id: tail4
                            jointName: "Bip01 Tail4"
                            mass: 0.5
                            position: Qt.vector3d(0.201728, -0.00012389, 0)
                            rotation: Qt.quaternion(0.999747, 0, 0, -0.0223811)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0797, 0.0115, -0.0035)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.0113
                                    height: 0.1481
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.201728, -0.00012389, 0)
                                position2: Qt.vector3d(0.201728, -0.00012389, 0)
                                twistAxis1: Qt.vector3d(0.998993, -0.0447508, 0)
                                twistAxis2: Qt.vector3d(0.998993, -0.0447508, 0)
                                planeAxis1: Qt.vector3d(0, -9.98994e-07, 0.999995)
                                planeAxis2: Qt.vector3d(0, -9.98994e-07, 0.999995)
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
    }
}
