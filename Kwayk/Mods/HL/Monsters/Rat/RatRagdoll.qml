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
        spine3,
        neck,
        head,
        leftArm,
        rightArm,
        leftLeg,
        leftFoot,
        rightLeg,
        rightFoot,
        tail,
        tail1
    ]

    RagdollPart {
        id: pelvis
        jointName: "Bip01 Pelvis"
        mass: 0.15
        position: Qt.vector3d(-0.001409, 0.048735, -0.000587)
        rotation: Qt.quaternion(0.499989, -0.500011, -0.500011, 0.499989)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(-0.0016, -0.0076, -0.0001)
            eulerRotation: Qt.vector3d(0, 0, -90)
            shape: CapsuleShape {
                diameter: 0.036
                height: 0.0249
            }
        }
        RagdollPart {
            id: spine
            jointName: "Bip01 Spine"
            mass: 0.1
            position: Qt.vector3d(-0.003391, 0.005512, 0)
            rotation: Qt.quaternion(0.691416, -0.012594, 0.01207, 0.722246)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0106, 0.001, -0.0001)
                eulerRotation: Qt.vector3d(90, 0, 0)
                shape: CapsuleShape {
                    diameter: 0.0212
                    height: 0.023
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(-0.003391, 0.005512, 0)
                position2: Qt.vector3d(-0.003391, 0.005512, 0)
                twistAxis1: Qt.vector3d(0.001502, -0.03485, -0.999391)
                twistAxis2: Qt.vector3d(0.001502, -0.03485, -0.999391)
                planeAxis1: Qt.vector3d(-0.04357, 0.998441, -0.034882)
                planeAxis2: Qt.vector3d(-0.04357, 0.998441, -0.034882)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
            RagdollPart {
                id: spine3
                jointName: "Bip01 Spine3"
                mass: 0.08
                position: Qt.vector3d(0.063454, 0.001797, 0)
                rotation: Qt.quaternion(0.999229, 0, 0, 0.039243)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.01, 0.0031, 0)
                    shape: CapsuleShape {
                        diameter: 0.0201
                        height: 0.0174
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.063454, 0.001797, 0)
                    position2: Qt.vector3d(0.063454, 0.001797, 0)
                    twistAxis1: Qt.vector3d(-0.078426, 0.996919, 0)
                    twistAxis2: Qt.vector3d(-0.078426, 0.996919, 0)
                    planeAxis1: Qt.vector3d(0, 0, 0.999999)
                    planeAxis2: Qt.vector3d(0, 0, 0.999999)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 20
                    planeHalfConeAngle: 20
                }
                RagdollPart {
                    id: neck
                    jointName: "Bip01 Neck"
                    mass: 0.04
                    position: Qt.vector3d(0.018403, -0.000009, 0)
                    rotation: Qt.quaternion(1, 0, 0, 0)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0079, -0.0001, -0.0001)
                        shape: CapsuleShape {
                            diameter: 0.0184
                            height: 0.0188
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.018403, -0.000009, 0)
                        position2: Qt.vector3d(0.018403, -0.000009, 0)
                        twistAxis1: Qt.vector3d(0, -0.999999, 0)
                        twistAxis2: Qt.vector3d(0, -0.999999, 0)
                        planeAxis1: Qt.vector3d(0, 0, 0.999999)
                        planeAxis2: Qt.vector3d(0, 0, 0.999999)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 20
                        planeHalfConeAngle: 20
                    }
                    RagdollPart {
                        id: head
                        jointName: "Bip01 Head"
                        mass: 0.04
                        position: Qt.vector3d(0.01136, 0, 0)
                        rotation: Qt.quaternion(0.999703, -0.001675, -0.017354, 0.017038)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0168, -0.0015, -0.0001)
                            shape: CapsuleShape {
                                diameter: 0.0287
                                height: 0.0067
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.01136, 0, 0)
                            position2: Qt.vector3d(0.01136, 0, 0)
                            twistAxis1: Qt.vector3d(0.034007, -0.999413, 0.003941)
                            twistAxis2: Qt.vector3d(0.034007, -0.999413, 0.003941)
                            planeAxis1: Qt.vector3d(-0.034754, 0.002758, 0.999391)
                            planeAxis2: Qt.vector3d(-0.034754, 0.002758, 0.999391)
                            twistMinAngle: -10
                            twistMaxAngle: 10
                            normalHalfConeAngle: 30
                            planeHalfConeAngle: 30
                        }
                    }
                    RagdollPart {
                        id: leftArm
                        jointName: "Bip01 L Arm1"
                        mass: 0.01
                        position: Qt.vector3d(0.004743, 0.012928, 0.010527)
                        rotation: Qt.quaternion(0.684687, 0.003044, -0.01098, 0.728747)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0076, -0.0017, 0)
                            shape: CapsuleShape {
                                diameter: 0.0152
                                height: 0.0015
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.004743, 0.012928, 0.010527)
                            position2: Qt.vector3d(0.004743, 0.012928, 0.010527)
                            twistAxis1: Qt.vector3d(0.997994, 0.062164, 0.011835)
                            twistAxis2: Qt.vector3d(0.997994, 0.062164, 0.011835)
                            planeAxis1: Qt.vector3d(-0.010599, -0.020172, 0.999739)
                            planeAxis2: Qt.vector3d(-0.010599, -0.020172, 0.999739)
                            twistMinAngle: -10
                            twistMaxAngle: 10
                            normalHalfConeAngle: 45
                            planeHalfConeAngle: 45
                        }
                    }
                    RagdollPart {
                        id: rightArm
                        jointName: "Bip01 R Arm1"
                        mass: 0.01
                        position: Qt.vector3d(-0.004868, 0.012936, -0.011893)
                        rotation: Qt.quaternion(0.095537, -0.027125, 0.057456, 0.993396)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0077, -0.0019, -0.0003)
                            shape: CapsuleShape {
                                diameter: 0.0152
                                height: 0.0013
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(-0.004868, 0.012936, -0.011893)
                            position2: Qt.vector3d(-0.004868, 0.012936, -0.011893)
                            twistAxis1: Qt.vector3d(0.19293, 0.975143, -0.108969)
                            twistAxis2: Qt.vector3d(0.19293, 0.975143, -0.108969)
                            planeAxis1: Qt.vector3d(-0.042913, 0.119335, 0.991926)
                            planeAxis2: Qt.vector3d(-0.042913, 0.119335, 0.991926)
                            twistMinAngle: -10
                            twistMaxAngle: 10
                            normalHalfConeAngle: 45
                            planeHalfConeAngle: 45
                        }
                    }
                }
            }
        }
        RagdollPart {
            id: leftLeg
            jointName: "Bip01 L Leg1"
            mass: 0.02
            position: Qt.vector3d(-0.021501, -0.010327, 0.019684)
            rotation: Qt.quaternion(-0.001689, -0.611232, 0.791379, 0.010568)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0095, 0, 0)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.008
                    height: 0.011
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(-0.021501, -0.010327, 0.019684)
                position2: Qt.vector3d(-0.021501, -0.010327, 0.019684)
                twistAxis1: Qt.vector3d(-0.252785, -0.967468, -0.010246)
                twistAxis2: Qt.vector3d(-0.252785, -0.967468, -0.010246)
                planeAxis1: Qt.vector3d(-0.967396, 0.252567, 0.01879)
                planeAxis2: Qt.vector3d(-0.967396, 0.252567, 0.01879)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 45
            }
            RagdollPart {
                id: leftFoot
                jointName: "Bip01 L Foot"
                mass: 0.01
                position: Qt.vector3d(0.020758, 0.007526, 0)
                rotation: Qt.quaternion(0.906717, 0.010683, 0.000683, 0.421602)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.004, 0.0055, 0)
                    shape: CapsuleShape {
                        diameter: 0.009
                        height: 0.0108
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.020758, 0.007526, 0)
                    position2: Qt.vector3d(0.020758, 0.007526, 0)
                    twistAxis1: Qt.vector3d(-0.764532, 0.644273, 0.019949)
                    twistAxis2: Qt.vector3d(-0.764532, 0.644273, 0.019949)
                    planeAxis1: Qt.vector3d(0.010246, -0.018798, 0.999768)
                    planeAxis2: Qt.vector3d(0.010246, -0.018798, 0.999768)
                    twistMinAngle: -5
                    twistMaxAngle: 5
                    normalHalfConeAngle: 45
                    planeHalfConeAngle: 45
                }
            }
        }
        RagdollPart {
            id: rightLeg
            jointName: "Bip01 R Leg1"
            mass: 0.02
            position: Qt.vector3d(-0.014208, 0.019135, -0.020476)
            rotation: Qt.quaternion(0.033873, -0.137318, 0.989937, -0.004754)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0095, 0, 0)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.008
                    height: 0.011
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(-0.014208, 0.019135, -0.020476)
                position2: Qt.vector3d(-0.014208, 0.019135, -0.020476)
                twistAxis1: Qt.vector3d(-0.959993, -0.272193, -0.065758)
                twistAxis2: Qt.vector3d(-0.959993, -0.272193, -0.065758)
                planeAxis1: Qt.vector3d(-0.271549, 0.962243, -0.018715)
                planeAxis2: Qt.vector3d(-0.271549, 0.962243, -0.018715)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 45
            }
            RagdollPart {
                id: rightFoot
                jointName: "Bip01 R Foot"
                mass: 0.01
                position: Qt.vector3d(0.026346, 0.002236, 0)
                rotation: Qt.quaternion(0.989934, -0.004746, 0.033871, 0.137336)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.004, 0.0055, 0)
                    shape: CapsuleShape {
                        diameter: 0.009
                        height: 0.0108
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.026346, 0.002236, 0)
                    position2: Qt.vector3d(0.026346, 0.002236, 0)
                    twistAxis1: Qt.vector3d(-0.272229, 0.962233, -0.000092)
                    twistAxis2: Qt.vector3d(-0.272229, 0.962233, -0.000092)
                    planeAxis1: Qt.vector3d(0.065757, 0.018699, 0.997661)
                    planeAxis2: Qt.vector3d(0.065757, 0.018699, 0.997661)
                    twistMinAngle: -5
                    twistMaxAngle: 5
                    normalHalfConeAngle: 45
                    planeHalfConeAngle: 45
                }
            }
        }
        RagdollPart {
            id: tail
            jointName: "Bip01 Tail"
            mass: 0.01
            position: Qt.vector3d(-0.018666, -0.022729, 0)
            rotation: Qt.quaternion(0.650127, 0.062764, 0.05394, -0.755305)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.01, 0, 0)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.01
                    height: 0.01
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(-0.018666, -0.022729, 0)
                position2: Qt.vector3d(-0.018666, -0.022729, 0)
                twistAxis1: Qt.vector3d(-0.146791, -0.975317, -0.164948)
                twistAxis2: Qt.vector3d(-0.146791, -0.975317, -0.164948)
                planeAxis1: Qt.vector3d(0.988859, -0.14885, 0.000127)
                planeAxis2: Qt.vector3d(0.988859, -0.14885, 0.000127)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 30
                planeHalfConeAngle: 30
            }
            RagdollPart {
                id: tail1
                jointName: "Bip01 Tail1"
                mass: 0.01
                position: Qt.vector3d(0.020392, -0.000027, 0)
                rotation: Qt.quaternion(0.990698, -0.008036, 0.117202, 0.068683)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.017, 0, 0)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.01
                        height: 0.024
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.020392, -0.000027, 0)
                    position2: Qt.vector3d(0.020392, -0.000027, 0)
                    twistAxis1: Qt.vector3d(0.963093, 0.134205, -0.233327)
                    twistAxis2: Qt.vector3d(0.963093, 0.134205, -0.233327)
                    planeAxis1: Qt.vector3d(-0.137972, 0.990436, 0.000177)
                    planeAxis2: Qt.vector3d(-0.137972, 0.990436, 0.000177)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 30
                    planeHalfConeAngle: 30
                }
            }
        }
    }
}
