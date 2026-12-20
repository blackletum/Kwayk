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
        spine2,
        spine3,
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
        jointName: "Bip01 Pelvis"
        mass: 8
        position: Qt.vector3d(-0.0172758, 0.407241, 0.0678399)
        rotation: Qt.quaternion(0.466223, -0.531636, -0.531636, 0.466223)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(-0.0348, 0.0043, -0.0091)
            eulerRotation: Qt.vector3d(90, 0, 0)
            shape: CapsuleShape {
                diameter: 0.1218
                height: 0.0321
            }
        }
        RagdollPart {
            id: spine
            jointName: "Bip01 Spine"
            mass: 5
            position: Qt.vector3d(0.0225521, -2.6852e-05, 0)
            rotation: Qt.quaternion(0.997568, 0.0697064, -2.65208e-05, 0.000400825)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0418, 0.0156, -0.0012)
                eulerRotation: Qt.vector3d(90, 0, 0)
                shape: CapsuleShape {
                    diameter: 0.0837
                    height: 0.0533
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.0225521, -2.6852e-05, 0)
                position2: Qt.vector3d(0.0225521, -2.6852e-05, 0)
                twistAxis1: Qt.vector3d(1, 0.000796003, 0.000108793)
                twistAxis2: Qt.vector3d(1, 0.000796003, 0.000108793)
                planeAxis1: Qt.vector3d(2.96737e-06, -0.139074, 0.990284)
                planeAxis2: Qt.vector3d(2.96737e-06, -0.139074, 0.990284)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
            RagdollPart {
                id: spine2
                jointName: "Bip01 Spine2"
                mass: 5
                position: Qt.vector3d(0.0870848, -6.73924e-05, 0.000930414)
                rotation: Qt.quaternion(0.999879, 9.39158e-05, -0.00872416, -0.0129255)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0306, 0.0227, -0.0039)
                    eulerRotation: Qt.vector3d(90, 0, 0)
                    shape: CapsuleShape {
                        diameter: 0.0611
                        height: 0.0974
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.0870848, -6.73924e-05, 0.000930414)
                    position2: Qt.vector3d(0.0870848, -6.73924e-05, 0.000930414)
                    twistAxis1: Qt.vector3d(0.999516, -0.0258496, 0.0174438)
                    twistAxis2: Qt.vector3d(0.999516, -0.0258496, 0.0174438)
                    planeAxis1: Qt.vector3d(-0.0174486, 3.77201e-05, 0.99985)
                    planeAxis2: Qt.vector3d(-0.0174486, 3.77201e-05, 0.99985)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 20
                    planeHalfConeAngle: 20
                }
                RagdollPart {
                    id: spine3
                    jointName: "Bip01 Spine3"
                    mass: 6
                    position: Qt.vector3d(0.0517259, -4.19655e-05, 0)
                    rotation: Qt.quaternion(0.999877, -0.0130793, -0.000101632, -0.00872397)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0248, 0.0101, 0.0013)
                        eulerRotation: Qt.vector3d(90, 0, 0)
                        shape: CapsuleShape {
                            diameter: 0.0696
                            height: 0.0974
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.0517259, -4.19655e-05, 0)
                        position2: Qt.vector3d(0.0517259, -4.19655e-05, 0)
                        twistAxis1: Qt.vector3d(0.99985, -0.0174431, 0.000431447)
                        twistAxis2: Qt.vector3d(0.99985, -0.0174431, 0.000431447)
                        planeAxis1: Qt.vector3d(2.49679e-05, 0.0261572, 0.99966)
                        planeAxis2: Qt.vector3d(2.49679e-05, 0.0261572, 0.99966)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 20
                        planeHalfConeAngle: 20
                    }
                    RagdollPart {
                        id: head
                        jointName: "Bip01 Head"
                        mass: 4
                        position: Qt.vector3d(0.0758551, 0.00804109, -0.00106884)
                        rotation: Qt.quaternion(0.993009, -0.00381619, 0.0171689, 0.116722)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0526, 0.0186, -0.003)
                            shape: CapsuleShape {
                                diameter: 0.0987
                                height: 0.0235
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0758551, 0.00804109, -0.00106884)
                            position2: Qt.vector3d(0.0758551, 0.00804109, -0.00106884)
                            twistAxis1: Qt.vector3d(0.972162, 0.231682, -0.0349886)
                            twistAxis2: Qt.vector3d(0.972162, 0.231682, -0.0349886)
                            planeAxis1: Qt.vector3d(0.0332068, 0.011587, 0.999381)
                            planeAxis2: Qt.vector3d(0.0332068, 0.011587, 0.999381)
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
                        position: Qt.vector3d(0.0211292, 5.1348e-06, 0.0253359)
                        rotation: Qt.quaternion(-0.0495437, 0.670732, -0.0550592, 0.737993)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.034, 0.0029, 0.021)
                            shape: CapsuleShape {
                                diameter: 0.042
                                height: 0.0473
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0211292, 5.1348e-06, 0.0253359)
                            position2: Qt.vector3d(0.0211292, 5.1348e-06, 0.0253359)
                            twistAxis1: Qt.vector3d(-0.0953282, -0.146986, 0.984535)
                            twistAxis2: Qt.vector3d(-0.0953282, -0.146986, 0.984535)
                            planeAxis1: Qt.vector3d(0.995446, -0.0148054, 0.0941744)
                            planeAxis2: Qt.vector3d(0.995446, -0.0148054, 0.0941744)
                            twistMinAngle: -5
                            twistMaxAngle: 5
                            normalHalfConeAngle: 10
                            planeHalfConeAngle: 10
                        }
                        RagdollPart {
                            id: leftArm1
                            jointName: "Bip01 L Arm1"
                            mass: 2
                            position: Qt.vector3d(0.0606395, 0, 0)
                            rotation: Qt.quaternion(0.821151, 0.184659, 0.539808, -0.0147972)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0493, -0.0115, -0.0025)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.0685
                                    height: 0.0301
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0606395, 0, 0)
                                position2: Qt.vector3d(0.0606395, 0, 0)
                                twistAxis1: Qt.vector3d(0.416776, 0.175059, -0.891993)
                                twistAxis2: Qt.vector3d(0.416776, 0.175059, -0.891993)
                                planeAxis1: Qt.vector3d(0.881063, -0.319241, 0.349016)
                                planeAxis2: Qt.vector3d(0.881063, -0.319241, 0.349016)
                                twistMinAngle: -30
                                twistMaxAngle: 30
                                normalHalfConeAngle: 70
                                planeHalfConeAngle: 70
                            }
                            RagdollPart {
                                id: leftArm2
                                jointName: "Bip01 L Arm2"
                                mass: 1.5
                                position: Qt.vector3d(0.0768523, 0, 0)
                                rotation: Qt.quaternion(0.972465, 0, 0, -0.23305)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0595, 0, 0.0034)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.0483
                                        height: 0.0707
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.0768523, 0, 0)
                                    position2: Qt.vector3d(0.0768523, 0, 0)
                                    twistAxis1: Qt.vector3d(0.891375, -0.453266, 0)
                                    twistAxis2: Qt.vector3d(0.891375, -0.453266, 0)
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
                        position: Qt.vector3d(0.0221828, 1.52479e-05, -0.0242561)
                        rotation: Qt.quaternion(-0.0521995, -0.667293, 0.0585244, 0.740655)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0377, -0.0002, 0.0002)
                            eulerRotation: Qt.vector3d(90, 0, 0)
                            shape: CapsuleShape {
                                diameter: 0.0753
                                height: 0.009
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0221828, 1.52479e-05, -0.0242561)
                            position2: Qt.vector3d(0.0221828, 1.52479e-05, -0.0242561)
                            twistAxis1: Qt.vector3d(-0.10399, -0.15543, -0.982359)
                            twistAxis2: Qt.vector3d(-0.10399, -0.15543, -0.982359)
                            planeAxis1: Qt.vector3d(-0.994578, 0.017028, 0.102589)
                            planeAxis2: Qt.vector3d(-0.994578, 0.017028, 0.102589)
                            twistMinAngle: -5
                            twistMaxAngle: 5
                            normalHalfConeAngle: 10
                            planeHalfConeAngle: 10
                        }
                        RagdollPart {
                            id: rightArm1
                            jointName: "Bip01 R Arm1"
                            mass: 2
                            position: Qt.vector3d(0.0626951, 0, 0)
                            rotation: Qt.quaternion(0.807842, -0.158834, -0.564071, -0.0631424)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0474, -0.0119, 0.0017)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.0693
                                    height: 0.0254
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0626951, 0, 0)
                                position2: Qt.vector3d(0.0626951, 0, 0)
                                twistAxis1: Qt.vector3d(0.355674, 0.0771691, 0.931418)
                                twistAxis2: Qt.vector3d(0.355674, 0.0771691, 0.931418)
                                planeAxis1: Qt.vector3d(-0.891302, 0.327859, 0.313191)
                                planeAxis2: Qt.vector3d(-0.891302, 0.327859, 0.313191)
                                twistMinAngle: -30
                                twistMaxAngle: 30
                                normalHalfConeAngle: 70
                                planeHalfConeAngle: 70
                            }
                            RagdollPart {
                                id: rightArm2
                                jointName: "Bip01 R Arm2"
                                mass: 1.5
                                position: Qt.vector3d(0.085738, 0, 0)
                                rotation: Qt.quaternion(0.993151, 0, 0, -0.116835)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.055, 0.0021, -0.0018)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.0475
                                        height: 0.0625
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.085738, 0, 0)
                                    position2: Qt.vector3d(0.085738, 0, 0)
                                    twistAxis1: Qt.vector3d(0.972698, -0.232069, 0)
                                    twistAxis2: Qt.vector3d(0.972698, -0.232069, 0)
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
        RagdollPart {
            id: leftLeg
            jointName: "Bip01 L Leg"
            mass: 5
            position: Qt.vector3d(0, 0, 0.044274)
            rotation: Qt.quaternion(0.00504448, 0.00630907, 0.996321, 0.0853337)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0969, -0.0107, -0.0013)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0773
                    height: 0.1164
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, 0.044274)
                position2: Qt.vector3d(0, 0, 0.044274)
                twistAxis1: Qt.vector3d(-0.999873, 0.0134326, -0.00897509)
                twistAxis2: Qt.vector3d(-0.999873, 0.0134326, -0.00897509)
                planeAxis1: Qt.vector3d(0.0111286, 0.169976, -0.985389)
                planeAxis2: Qt.vector3d(0.0111286, 0.169976, -0.985389)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: leftLeg1
                jointName: "Bip01 L Leg1"
                mass: 3.5
                position: Qt.vector3d(0.183012, 0, 0)
                rotation: Qt.quaternion(0.978622, 0, 0, -0.205678)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0941, -0.0131, -0.0034)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0656
                        height: 0.1227
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.183012, 0, 0)
                    position2: Qt.vector3d(0.183012, 0, 0)
                    twistAxis1: Qt.vector3d(0.915397, -0.402563, 0)
                    twistAxis2: Qt.vector3d(0.915397, -0.402563, 0)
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
                    position: Qt.vector3d(0.171069, 0, 0)
                    rotation: Qt.quaternion(0.981439, 0.00738078, 0.0103458, 0.191368)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0321, 0.0285, -0.0121)
                        shape: CapsuleShape {
                            diameter: 0.0565
                            height: 0.0602
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.171069, 0, 0)
                        position2: Qt.vector3d(0.171069, 0, 0)
                        twistAxis1: Qt.vector3d(0.926547, 0.375786, -0.0174827)
                        twistAxis2: Qt.vector3d(0.926547, 0.375786, -0.0174827)
                        planeAxis1: Qt.vector3d(0.0231325, -0.0105278, 0.999682)
                        planeAxis2: Qt.vector3d(0.0231325, -0.0105278, 0.999682)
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
            position: Qt.vector3d(0, 0, -0.044274)
            rotation: Qt.quaternion(0.010842, 0.144464, 0.987826, -0.0566933)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0964, -0.0109, -0.0004)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0766
                    height: 0.1161
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, -0.044274)
                position2: Qt.vector3d(0, 0, -0.044274)
                twistAxis1: Qt.vector3d(-0.958028, 0.284182, -0.0378004)
                twistAxis2: Qt.vector3d(-0.958028, 0.284182, -0.0378004)
                planeAxis1: Qt.vector3d(0.00503976, -0.115139, -0.993339)
                planeAxis2: Qt.vector3d(0.00503976, -0.115139, -0.993339)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: rightLeg1
                jointName: "Bip01 R Leg1"
                mass: 3.5
                position: Qt.vector3d(0.181332, 0, 0)
                rotation: Qt.quaternion(0.994303, 0, 0, -0.106596)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0931, -0.0138, 0.0011)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0617
                        height: 0.1311
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.181332, 0, 0)
                    position2: Qt.vector3d(0.181332, 0, 0)
                    twistAxis1: Qt.vector3d(0.977276, -0.211978, 0)
                    twistAxis2: Qt.vector3d(0.977276, -0.211978, 0)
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
                    position: Qt.vector3d(0.17376, 0, 0)
                    rotation: Qt.quaternion(0.999253, -0.00091317, 0.00258631, -0.0385555)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0311, 0.026, 0.0048)
                        shape: CapsuleShape {
                            diameter: 0.056
                            height: 0.0608
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.17376, 0, 0)
                        position2: Qt.vector3d(0.17376, 0, 0)
                        twistAxis1: Qt.vector3d(0.997015, -0.0770582, -0.00509834)
                        twistAxis2: Qt.vector3d(0.997015, -0.0770582, -0.00509834)
                        planeAxis1: Qt.vector3d(0.00523918, 0.00162554, 0.999986)
                        planeAxis2: Qt.vector3d(0.00523918, 0.00162554, 0.999986)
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
