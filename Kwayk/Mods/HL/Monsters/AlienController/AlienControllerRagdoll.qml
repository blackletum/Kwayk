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
        leftLeg,
        leftLeg1,
        leftFoot,
        rightLeg,
        rightLeg1,
        rightFoot,
        spine,
        spine1,
        spine2,
        leftArm,
        leftArm1,
        leftArm2,
        rightArm,
        rightArm1,
        rightArm2,
        head
    ]

    RagdollPart {
        id: pelvis
        jointName: "Bip01 Pelvis"
        mass: 8
        position: Qt.vector3d(0.00280261, 0.133827, 0.00216854)
        rotation: Qt.quaternion(0.420643, -0.568392, -0.420675, 0.56835)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(-0.0202, -0.0085, -0.002)
            shape: BoxShape {
                extents: Qt.vector3d(0.142, 0.0958, 0.0799)
            }
        }
        RagdollPart {
            id: leftLeg
            jointName: "Bip01 L Leg"
            mass: 5
            position: Qt.vector3d(0, 0, 0.0282602)
            rotation: Qt.quaternion(0.202939, -0.105181, -0.888199, -0.398568)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0619, -0.0043, 0.0034)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0391
                    height: 0.0847
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, 0.0282602)
                position2: Qt.vector3d(0, 0, 0.0282602)
                twistAxis1: Qt.vector3d(-0.895507, 0.0250733, 0.444344)
                twistAxis2: Qt.vector3d(-0.895507, 0.0250733, 0.444344)
                planeAxis1: Qt.vector3d(-0.276657, 0.750706, -0.59992)
                planeAxis2: Qt.vector3d(-0.276657, 0.750706, -0.59992)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: leftLeg1
                jointName: "Bip01 L Leg1"
                mass: 3.5
                position: Qt.vector3d(0.109536, 0, 0)
                rotation: Qt.quaternion(0.843888, 0, 0, -0.53652)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0404, 0.0006, -0.0018)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0224
                        height: 0.0583
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.109536, 0, 0)
                    position2: Qt.vector3d(0.109536, 0, 0)
                    twistAxis1: Qt.vector3d(0.424293, -0.905526, 0)
                    twistAxis2: Qt.vector3d(0.424293, -0.905526, 0)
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
                    position: Qt.vector3d(0.0807434, 0, 0)
                    rotation: Qt.quaternion(0.844677, -0.0344719, -0.345196, -0.407643)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0171, 0.0163, -0.0043)
                        eulerRotation: Qt.vector3d(90, 0, 0)
                        shape: CapsuleShape {
                            diameter: 0.0427
                            height: 0.0429
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.0807434, 0, 0)
                        position2: Qt.vector3d(0.0807434, 0, 0)
                        twistAxis1: Qt.vector3d(0.429334, -0.664854, 0.611263)
                        twistAxis2: Qt.vector3d(0.429334, -0.664854, 0.611263)
                        planeAxis1: Qt.vector3d(-0.555054, 0.339669, 0.759303)
                        planeAxis2: Qt.vector3d(-0.555054, 0.339669, 0.759303)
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
            position: Qt.vector3d(0, 0, -0.0282602)
            rotation: Qt.quaternion(0.188986, 0.0997261, 0.888924, -0.405158)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0632, -0.0036, -0.0073)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0304
                    height: 0.0961
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, -0.0282602)
                position2: Qt.vector3d(0, 0, -0.0282602)
                twistAxis1: Qt.vector3d(-0.908678, 0.0241595, -0.416798)
                twistAxis2: Qt.vector3d(-0.908678, 0.0241595, -0.416798)
                planeAxis1: Qt.vector3d(0.255179, -0.758003, -0.600262)
                planeAxis2: Qt.vector3d(0.255179, -0.758003, -0.600262)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: rightLeg1
                jointName: "Bip01 R Leg1"
                mass: 3.5
                position: Qt.vector3d(0.109536, 0, 0)
                rotation: Qt.quaternion(0.83404, 0, 0, -0.551704)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0404, 0.0019, 0.0028)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.027
                        height: 0.0537
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.109536, 0, 0)
                    position2: Qt.vector3d(0.109536, 0, 0)
                    twistAxis1: Qt.vector3d(0.391245, -0.920286, 0)
                    twistAxis2: Qt.vector3d(0.391245, -0.920286, 0)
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
                    position: Qt.vector3d(0.0807434, 0, 0)
                    rotation: Qt.quaternion(0.859449, 0.0333531, 0.340792, -0.379599)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0173, 0.0164, 0.0043)
                        eulerRotation: Qt.vector3d(90, 0, 0)
                        shape: CapsuleShape {
                            diameter: 0.0436
                            height: 0.042
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.0807434, 0, 0)
                        position2: Qt.vector3d(0.0807434, 0, 0)
                        twistAxis1: Qt.vector3d(0.47953, -0.629759, -0.611108)
                        twistAxis2: Qt.vector3d(0.47953, -0.629759, -0.611108)
                        planeAxis1: Qt.vector3d(0.560465, -0.316059, 0.765496)
                        planeAxis2: Qt.vector3d(0.560465, -0.316059, 0.765496)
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
            position: Qt.vector3d(0.0365048, -3.83891e-05, 0)
            rotation: Qt.quaternion(0.999647, -2.48584e-06, -5.66236e-07, 0.0265651)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0245, -0.0013, -0.0016)
                shape: BoxShape {
                    extents: Qt.vector3d(0.049, 0.0634, 0.0857)
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.0365048, -3.83891e-05, 0)
                position2: Qt.vector3d(0.0365048, -3.83891e-05, 0)
                twistAxis1: Qt.vector3d(0.998588, 0.0531114, 9.99999e-07)
                twistAxis2: Qt.vector3d(0.998588, 0.0531114, 9.99999e-07)
                planeAxis1: Qt.vector3d(-1.26415e-06, 4.93984e-06, 1)
                planeAxis2: Qt.vector3d(-1.26415e-06, 4.93984e-06, 1)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
            RagdollPart {
                id: spine1
                jointName: "Bip01 Spine1"
                mass: 5
                position: Qt.vector3d(0.0489763, -5.36144e-05, 0)
                rotation: Qt.quaternion(0.994974, 5.47558e-07, 0, -0.100136)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.034, -0.001, -0.0015)
                    shape: BoxShape {
                        extents: Qt.vector3d(0.0681, 0.1166, 0.1517)
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.0489763, -5.36144e-05, 0)
                    position2: Qt.vector3d(0.0489763, -5.36144e-05, 0)
                    twistAxis1: Qt.vector3d(0.979946, -0.199265, -1e-06)
                    twistAxis2: Qt.vector3d(0.979946, -0.199265, -1e-06)
                    planeAxis1: Qt.vector3d(7.8068e-07, -1.17922e-06, 1)
                    planeAxis2: Qt.vector3d(7.8068e-07, -1.17922e-06, 1)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 20
                    planeHalfConeAngle: 20
                }
                RagdollPart {
                    id: spine2
                    jointName: "Bip01 Spine2"
                    mass: 5
                    position: Qt.vector3d(0.0680823, -3.73963e-05, 0)
                    rotation: Qt.quaternion(0.994974, 0, 0, -0.100134)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0238, 0.0158, -0.0027)
                        shape: BoxShape {
                            extents: Qt.vector3d(0.0476, 0.0316, 0.0568)
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.0680823, -3.73963e-05, 0)
                        position2: Qt.vector3d(0.0680823, -3.73963e-05, 0)
                        twistAxis1: Qt.vector3d(0.979946, -0.199261, 0)
                        twistAxis2: Qt.vector3d(0.979946, -0.199261, 0)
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
                        position: Qt.vector3d(0.0475576, 0, 0.0302384)
                        rotation: Qt.quaternion(0.0695753, -0.590975, 0.0946784, -0.798088)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0356, 0.0129, -0.0006)
                            eulerRotation: Qt.vector3d(0, 0, -90)
                            shape: CapsuleShape {
                                diameter: 0.0569
                                height: 0.0144
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0475576, 0, 0.0302384)
                            position2: Qt.vector3d(0.0475576, 0, 0.0302384)
                            twistAxis1: Qt.vector3d(-0.291816, -0.22296, 0.930125)
                            twistAxis2: Qt.vector3d(-0.291816, -0.22296, 0.930125)
                            planeAxis1: Qt.vector3d(0.956474, -0.0688887, 0.283569)
                            planeAxis2: Qt.vector3d(0.956474, -0.0688887, 0.283569)
                            twistMinAngle: -5
                            twistMaxAngle: 5
                            normalHalfConeAngle: 10
                            planeHalfConeAngle: 10
                        }
                        RagdollPart {
                            id: leftArm1
                            jointName: "Bip01 L Arm1"
                            mass: 2
                            position: Qt.vector3d(0.0712723, 0, 0)
                            rotation: Qt.quaternion(0.76497, 0.589996, 0.224753, -0.127322)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0708, -0.0095, 0.0086)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.0512
                                    height: 0.0942
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0712723, 0, 0)
                                position2: Qt.vector3d(0.0712723, 0, 0)
                                twistAxis1: Qt.vector3d(0.86655, 0.0704117, -0.494098)
                                twistAxis2: Qt.vector3d(0.86655, 0.0704117, -0.494098)
                                planeAxis1: Qt.vector3d(0.19362, -0.95989, 0.202781)
                                planeAxis2: Qt.vector3d(0.19362, -0.95989, 0.202781)
                                twistMinAngle: -30
                                twistMaxAngle: 30
                                normalHalfConeAngle: 70
                                planeHalfConeAngle: 70
                            }
                            RagdollPart {
                                id: leftArm2
                                jointName: "Bip01 L Arm2"
                                mass: 1.5
                                position: Qt.vector3d(0.136497, 0, 0)
                                rotation: Qt.quaternion(0.732378, 0, 0, -0.680898)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0868, 0.0053, -0.0039)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.0282
                                        height: 0.1465
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.136497, 0, 0)
                                    position2: Qt.vector3d(0.136497, 0, 0)
                                    twistAxis1: Qt.vector3d(0.0727554, -0.997349, 0)
                                    twistAxis2: Qt.vector3d(0.0727554, -0.997349, 0)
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
                        position: Qt.vector3d(0.0475575, 0, -0.0302384)
                        rotation: Qt.quaternion(0.0675005, 0.573442, -0.0961568, -0.810779)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0362, 0.0123, -0.0016)
                            eulerRotation: Qt.vector3d(0, 0, -90)
                            shape: CapsuleShape {
                                diameter: 0.0564
                                height: 0.0159
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0475575, 0, -0.0302384)
                            position2: Qt.vector3d(0.0475575, 0, -0.0302384)
                            twistAxis1: Qt.vector3d(-0.333217, -0.219737, -0.916888)
                            twistAxis2: Qt.vector3d(-0.333217, -0.219737, -0.916888)
                            planeAxis1: Qt.vector3d(-0.942851, 0.0785085, 0.323837)
                            planeAxis2: Qt.vector3d(-0.942851, 0.0785085, 0.323837)
                            twistMinAngle: -5
                            twistMaxAngle: 5
                            normalHalfConeAngle: 10
                            planeHalfConeAngle: 10
                        }
                        RagdollPart {
                            id: rightArm1
                            jointName: "Bip01 R Arm1"
                            mass: 2
                            position: Qt.vector3d(0.0712723, 0, 0)
                            rotation: Qt.quaternion(0.766313, -0.593494, -0.214643, -0.120243)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0679, -0.0058, -0.0101)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.0481
                                    height: 0.089
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0712723, 0, 0)
                                position2: Qt.vector3d(0.0712723, 0, 0)
                                twistAxis1: Qt.vector3d(0.878941, 0.0704911, 0.471694)
                                twistAxis2: Qt.vector3d(0.878941, 0.0704911, 0.471694)
                                planeAxis1: Qt.vector3d(-0.18624, 0.961223, 0.203387)
                                planeAxis2: Qt.vector3d(-0.18624, 0.961223, 0.203387)
                                twistMinAngle: -30
                                twistMaxAngle: 30
                                normalHalfConeAngle: 70
                                planeHalfConeAngle: 70
                            }
                            RagdollPart {
                                id: rightArm2
                                jointName: "Bip01 R Arm2"
                                mass: 1.5
                                position: Qt.vector3d(0.136497, 0, 0)
                                rotation: Qt.quaternion(0.744053, 0, 0, -0.66812)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0869, 0.0011, 0.0017)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.0297
                                        height: 0.1448
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.136497, 0, 0)
                                    position2: Qt.vector3d(0.136497, 0, 0)
                                    twistAxis1: Qt.vector3d(0.107231, -0.994233, 0)
                                    twistAxis2: Qt.vector3d(0.107231, -0.994233, 0)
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
                    RagdollPart {
                        id: head
                        jointName: "Bip01 Head"
                        mass: 4
                        position: Qt.vector3d(0.0511519, 0.00535823, 0)
                        rotation: Qt.quaternion(0.913793, 0, -1.11258e-06, 0.40618)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0789, -0.0376, -0.0085)
                            shape: BoxShape {
                                extents: Qt.vector3d(0.3361, 0.2935, 0.337)
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0511519, 0.00535823, 0)
                            position2: Qt.vector3d(0.0511519, 0.00535823, 0)
                            twistAxis1: Qt.vector3d(0.670036, 0.74233, 2.12292e-06)
                            twistAxis2: Qt.vector3d(0.670036, 0.74233, 2.12292e-06)
                            planeAxis1: Qt.vector3d(-1.94374e-06, -1.10537e-06, 1)
                            planeAxis2: Qt.vector3d(-1.94374e-06, -1.10537e-06, 1)
                            twistMinAngle: -20
                            twistMaxAngle: 20
                            normalHalfConeAngle: 35
                            planeHalfConeAngle: 35
                        }
                    }
                }
            }
        }
    }
}
