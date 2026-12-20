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
        position: Qt.vector3d(-0.00070467, 0.382669, 0.0144668)
        rotation: Qt.quaternion(0.482272, -0.517122, -0.482286, 0.517108)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(0.0064, -0.003, 0.0075)
            shape: BoxShape {
                extents: Qt.vector3d(0.0609, 0.085, 0.0893)
            }
        }
        RagdollPart {
            id: leftLeg
            jointName: "Bip01 L Leg"
            mass: 5
            position: Qt.vector3d(0, 0, 0.0337642)
            rotation: Qt.quaternion(0.0491641, -0.269998, -0.961604, 0.00117452)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0863, 0.0004, 0.0014)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0595
                    height: 0.1344
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, 0.0337642)
                position2: Qt.vector3d(0, 0, 0.0337642)
                twistAxis1: Qt.vector3d(-0.849368, 0.519378, 0.0939186)
                twistAxis2: Qt.vector3d(-0.849368, 0.519378, 0.0939186)
                planeAxis1: Qt.vector3d(-0.095187, 0.0242896, -0.995163)
                planeAxis2: Qt.vector3d(-0.095187, 0.0242896, -0.995163)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: leftLeg1
                jointName: "Bip01 L Leg1"
                mass: 3.5
                position: Qt.vector3d(0.180237, 0, 0)
                rotation: Qt.quaternion(0.961611, 0, 0, -0.274417)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0972, -0.0031, 0.003)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0496
                        height: 0.1517
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.180237, 0, 0)
                    position2: Qt.vector3d(0.180237, 0, 0)
                    twistAxis1: Qt.vector3d(0.849391, -0.527765, 0)
                    twistAxis2: Qt.vector3d(0.849391, -0.527765, 0)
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
                    position: Qt.vector3d(0.207693, 0, 0)
                    rotation: Qt.quaternion(0.998026, 0.0106576, -0.0480147, 0.0390578)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0147, 0.0054, 0.0043)
                        shape: CapsuleShape {
                            diameter: 0.0294
                            height: 0.0165
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.207693, 0, 0)
                        position2: Qt.vector3d(0.207693, 0, 0)
                        twistAxis1: Qt.vector3d(0.992339, 0.076938, 0.0966724)
                        twistAxis2: Qt.vector3d(0.992339, 0.076938, 0.0966724)
                        planeAxis1: Qt.vector3d(-0.0950073, -0.0250238, 0.995162)
                        planeAxis2: Qt.vector3d(-0.0950073, -0.0250238, 0.995162)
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
            position: Qt.vector3d(0, 0, -0.0337642)
            rotation: Qt.quaternion(0.0808529, 0.0788189, 0.993483, 0.0155348)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0864, 0.0005, 0.002)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0607
                    height: 0.1328
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, -0.0337642)
                position2: Qt.vector3d(0, 0, -0.0337642)
                twistAxis1: Qt.vector3d(-0.9745, 0.159123, -0.158203)
                twistAxis2: Qt.vector3d(-0.9745, 0.159123, -0.158203)
                planeAxis1: Qt.vector3d(0.163101, 0.0181216, -0.986442)
                planeAxis2: Qt.vector3d(0.163101, 0.0181216, -0.986442)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: rightLeg1
                jointName: "Bip01 R Leg1"
                mass: 3.5
                position: Qt.vector3d(0.180237, 0, 0)
                rotation: Qt.quaternion(0.968671, 0, 0, -0.248348)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0971, -0.0032, 0.0001)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0511
                        height: 0.1504
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.180237, 0, 0)
                    position2: Qt.vector3d(0.180237, 0, 0)
                    twistAxis1: Qt.vector3d(0.876647, -0.481135, 0)
                    twistAxis2: Qt.vector3d(0.876647, -0.481135, 0)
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
                    position: Qt.vector3d(0.207693, 0, 0)
                    rotation: Qt.quaternion(0.975383, -0.00215419, 0.0823235, 0.204562)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0137, 0.0054, -0.001)
                        shape: CapsuleShape {
                            diameter: 0.0314
                            height: 0.0146
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.207693, 0, 0)
                        position2: Qt.vector3d(0.207693, 0, 0)
                        twistAxis1: Qt.vector3d(0.902754, 0.398698, -0.161475)
                        twistAxis2: Qt.vector3d(0.902754, 0.398698, -0.161475)
                        planeAxis1: Qt.vector3d(0.159713, 0.0378828, 0.986436)
                        planeAxis2: Qt.vector3d(0.159713, 0.0378828, 0.986436)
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
            position: Qt.vector3d(0.0124842, -6.35423e-05, 0)
            rotation: Qt.quaternion(0.996166, -1.94859e-06, -6.73053e-07, 0.0874849)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.043, -0.0047, 0.0011)
                shape: BoxShape {
                    extents: Qt.vector3d(0.0861, 0.1049, 0.1112)
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.0124842, -6.35423e-05, 0)
                position2: Qt.vector3d(0.0124842, -6.35423e-05, 0)
                twistAxis1: Qt.vector3d(0.984693, 0.174299, 1e-06)
                twistAxis2: Qt.vector3d(0.984693, 0.174299, 1e-06)
                planeAxis1: Qt.vector3d(-1.68189e-06, 3.76447e-06, 1)
                planeAxis2: Qt.vector3d(-1.68189e-06, 3.76447e-06, 1)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
            RagdollPart {
                id: spine1
                jointName: "Bip01 Spine1"
                mass: 5
                position: Qt.vector3d(0.0808192, -2.44901e-05, 0)
                rotation: Qt.quaternion(0.999848, 0, 0, 0.0174384)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0113, -0.002, -0.0009)
                    shape: BoxShape {
                        extents: Qt.vector3d(0.0391, 0.0651, 0.076)
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.0808192, -2.44901e-05, 0)
                    position2: Qt.vector3d(0.0808192, -2.44901e-05, 0)
                    twistAxis1: Qt.vector3d(0.999392, 0.0348715, 0)
                    twistAxis2: Qt.vector3d(0.999392, 0.0348715, 0)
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
                    position: Qt.vector3d(0.0308357, -7.49379e-05, 0)
                    rotation: Qt.quaternion(0.988376, 0, 0, -0.15203)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0492, -0.0052, -0.0024)
                        shape: BoxShape {
                            extents: Qt.vector3d(0.0984, 0.0757, 0.1105)
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.0308357, -7.49379e-05, 0)
                        position2: Qt.vector3d(0.0308357, -7.49379e-05, 0)
                        twistAxis1: Qt.vector3d(0.953774, -0.300526, -1e-06)
                        twistAxis2: Qt.vector3d(0.953774, -0.300526, -1e-06)
                        planeAxis1: Qt.vector3d(9.53774e-07, 0, 1)
                        planeAxis2: Qt.vector3d(9.53774e-07, 0, 1)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 20
                        planeHalfConeAngle: 20
                    }
                    RagdollPart {
                        id: head
                        jointName: "Bip01 Head"
                        mass: 4
                        position: Qt.vector3d(0.12852, 0.00946311, 0)
                        rotation: Qt.quaternion(0.989717, 0, 0, 0.143041)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0417, 0.0065, -0.0051)
                            shape: BoxShape {
                                extents: Qt.vector3d(0.0834, 0.0896, 0.0634)
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.12852, 0.00946311, 0)
                            position2: Qt.vector3d(0.12852, 0.00946311, 0)
                            twistAxis1: Qt.vector3d(0.959079, 0.283141, 9.99835e-07)
                            twistAxis2: Qt.vector3d(0.959079, 0.283141, 9.99835e-07)
                            planeAxis1: Qt.vector3d(-9.53759e-07, 0, 1)
                            planeAxis2: Qt.vector3d(-9.53759e-07, 0, 1)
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
                        position: Qt.vector3d(0.0984096, 0, 0.0186851)
                        rotation: Qt.quaternion(0.000334693, 0.63298, -0.000274827, 0.774168)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0242, 0.0107, -0.0064)
                            shape: CapsuleShape {
                                diameter: 0.0384
                                height: 0.0222
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0984096, 0, 0.0186851)
                            position2: Qt.vector3d(0.0984096, 0, 0.0186851)
                            twistAxis1: Qt.vector3d(-0.198673, 0.000170297, 0.980066)
                            twistAxis2: Qt.vector3d(-0.198673, 0.000170297, 0.980066)
                            planeAxis1: Qt.vector3d(0.980065, -0.000849233, 0.198673)
                            planeAxis2: Qt.vector3d(0.980065, -0.000849233, 0.198673)
                            twistMinAngle: -5
                            twistMaxAngle: 5
                            normalHalfConeAngle: 10
                            planeHalfConeAngle: 10
                        }
                        RagdollPart {
                            id: leftArm1
                            jointName: "Bip01 L Arm1"
                            mass: 2
                            position: Qt.vector3d(0.0365245, 0, 0)
                            rotation: Qt.quaternion(0.890747, 0.0376438, 0.451957, 0.0297786)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0546, 0.0003, -0.0088)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.0368
                                    height: 0.0724
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0365245, 0, 0)
                                position2: Qt.vector3d(0.0365245, 0, 0)
                                twistAxis1: Qt.vector3d(0.589695, 0.0870772, -0.802917)
                                twistAxis2: Qt.vector3d(0.589695, 0.0870772, -0.802917)
                                planeAxis1: Qt.vector3d(0.807401, -0.0401449, 0.588635)
                                planeAxis2: Qt.vector3d(0.807401, -0.0401449, 0.588635)
                                twistMinAngle: -30
                                twistMaxAngle: 30
                                normalHalfConeAngle: 70
                                planeHalfConeAngle: 70
                            }
                            RagdollPart {
                                id: leftArm2
                                jointName: "Bip01 L Arm2"
                                mass: 1.5
                                position: Qt.vector3d(0.104976, 0, 0)
                                rotation: Qt.quaternion(0.769275, 0, 0, -0.638917)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0525, 0.0039, -0.0059)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.028
                                        height: 0.077
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.104976, 0, 0)
                                    position2: Qt.vector3d(0.104976, 0, 0)
                                    twistAxis1: Qt.vector3d(0.183569, -0.983006, 0)
                                    twistAxis2: Qt.vector3d(0.183569, -0.983006, 0)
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
                        id: rightArm
                        jointName: "Bip01 R Arm"
                        mass: 1
                        position: Qt.vector3d(0.0984097, 0, -0.0186851)
                        rotation: Qt.quaternion(0.000338001, -0.632981, 0.000274739, 0.774167)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0244, 0.0111, 0.0072)
                            shape: CapsuleShape {
                                diameter: 0.0359
                                height: 0.0241
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0984097, 0, -0.0186851)
                            position2: Qt.vector3d(0.0984097, 0, -0.0186851)
                            twistAxis1: Qt.vector3d(-0.198669, 0.000175529, -0.980067)
                            twistAxis2: Qt.vector3d(-0.198669, 0.000175529, -0.980067)
                            planeAxis1: Qt.vector3d(-0.980067, 0.000853284, 0.198669)
                            planeAxis2: Qt.vector3d(-0.980067, 0.000853284, 0.198669)
                            twistMinAngle: -5
                            twistMaxAngle: 5
                            normalHalfConeAngle: 10
                            planeHalfConeAngle: 10
                        }
                        RagdollPart {
                            id: rightArm1
                            jointName: "Bip01 R Arm1"
                            mass: 2
                            position: Qt.vector3d(0.0365245, 0, 0)
                            rotation: Qt.quaternion(0.837669, -0.0436194, -0.54134, 0.0579605)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0539, 0.0002, 0.0039)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.0372
                                    height: 0.0706
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0365245, 0, 0)
                                position2: Qt.vector3d(0.0365245, 0, 0)
                                twistAxis1: Qt.vector3d(0.407184, 0.144329, 0.901871)
                                twistAxis2: Qt.vector3d(0.407184, 0.144329, 0.901871)
                                planeAxis1: Qt.vector3d(-0.911984, 0.0103246, 0.410097)
                                planeAxis2: Qt.vector3d(-0.911984, 0.0103246, 0.410097)
                                twistMinAngle: -30
                                twistMaxAngle: 30
                                normalHalfConeAngle: 70
                                planeHalfConeAngle: 70
                            }
                            RagdollPart {
                                id: rightArm2
                                jointName: "Bip01 R Arm2"
                                mass: 1.5
                                position: Qt.vector3d(0.104976, 0, 0)
                                rotation: Qt.quaternion(0.987055, 0, 0, -0.160379)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0554, -0.0017, 0.0025)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.0308
                                        height: 0.08
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.104976, 0, 0)
                                    position2: Qt.vector3d(0.104976, 0, 0)
                                    twistAxis1: Qt.vector3d(0.948556, -0.316606, 0)
                                    twistAxis2: Qt.vector3d(0.948556, -0.316606, 0)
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
