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
        spine1,
        spine2,
        spine3,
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
        position: Qt.vector3d(-0.0021967, 0.0288438, -0.00311975)
        rotation: Qt.quaternion(0.499981, -0.500019, -0.500019, 0.499981)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(-0.0035, 0.0056, 0)
            eulerRotation: Qt.vector3d(90, 0, 0)
            shape: CapsuleShape {
                diameter: 0.0869
                height: 0.0481
            }
        }
        RagdollPart {
            id: leftLeg
            jointName: "Bip01 L Leg"
            mass: 5
            position: Qt.vector3d(0, 0, 0.0371326)
            rotation: Qt.quaternion(0.014459, -0.105257, -0.993908, -0.0293014)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.1041, 0.006, 0.0011)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.064
                    height: 0.091
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, 0.0371326)
                position2: Qt.vector3d(0, 0, 0.0371326)
                twistAxis1: Qt.vector3d(-0.977424, 0.208384, 0.0349102)
                twistAxis2: Qt.vector3d(-0.977424, 0.208384, 0.0349102)
                planeAxis1: Qt.vector3d(-0.0225735, 0.0612896, -0.997865)
                planeAxis2: Qt.vector3d(-0.0225735, 0.0612896, -0.997865)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: leftLeg1
                jointName: "Bip01 L Leg1"
                mass: 3.5
                position: Qt.vector3d(0.180457, 0, 0)
                rotation: Qt.quaternion(0.993115, 0, 0, -0.117141)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0899, 0.0001, 0.0005)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0578
                        height: 0.1144
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.180457, 0, 0)
                    position2: Qt.vector3d(0.180457, 0, 0)
                    twistAxis1: Qt.vector3d(0.972555, -0.232669, 0)
                    twistAxis2: Qt.vector3d(0.972555, -0.232669, 0)
                    planeAxis1: Qt.vector3d(0, 0, 0.999999)
                    planeAxis2: Qt.vector3d(0, 0, 0.999999)
                    twistMinAngle: -2
                    twistMaxAngle: 2
                    normalHalfConeAngle: 70
                    planeHalfConeAngle: 5
                }
                RagdollPart {
                    id: leftFoot
                    jointName: "Bip01 L Foot"
                    mass: 1
                    position: Qt.vector3d(0.175976, 0, 0)
                    rotation: Qt.quaternion(0.998733, -0.0476428, -0.0118405, 0.0110428)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.016, 0.0283, -0.0022)
                        shape: CapsuleShape {
                            diameter: 0.0438
                            height: 0.0596
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.175976, 0, 0)
                        position2: Qt.vector3d(0.175976, 0, 0)
                        twistAxis1: Qt.vector3d(0.999475, 0.0231858, 0.0225988)
                        twistAxis2: Qt.vector3d(0.999475, 0.0231858, 0.0225988)
                        planeAxis1: Qt.vector3d(-0.0247032, 0.0949034, 0.99518)
                        planeAxis2: Qt.vector3d(-0.0247032, 0.0949034, 0.99518)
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
            position: Qt.vector3d(0, 0, -0.0371325)
            rotation: Qt.quaternion(0.0301066, -0.0366932, 0.990711, -0.127431)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.103, 0.006, 0.0011)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0654
                    height: 0.0912
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, -0.0371325)
                position2: Qt.vector3d(0, 0, -0.0371325)
                twistAxis1: Qt.vector3d(-0.995494, -0.0803777, -0.0503022)
                twistAxis2: Qt.vector3d(-0.995494, -0.0803777, -0.0503022)
                planeAxis1: Qt.vector3d(0.0690056, -0.250285, -0.96571)
                planeAxis2: Qt.vector3d(0.0690056, -0.250285, -0.96571)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: rightLeg1
                jointName: "Bip01 R Leg1"
                mass: 3.5
                position: Qt.vector3d(0.180457, 0, 0)
                rotation: Qt.quaternion(0.997967, 0, 0, -0.0637323)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0896, -0.0001, 0.0007)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0581
                        height: 0.1148
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.180457, 0, 0)
                    position2: Qt.vector3d(0.180457, 0, 0)
                    twistAxis1: Qt.vector3d(0.991876, -0.127205, 0)
                    twistAxis2: Qt.vector3d(0.991876, -0.127205, 0)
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
                    position: Qt.vector3d(0.175976, 0, 0)
                    rotation: Qt.quaternion(0.994694, -0.0123485, 0.0335301, 0.096477)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0162, 0.0283, 0.0024)
                        shape: CapsuleShape {
                            diameter: 0.0437
                            height: 0.0597
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.175976, 0, 0)
                        position2: Qt.vector3d(0.175976, 0, 0)
                        twistAxis1: Qt.vector3d(0.979137, 0.191102, -0.0690871)
                        twistAxis2: Qt.vector3d(0.979137, 0.191102, -0.0690871)
                        planeAxis1: Qt.vector3d(0.0643217, 0.0310357, 0.997447)
                        planeAxis2: Qt.vector3d(0.0643217, 0.0310357, 0.997447)
                        twistMinAngle: -2
                        twistMaxAngle: 2
                        normalHalfConeAngle: 15
                        planeHalfConeAngle: 10
                    }
                }
            }
        }
        RagdollPart {
            id: spine1
            jointName: "Bip01 Spine1"
            mass: 5
            position: Qt.vector3d(0.0660314, 0.00731113, -3.22825e-05)
            rotation: Qt.quaternion(0.998937, -0.034866, -0.0010537, -0.0301028)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0079, 0, 0)
                shape: CapsuleShape {
                    diameter: 0.0808
                    height: 0.0292
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.0660314, 0.00731113, -3.22825e-05)
                position2: Qt.vector3d(0.0660314, 0.00731113, -3.22825e-05)
                twistAxis1: Qt.vector3d(0.998184, -0.0600682, 0.00420429)
                twistAxis2: Qt.vector3d(0.998184, -0.0600682, 0.00420429)
                planeAxis1: Qt.vector3d(-6.03792e-06, 0.0697212, 0.997565)
                planeAxis2: Qt.vector3d(-6.03792e-06, 0.0697212, 0.997565)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
            RagdollPart {
                id: spine2
                jointName: "Bip01 Spine2"
                mass: 5
                position: Qt.vector3d(0.0482679, -4.59086e-05, 0)
                rotation: Qt.quaternion(0.99923, -0.0392338, 3.01152e-05, -3.32925e-06)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0397, 0.0073, 0)
                    eulerRotation: Qt.vector3d(90, 0, 0)
                    shape: CapsuleShape {
                        diameter: 0.0806
                        height: 0.0712
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.0482679, -4.59086e-05, 0)
                    position2: Qt.vector3d(0.0482679, -4.59086e-05, 0)
                    twistAxis1: Qt.vector3d(1, -9.01644e-06, -5.99228e-05)
                    twistAxis2: Qt.vector3d(1, -9.01644e-06, -5.99228e-05)
                    planeAxis1: Qt.vector3d(6.04453e-05, 0.0784072, 0.996921)
                    planeAxis2: Qt.vector3d(6.04453e-05, 0.0784072, 0.996921)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 20
                    planeHalfConeAngle: 20
                }
                RagdollPart {
                    id: spine3
                    jointName: "Bip01 Spine3"
                    mass: 6
                    position: Qt.vector3d(0.0579277, -5.30407e-05, 0)
                    rotation: Qt.quaternion(0.999962, 0, 0, 0.00872189)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0213, -0.0086, 0)
                        eulerRotation: Qt.vector3d(90, 0, 0)
                        shape: CapsuleShape {
                            diameter: 0.0875
                            height: 0.0387
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.0579277, -5.30407e-05, 0)
                        position2: Qt.vector3d(0.0579277, -5.30407e-05, 0)
                        twistAxis1: Qt.vector3d(0.999848, 0.0174431, 0)
                        twistAxis2: Qt.vector3d(0.999848, 0.0174431, 0)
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
                        position: Qt.vector3d(0.0320065, -0.000615742, 0.0434191)
                        rotation: Qt.quaternion(0.000307882, 0.632981, -0.000253199, 0.774167)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0319, 0.007, -0.0032)
                            eulerRotation: Qt.vector3d(90, 0, 0)
                            shape: CapsuleShape {
                                diameter: 0.045
                                height: 0.0313
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0320065, -0.000615742, 0.0434191)
                            position2: Qt.vector3d(0.0320065, -0.000615742, 0.0434191)
                            twistAxis1: Qt.vector3d(-0.198669, 0.000156163, 0.980067)
                            twistAxis2: Qt.vector3d(-0.198669, 0.000156163, 0.980067)
                            planeAxis1: Qt.vector3d(0.980066, -0.000781804, 0.198669)
                            planeAxis2: Qt.vector3d(0.980066, -0.000781804, 0.198669)
                            twistMinAngle: -5
                            twistMaxAngle: 5
                            normalHalfConeAngle: 10
                            planeHalfConeAngle: 10
                        }
                        RagdollPart {
                            id: leftArm1
                            jointName: "Bip01 L Arm1"
                            mass: 2
                            position: Qt.vector3d(0.0482723, 0, 0)
                            rotation: Qt.quaternion(0.802904, -0.0108739, 0.568607, 0.178641)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.047, 0.0054, -0.0009)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.0494
                                    height: 0.0878
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0482723, 0, 0)
                                position2: Qt.vector3d(0.0482723, 0, 0)
                                twistAxis1: Qt.vector3d(0.289547, 0.274497, -0.916959)
                                twistAxis2: Qt.vector3d(0.289547, 0.274497, -0.916959)
                                planeAxis1: Qt.vector3d(0.909189, 0.220614, 0.353135)
                                planeAxis2: Qt.vector3d(0.909189, 0.220614, 0.353135)
                                twistMinAngle: -30
                                twistMaxAngle: 30
                                normalHalfConeAngle: 70
                                planeHalfConeAngle: 70
                            }
                            RagdollPart {
                                id: leftArm2
                                jointName: "Bip01 L Arm2"
                                mass: 1.5
                                position: Qt.vector3d(0.111398, 0, 0)
                                rotation: Qt.quaternion(0.989709, 0, 0, -0.143097)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0567, 0.0051, 0.0011)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.046
                                        height: 0.0556
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.111398, 0, 0)
                                    position2: Qt.vector3d(0.111398, 0, 0)
                                    twistAxis1: Qt.vector3d(0.959047, -0.283249, 0)
                                    twistAxis2: Qt.vector3d(0.959047, -0.283249, 0)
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
                        position: Qt.vector3d(0.0346978, -0.00056488, -0.041404)
                        rotation: Qt.quaternion(0.000309884, -0.632982, 0.000250899, 0.774168)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0354, 0.0074, 0.0037)
                            eulerRotation: Qt.vector3d(90, 0, 0)
                            shape: CapsuleShape {
                                diameter: 0.0431
                                height: 0.0356
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0346978, -0.00056488, -0.041404)
                            position2: Qt.vector3d(0.0346978, -0.00056488, -0.041404)
                            twistAxis1: Qt.vector3d(-0.19867, 0.000162176, -0.980068)
                            twistAxis2: Qt.vector3d(-0.19867, 0.000162176, -0.980068)
                            planeAxis1: Qt.vector3d(-0.980068, 0.000780777, 0.19867)
                            planeAxis2: Qt.vector3d(-0.980068, 0.000780777, 0.19867)
                            twistMinAngle: -5
                            twistMaxAngle: 5
                            normalHalfConeAngle: 10
                            planeHalfConeAngle: 10
                        }
                        RagdollPart {
                            id: rightArm1
                            jointName: "Bip01 R Arm1"
                            mass: 2
                            position: Qt.vector3d(0.0497205, 0, 0)
                            rotation: Qt.quaternion(0.810076, -0.0266782, -0.584786, -0.0330194)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0497, 0.004, 0.0032)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.0497
                                    height: 0.0872
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0497205, 0, 0)
                                position2: Qt.vector3d(0.0497205, 0, 0)
                                twistAxis1: Qt.vector3d(0.31387, -0.0222944, 0.949204)
                                twistAxis2: Qt.vector3d(0.31387, -0.0222944, 0.949204)
                                planeAxis1: Qt.vector3d(-0.94568, 0.0818413, 0.314627)
                                planeAxis2: Qt.vector3d(-0.94568, 0.0818413, 0.314627)
                                twistMinAngle: -30
                                twistMaxAngle: 30
                                normalHalfConeAngle: 70
                                planeHalfConeAngle: 70
                            }
                            RagdollPart {
                                id: rightArm2
                                jointName: "Bip01 R Arm2"
                                mass: 1.5
                                position: Qt.vector3d(0.115854, 0, 0)
                                rotation: Qt.quaternion(0.740681, 0, 0, -0.671857)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0552, 0.0038, -0.0006)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.0456
                                        height: 0.0559
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.115854, 0, 0)
                                    position2: Qt.vector3d(0.115854, 0, 0)
                                    twistAxis1: Qt.vector3d(0.0972165, -0.995263, 0)
                                    twistAxis2: Qt.vector3d(0.0972165, -0.995263, 0)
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
                        id: head
                        jointName: "Bip01 Head"
                        mass: 4
                        position: Qt.vector3d(0.0848643, 0.00927423, 0)
                        rotation: Qt.quaternion(0.983679, 0.0817673, -0.00969677, 0.159988)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0425, 0.0072, 0)
                            shape: CapsuleShape {
                                diameter: 0.06
                                height: 0.0275
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0848643, 0.00927423, 0)
                            position2: Qt.vector3d(0.0848643, 0.00927423, 0)
                            twistAxis1: Qt.vector3d(0.94862, 0.313168, 0.0452406)
                            twistAxis2: Qt.vector3d(0.94862, 0.313168, 0.0452406)
                            planeAxis1: Qt.vector3d(0.00708658, -0.163968, 0.98644)
                            planeAxis2: Qt.vector3d(0.00708658, -0.163968, 0.98644)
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
