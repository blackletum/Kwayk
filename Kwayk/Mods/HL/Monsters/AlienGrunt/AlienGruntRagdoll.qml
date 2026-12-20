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
        mass: 8
        position: Qt.vector3d(-0.00470682, 0.36968, -0.0302397)
        rotation: Qt.quaternion(0.4031, -0.580958, -0.403103, 0.580953)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(-0.0297, -0.0382, -0.0011)
            shape: BoxShape {
                extents: Qt.vector3d(0.1596, 0.2283, 0.27)
            }
        }
        RagdollPart {
            id: leftLeg
            jointName: "Bip01 L Leg"
            mass: 5
            position: Qt.vector3d(0, 0, 0.0684928)
            rotation: Qt.quaternion(0.184055, -0.141804, 0.0303472, -0.97216)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.1177, -0.0206, 0)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.1507
                    height: 0.0848
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, 0.0684928)
                position2: Qt.vector3d(0, 0, 0.0684928)
                twistAxis1: Qt.vector3d(-0.892031, -0.366469, 0.264541)
                twistAxis2: Qt.vector3d(-0.892031, -0.366469, 0.264541)
                planeAxis1: Qt.vector3d(0.286883, -0.0068052, 0.957942)
                planeAxis2: Qt.vector3d(0.286883, -0.0068052, 0.957942)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: leftLeg1
                jointName: "Bip01 L Leg1"
                mass: 3.5
                position: Qt.vector3d(0.219343, 0, 0)
                rotation: Qt.quaternion(0.796496, 0, 0, -0.604644)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0737, 0.0174, -0.0268)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0929
                        height: 0.0926
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.219343, 0, 0)
                    position2: Qt.vector3d(0.219343, 0, 0)
                    twistAxis1: Qt.vector3d(0.268812, -0.963193, 0)
                    twistAxis2: Qt.vector3d(0.268812, -0.963193, 0)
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
                    position: Qt.vector3d(0.117586, 0, 0)
                    rotation: Qt.quaternion(0.083929, 0.949967, 0.276658, -0.118233)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.052, 0.0644, 0.0075)
                        shape: CapsuleShape {
                            diameter: 0.1281
                            height: 0.0647
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.117586, 0, 0)
                        position2: Qt.vector3d(0.117586, 0, 0)
                        twistAxis1: Qt.vector3d(0.818963, 0.505786, -0.271074)
                        twistAxis2: Qt.vector3d(0.818963, 0.505786, -0.271074)
                        planeAxis1: Qt.vector3d(-0.178196, -0.22488, -0.957954)
                        planeAxis2: Qt.vector3d(-0.178196, -0.22488, -0.957954)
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
            position: Qt.vector3d(0, 0, -0.0684928)
            rotation: Qt.quaternion(0.172194, 0.113561, -0.0284288, -0.978082)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.1166, -0.0175, -0.0053)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.1382
                    height: 0.095
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, -0.0684928)
                position2: Qt.vector3d(0, 0, -0.0684928)
                twistAxis1: Qt.vector3d(-0.914906, -0.343297, -0.212353)
                twistAxis2: Qt.vector3d(-0.914906, -0.343297, -0.212353)
                planeAxis1: Qt.vector3d(-0.231934, 0.0165023, 0.972591)
                planeAxis2: Qt.vector3d(-0.231934, 0.0165023, 0.972591)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: rightLeg1
                jointName: "Bip01 R Leg1"
                mass: 3.5
                position: Qt.vector3d(0.221315, 0, 0)
                rotation: Qt.quaternion(0.798874, 0, 0, -0.601499)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0672, 0.0055, 0.0103)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.1216
                        height: 0.0598
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.221315, 0, 0)
                    position2: Qt.vector3d(0.221315, 0, 0)
                    twistAxis1: Qt.vector3d(0.276399, -0.961044, 0)
                    twistAxis2: Qt.vector3d(0.276399, -0.961044, 0)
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
                    position: Qt.vector3d(0.109006, 0, 0)
                    rotation: Qt.quaternion(0.0635933, -0.949748, -0.290317, -0.0982388)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0568, 0.0675, 0.0076)
                        shape: CapsuleShape {
                            diameter: 0.1137
                            height: 0.0791
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.109006, 0, 0)
                        position2: Qt.vector3d(0.109006, 0, 0)
                        twistAxis1: Qt.vector3d(0.812131, 0.538961, 0.223529)
                        twistAxis2: Qt.vector3d(0.812131, 0.538961, 0.223529)
                        planeAxis1: Qt.vector3d(0.14968, 0.177836, -0.97261)
                        planeAxis2: Qt.vector3d(0.14968, 0.177836, -0.97261)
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
            mass: 5
            position: Qt.vector3d(0.0227157, -0.0540686, 0)
            rotation: Qt.quaternion(0.989087, -2.12551e-06, -6.94422e-07, -0.147333)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0336, 0.0262, -0.0004)
                shape: BoxShape {
                    extents: Qt.vector3d(0.0721, 0.1756, 0.2366)
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.0227157, -0.0540686, 0)
                position2: Qt.vector3d(0.0227157, -0.0540686, 0)
                twistAxis1: Qt.vector3d(0.956586, -0.29145, 2e-06)
                twistAxis2: Qt.vector3d(0.956586, -0.29145, 2e-06)
                planeAxis1: Qt.vector3d(-7.47372e-07, 4.40925e-06, 1)
                planeAxis2: Qt.vector3d(-7.47372e-07, 4.40925e-06, 1)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
            RagdollPart {
                id: spine1
                jointName: "Bip01 Spine1"
                mass: 5
                position: Qt.vector3d(0.0580181, -5.41881e-05, 0)
                rotation: Qt.quaternion(0.997992, -0.0043522, -0.000270305, -0.0631948)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0336, 0.0062, -0.0004)
                    shape: BoxShape {
                        extents: Qt.vector3d(0.0721, 0.2156, 0.2366)
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.0580181, -5.41881e-05, 0)
                    position2: Qt.vector3d(0.0580181, -5.41881e-05, 0)
                    twistAxis1: Qt.vector3d(0.992013, -0.126133, 0.0010896)
                    twistAxis2: Qt.vector3d(0.992013, -0.126133, 0.0010896)
                    planeAxis1: Qt.vector3d(1.05484e-05, 0.00872109, 0.999963)
                    planeAxis2: Qt.vector3d(1.05484e-05, 0.00872109, 0.999963)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 20
                    planeHalfConeAngle: 20
                }
                RagdollPart {
                    id: spine2
                    jointName: "Bip01 Spine2"
                    mass: 5
                    position: Qt.vector3d(0.069566, -5.12619e-05, 0)
                    rotation: Qt.quaternion(0.998515, 0, 0, -0.0544833)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.029, 0.0615, -0.0009)
                        shape: BoxShape {
                            extents: Qt.vector3d(0.0713, 0.1233, 0.2418)
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.069566, -5.12619e-05, 0)
                        position2: Qt.vector3d(0.069566, -5.12619e-05, 0)
                        twistAxis1: Qt.vector3d(0.994064, -0.108805, 0)
                        twistAxis2: Qt.vector3d(0.994064, -0.108805, 0)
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
                        mass: 6
                        position: Qt.vector3d(0.0646299, -7.55712e-05, 0)
                        rotation: Qt.quaternion(0.999104, 0.00870942, 0.000352735, -0.0414108)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0174, -0.0249, 0.0023)
                            shape: BoxShape {
                                extents: Qt.vector3d(0.1554, 0.2502, 0.2494)
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0646299, -7.55712e-05, 0)
                            position2: Qt.vector3d(0.0646299, -7.55712e-05, 0)
                            twistAxis1: Qt.vector3d(0.99657, -0.0827412, -0.00142617)
                            twistAxis2: Qt.vector3d(0.99657, -0.0827412, -0.00142617)
                            planeAxis1: Qt.vector3d(-1.64902e-05, -0.0174324, 0.999848)
                            planeAxis2: Qt.vector3d(-1.64902e-05, -0.0174324, 0.999848)
                            twistMinAngle: -10
                            twistMaxAngle: 10
                            normalHalfConeAngle: 20
                            planeHalfConeAngle: 20
                        }
                        RagdollPart {
                            id: head
                            jointName: "Bip01 Head"
                            mass: 4
                            position: Qt.vector3d(0.121223, -0.00116163, 0)
                            rotation: Qt.quaternion(0.953229, -0.00412556, 0.00198917, 0.302215)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0021, 0.0053, -0.002)
                                shape: BoxShape {
                                    extents: Qt.vector3d(0.2447, 0.2937, 0.1586)
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.121223, -0.00116163, 0)
                                position2: Qt.vector3d(0.121223, -0.00116163, 0)
                                twistAxis1: Qt.vector3d(0.817324, 0.576143, -0.00628587)
                                twistAxis2: Qt.vector3d(0.817324, 0.576143, -0.00628587)
                                planeAxis1: Qt.vector3d(0.00129865, 0.00906751, 0.999958)
                                planeAxis2: Qt.vector3d(0.00129865, 0.00906751, 0.999958)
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
                            position: Qt.vector3d(0.0950815, 0, 0.0562217)
                            rotation: Qt.quaternion(0.00581904, 0.632957, 0.00649757, 0.774138)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0671, 0.0325, -0.0112)
                                eulerRotation: Qt.vector3d(90, 0, 0)
                                shape: CapsuleShape {
                                    diameter: 0.1342
                                    height: 0.0347
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0950815, 0, 0.0562217)
                                position2: Qt.vector3d(0.0950815, 0, 0.0562217)
                                twistAxis1: Qt.vector3d(-0.198663, 0.0172348, 0.979916)
                                twistAxis2: Qt.vector3d(-0.198663, 0.0172348, 0.979916)
                                planeAxis1: Qt.vector3d(0.980068, 0.00269362, 0.198647)
                                planeAxis2: Qt.vector3d(0.980068, 0.00269362, 0.198647)
                                twistMinAngle: -5
                                twistMaxAngle: 5
                                normalHalfConeAngle: 10
                                planeHalfConeAngle: 10
                            }
                            RagdollPart {
                                id: leftArm1
                                jointName: "Bip01 L Arm1"
                                mass: 2
                                position: Qt.vector3d(0.131127, 0, 0)
                                rotation: Qt.quaternion(0.838003, 0.229611, 0.454043, 0.197168)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0617, -0.0052, 0.0257)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.1861
                                        height: 0.1539
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.131127, 0, 0)
                                    position2: Qt.vector3d(0.131127, 0, 0)
                                    twistAxis1: Qt.vector3d(0.50994, 0.538961, -0.670435)
                                    twistAxis2: Qt.vector3d(0.50994, 0.538961, -0.670435)
                                    planeAxis1: Qt.vector3d(0.851523, -0.205784, 0.482248)
                                    planeAxis2: Qt.vector3d(0.851523, -0.205784, 0.482248)
                                    twistMinAngle: -30
                                    twistMaxAngle: 30
                                    normalHalfConeAngle: 70
                                    planeHalfConeAngle: 70
                                }
                                RagdollPart {
                                    id: leftArm2
                                    jointName: "Bip01 L Arm2"
                                    mass: 1.5
                                    position: Qt.vector3d(0.231672, 0, 0)
                                    rotation: Qt.quaternion(0.791092, 0, 0, -0.611697)
                                    shape: RotatedTranslatedShape {
                                        position: Qt.vector3d(0.1426, -0.0019, -0.0102)
                                        eulerRotation: Qt.vector3d(0, 0, -90)
                                        shape: CapsuleShape {
                                            diameter: 0.1507
                                            height: 0.1345
                                        }
                                    }
                                    constraintToParent: SwingTwistConstraintSettings {
                                        position1: Qt.vector3d(0.231672, 0, 0)
                                        position2: Qt.vector3d(0.231672, 0, 0)
                                        twistAxis1: Qt.vector3d(0.251653, -0.967817, 0)
                                        twistAxis2: Qt.vector3d(0.251653, -0.967817, 0)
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
                            mass: 1
                            position: Qt.vector3d(0.0950815, 0, -0.0562217)
                            rotation: Qt.quaternion(0.138806, 0.654696, -0.154639, -0.726769)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0842, 0.0145, 0.011)
                                shape: CapsuleShape {
                                    diameter: 0.1684
                                    height: 0.0359
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0950815, 0, -0.0562217)
                                position2: Qt.vector3d(0.0950815, 0, -0.0562217)
                                twistAxis1: Qt.vector3d(-0.104213, -0.404242, -0.908696)
                                twistAxis2: Qt.vector3d(-0.104213, -0.404242, -0.908696)
                                planeAxis1: Qt.vector3d(-0.994555, 0.0430222, 0.0949207)
                                planeAxis2: Qt.vector3d(-0.994555, 0.0430222, 0.0949207)
                                twistMinAngle: -5
                                twistMaxAngle: 5
                                normalHalfConeAngle: 10
                                planeHalfConeAngle: 10
                            }
                            RagdollPart {
                                id: rightArm1
                                jointName: "Bip01 R Arm1"
                                mass: 2
                                position: Qt.vector3d(0.138927, 0, 0)
                                rotation: Qt.quaternion(0.820001, -0.303579, -0.481646, -0.0587724)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0779, -0.0065, -0.0261)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.1874
                                        height: 0.1873
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.138927, 0, 0)
                                    position2: Qt.vector3d(0.138927, 0, 0)
                                    twistAxis1: Qt.vector3d(0.529125, 0.196048, 0.825585)
                                    twistAxis2: Qt.vector3d(0.529125, 0.196048, 0.825585)
                                    planeAxis1: Qt.vector3d(-0.754216, 0.554485, 0.351713)
                                    planeAxis2: Qt.vector3d(-0.754216, 0.554485, 0.351713)
                                    twistMinAngle: -30
                                    twistMaxAngle: 30
                                    normalHalfConeAngle: 70
                                    planeHalfConeAngle: 70
                                }
                                RagdollPart {
                                    id: rightArm2
                                    jointName: "Bip01 R Arm2"
                                    mass: 1.5
                                    position: Qt.vector3d(0.223637, 0, 0)
                                    rotation: Qt.quaternion(0.842712, 0, 0, -0.538364)
                                    shape: RotatedTranslatedShape {
                                        position: Qt.vector3d(0.2539, -0.029, 0.0096)
                                        eulerRotation: Qt.vector3d(0, 0, -90)
                                        shape: CapsuleShape {
                                            diameter: 0.202
                                            height: 0.3057
                                        }
                                    }
                                    constraintToParent: SwingTwistConstraintSettings {
                                        position1: Qt.vector3d(0.223637, 0, 0)
                                        position2: Qt.vector3d(0.223637, 0, 0)
                                        twistAxis1: Qt.vector3d(0.420328, -0.907372, 0)
                                        twistAxis2: Qt.vector3d(0.420328, -0.907372, 0)
                                        planeAxis1: Qt.vector3d(0, 0, 0.999999)
                                        planeAxis2: Qt.vector3d(0, 0, 0.999999)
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
