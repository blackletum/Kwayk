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
        head,
        leftArm,
        leftArm1,
        leftArm2,
        rightArm,
        rightArm1,
        rightArm2,
        leftLeg,
        leftLeg1,
        leftFoot,
        rightLeg,
        rightLeg1,
        rightFoot
    ]

    RagdollPart {
        id: pelvis
        jointName: "Bip02 Pelvis"
        mass: 8
        position: Qt.vector3d(0.00200149, 0.353195, -0.0236818)
        rotation: Qt.quaternion(0.49998, -0.50002, -0.50002, 0.49998)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(0.01, 0, 0)
            eulerRotation: Qt.vector3d(90, 0, 0)
            shape: CapsuleShape {
                diameter: 0.08
                height: 0.06
            }
        }
        RagdollPart {
            id: spine
            jointName: "Bip02 Spine"
            mass: 5
            position: Qt.vector3d(0.0348897, -4.23342e-05, 0)
            rotation: Qt.quaternion(0.99761, 0.0566123, -0.0022421, 0.0395584)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.027, 0, 0)
                eulerRotation: Qt.vector3d(90, 0, 0)
                shape: CapsuleShape {
                    diameter: 0.07
                    height: 0.07
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.0348897, -4.23342e-05, 0)
                position2: Qt.vector3d(0.0348897, -4.23342e-05, 0)
                twistAxis1: Qt.vector3d(0.996861, 0.0786738, 0.00895247)
                twistAxis2: Qt.vector3d(0.996861, 0.0786738, 0.00895247)
                planeAxis1: Qt.vector3d(5.50125e-06, -0.113131, 0.993581)
                planeAxis2: Qt.vector3d(5.50125e-06, -0.113131, 0.993581)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
            RagdollPart {
                id: spine1
                jointName: "Bip02 Spine1"
                mass: 5
                position: Qt.vector3d(0.0531853, -4.53778e-05, 0)
                rotation: Qt.quaternion(0.999793, -0.0129633, -0.00853807, 0.0131876)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.028, 0, 0)
                    eulerRotation: Qt.vector3d(90, 0, 0)
                    shape: CapsuleShape {
                        diameter: 0.08
                        height: 0.07
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.0531853, -4.53778e-05, 0)
                    position2: Qt.vector3d(0.0531853, -4.53778e-05, 0)
                    twistAxis1: Qt.vector3d(0.999507, 0.0265911, 0.0167307)
                    twistAxis2: Qt.vector3d(0.999507, 0.0265911, 0.0167307)
                    planeAxis1: Qt.vector3d(-0.0174145, 0.025696, 0.999519)
                    planeAxis2: Qt.vector3d(-0.0174145, 0.025696, 0.999519)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 20
                    planeHalfConeAngle: 20
                }
                RagdollPart {
                    id: spine2
                    jointName: "Bip02 Spine2"
                    mass: 6
                    position: Qt.vector3d(0.0570183, -5.49182e-05, 0)
                    rotation: Qt.quaternion(0.999753, 0.0217955, -0.000112554, 0.00435671)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.04, 0, 0)
                        eulerRotation: Qt.vector3d(90, 0, 0)
                        shape: CapsuleShape {
                            diameter: 0.09
                            height: 0.08
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.0570183, -5.49182e-05, 0)
                        position2: Qt.vector3d(0.0570183, -5.49182e-05, 0)
                        twistAxis1: Qt.vector3d(0.999962, 0.00870636, 0.000414966)
                        twistAxis2: Qt.vector3d(0.999962, 0.00870636, 0.000414966)
                        planeAxis1: Qt.vector3d(-3.51391e-05, -0.0435812, 0.99905)
                        planeAxis2: Qt.vector3d(-3.51391e-05, -0.0435812, 0.99905)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 20
                        planeHalfConeAngle: 20
                    }
                    RagdollPart {
                        id: head
                        jointName: "Bip02 Head"
                        mass: 4
                        position: Qt.vector3d(0.0918142, 0.00828278, 0)
                        rotation: Qt.quaternion(0.996842, -0.0642067, 0.0177032, 0.0432453)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.045, 0.01, 0)
                            eulerRotation: Qt.vector3d(0, 0, -90)
                            shape: CapsuleShape {
                                diameter: 0.08
                                height: 0.02
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0918142, 0.00828278, 0)
                            position2: Qt.vector3d(0.0918142, 0.00828278, 0)
                            twistAxis1: Qt.vector3d(0.995633, 0.0839441, -0.0408479)
                            twistAxis2: Qt.vector3d(0.995633, 0.0839441, -0.0408479)
                            planeAxis1: Qt.vector3d(0.0297413, 0.129539, 0.991129)
                            planeAxis2: Qt.vector3d(0.0297413, 0.129539, 0.991129)
                            twistMinAngle: -20
                            twistMaxAngle: 20
                            normalHalfConeAngle: 35
                            planeHalfConeAngle: 35
                        }
                    }
                    RagdollPart {
                        id: leftArm
                        jointName: "Bip02 L Arm"
                        mass: 1
                        position: Qt.vector3d(0.0689883, 0, 0.020083)
                        rotation: Qt.quaternion(0.164027, 0.611508, 0.200022, 0.747759)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.024, 0, 0)
                            eulerRotation: Qt.vector3d(0, 0, -90)
                            shape: CapsuleShape {
                                diameter: 0.035
                                height: 0.012
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0689883, 0, 0.020083)
                            position2: Qt.vector3d(0.0689883, 0, 0.020083)
                            twistAxis1: Qt.vector3d(-0.198305, 0.489935, 0.848903)
                            twistAxis2: Qt.vector3d(-0.198305, 0.489935, 0.848903)
                            planeAxis1: Qt.vector3d(0.980139, 0.0985293, 0.172096)
                            planeAxis2: Qt.vector3d(0.980139, 0.0985293, 0.172096)
                            twistMinAngle: -5
                            twistMaxAngle: 5
                            normalHalfConeAngle: 10
                            planeHalfConeAngle: 10
                        }
                        RagdollPart {
                            id: leftArm1
                            jointName: "Bip02 L Arm1"
                            mass: 2
                            position: Qt.vector3d(0.047469, 0, 0)
                            rotation: Qt.quaternion(0.826563, -0.251664, 0.50253, -0.0303812)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.055, 0, 0)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.04
                                    height: 0.07
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.047469, 0, 0)
                                position2: Qt.vector3d(0.047469, 0, 0)
                                twistAxis1: Qt.vector3d(0.493082, -0.303161, -0.815454)
                                twistAxis2: Qt.vector3d(0.493082, -0.303161, -0.815454)
                                planeAxis1: Qt.vector3d(0.846037, 0.385497, 0.368258)
                                planeAxis2: Qt.vector3d(0.846037, 0.385497, 0.368258)
                                twistMinAngle: -30
                                twistMaxAngle: 30
                                normalHalfConeAngle: 70
                                planeHalfConeAngle: 70
                            }
                            RagdollPart {
                                id: leftArm2
                                jointName: "Bip02 L Arm2"
                                mass: 1.5
                                position: Qt.vector3d(0.109505, 0, 0)
                                rotation: Qt.quaternion(0.994561, 0, 0, -0.104159)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.07, 0, 0)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.035
                                        height: 0.11
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.109505, 0, 0)
                                    position2: Qt.vector3d(0.109505, 0, 0)
                                    twistAxis1: Qt.vector3d(0.978302, -0.207185, 0)
                                    twistAxis2: Qt.vector3d(0.978302, -0.207185, 0)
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
                        jointName: "Bip02 R Arm"
                        mass: 1
                        position: Qt.vector3d(0.0689883, 0, -0.020083)
                        rotation: Qt.quaternion(-0.214627, -0.598844, 0.260779, 0.726165)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.024, 0, 0)
                            eulerRotation: Qt.vector3d(0, 0, -90)
                            shape: CapsuleShape {
                                diameter: 0.035
                                height: 0.012
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0689883, 0, -0.020083)
                            position2: Qt.vector3d(0.0689883, 0, -0.020083)
                            twistAxis1: Qt.vector3d(-0.190642, -0.624041, -0.757778)
                            twistAxis2: Qt.vector3d(-0.190642, -0.624041, -0.757778)
                            planeAxis1: Qt.vector3d(-0.981659, 0.12168, 0.14676)
                            planeAxis2: Qt.vector3d(-0.981659, 0.12168, 0.14676)
                            twistMinAngle: -5
                            twistMaxAngle: 5
                            normalHalfConeAngle: 10
                            planeHalfConeAngle: 10
                        }
                        RagdollPart {
                            id: rightArm1
                            jointName: "Bip02 R Arm1"
                            mass: 2
                            position: Qt.vector3d(0.047469, 0, 0)
                            rotation: Qt.quaternion(0.791889, -0.333153, -0.511772, -0.0031874)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.055, 0, 0)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.04
                                    height: 0.07
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.047469, 0, 0)
                                position2: Qt.vector3d(0.047469, 0, 0)
                                twistAxis1: Qt.vector3d(0.476158, 0.335949, 0.812657)
                                twistAxis2: Qt.vector3d(0.476158, 0.335949, 0.812657)
                                planeAxis1: Qt.vector3d(-0.808409, 0.530903, 0.254197)
                                planeAxis2: Qt.vector3d(-0.808409, 0.530903, 0.254197)
                                twistMinAngle: -30
                                twistMaxAngle: 30
                                normalHalfConeAngle: 70
                                planeHalfConeAngle: 70
                            }
                            RagdollPart {
                                id: rightArm2
                                jointName: "Bip02 R Arm2"
                                mass: 1.5
                                position: Qt.vector3d(0.109505, 0, 0)
                                rotation: Qt.quaternion(0.995115, 0, 0, -0.09872)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.07, 0, 0)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.035
                                        height: 0.11
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.109505, 0, 0)
                                    position2: Qt.vector3d(0.109505, 0, 0)
                                    twistAxis1: Qt.vector3d(0.980508, -0.196476, 0)
                                    twistAxis2: Qt.vector3d(0.980508, -0.196476, 0)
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
            jointName: "Bip02 L Leg"
            mass: 5
            position: Qt.vector3d(0, 0, 0.0331951)
            rotation: Qt.quaternion(0.0138069, -0.175847, 0.984292, 0.0074627)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.085, 0, 0)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.055
                    height: 0.11
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, 0.0331951)
                position2: Qt.vector3d(0, 0, 0.0331951)
                twistAxis1: Qt.vector3d(-0.937774, -0.345964, -0.0298046)
                twistAxis2: Qt.vector3d(-0.937774, -0.345964, -0.0298046)
                planeAxis1: Qt.vector3d(0.0245555, 0.0195468, -0.999507)
                planeAxis2: Qt.vector3d(0.0245555, 0.0195468, -0.999507)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: leftLeg1
                jointName: "Bip02 L Leg1"
                mass: 3.5
                position: Qt.vector3d(0.168971, 0, 0)
                rotation: Qt.quaternion(1, 0, 0, -0.000932195)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.083, 0, 0)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.045
                        height: 0.12
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.168971, 0, 0)
                    position2: Qt.vector3d(0.168971, 0, 0)
                    twistAxis1: Qt.vector3d(0.999999, -0.00186439, 0)
                    twistAxis2: Qt.vector3d(0.999999, -0.00186439, 0)
                    planeAxis1: Qt.vector3d(0, 0, 1)
                    planeAxis2: Qt.vector3d(0, 0, 1)
                    twistMinAngle: -2
                    twistMaxAngle: 2
                    normalHalfConeAngle: 70
                    planeHalfConeAngle: 5
                }
                RagdollPart {
                    id: leftFoot
                    jointName: "Bip02 L Foot"
                    mass: 1
                    position: Qt.vector3d(0.165897, 0, 0)
                    rotation: Qt.quaternion(0.985635, 0.00736097, 0.0138877, 0.168157)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.015, 0.03, 0)
                        shape: CapsuleShape {
                            diameter: 0.04
                            height: 0.05
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.165897, 0, 0)
                        position2: Qt.vector3d(0.165897, 0, 0)
                        twistAxis1: Qt.vector3d(0.943061, 0.331687, -0.0249008)
                        twistAxis2: Qt.vector3d(0.943061, 0.331687, -0.0249008)
                        planeAxis1: Qt.vector3d(0.029852, -0.00983983, 0.999506)
                        planeAxis2: Qt.vector3d(0.029852, -0.00983983, 0.999506)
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
            jointName: "Bip02 R Leg"
            mass: 5
            position: Qt.vector3d(0, 0, -0.0331951)
            rotation: Qt.quaternion(-0.0220884, 0.161086, 0.986688, 0.00304953)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.085, 0, 0)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.055
                    height: 0.11
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, -0.0331951)
                position2: Qt.vector3d(0, 0, -0.0331951)
                twistAxis1: Qt.vector3d(-0.947126, 0.317749, 0.0445712)
                twistAxis2: Qt.vector3d(-0.947126, 0.317749, 0.0445712)
                planeAxis1: Qt.vector3d(-0.0426062, 0.0131341, -0.999005)
                planeAxis2: Qt.vector3d(-0.0426062, 0.0131341, -0.999005)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: rightLeg1
                jointName: "Bip02 R Leg1"
                mass: 3.5
                position: Qt.vector3d(0.168971, 0, 0)
                rotation: Qt.quaternion(1, 0, 0, -0.000928224)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.083, 0, 0)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.045
                        height: 0.12
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.168971, 0, 0)
                    position2: Qt.vector3d(0.168971, 0, 0)
                    twistAxis1: Qt.vector3d(0.999999, -0.00185645, 0)
                    twistAxis2: Qt.vector3d(0.999999, -0.00185645, 0)
                    planeAxis1: Qt.vector3d(0, 0, 1)
                    planeAxis2: Qt.vector3d(0, 0, 1)
                    twistMinAngle: -2
                    twistMaxAngle: 2
                    normalHalfConeAngle: 70
                    planeHalfConeAngle: 5
                }
                RagdollPart {
                    id: rightFoot
                    jointName: "Bip02 R Foot"
                    mass: 1
                    position: Qt.vector3d(0.165897, 0, 0)
                    rotation: Qt.quaternion(0.98683, 0.00307956, -0.0221035, -0.160215)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.015, 0.03, 0)
                        shape: CapsuleShape {
                            diameter: 0.04
                            height: 0.05
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.165897, 0, 0)
                        position2: Qt.vector3d(0.165897, 0, 0)
                        twistAxis1: Qt.vector3d(0.947686, -0.316346, 0.042638)
                        twistAxis2: Qt.vector3d(0.947686, -0.316346, 0.042638)
                        planeAxis1: Qt.vector3d(-0.0446116, 0.00100462, 0.999004)
                        planeAxis2: Qt.vector3d(-0.0446116, 0.00100462, 0.999004)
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
