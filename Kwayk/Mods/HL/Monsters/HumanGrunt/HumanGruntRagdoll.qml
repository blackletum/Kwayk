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
        position: Qt.vector3d(0.00991187, 0.394037, 0.0121602)
        rotation: Qt.quaternion(0.485097, -0.489544, -0.514471, 0.510242)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(-0.0113, 0.0002, 0)
            shape: BoxShape {
                extents: Qt.vector3d(0.0502, 0.1118, 0.1124)
            }
        }
        RagdollPart {
            id: spine
            jointName: "Bip01 Spine"
            mass: 4
            position: Qt.vector3d(0.0138416, -4.72814e-05, -0.000664063)
            rotation: Qt.quaternion(0.972384, -0.209327, -0.0806953, 0.064344)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0297, -0.0349, 0.003)
                shape: BoxShape {
                    extents: Qt.vector3d(0.0594, 0.2379, 0.2112)
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.0138416, -4.72814e-05, -0.000664063)
                position2: Qt.vector3d(0.0138416, -4.72814e-05, -0.000664063)
                twistAxis1: Qt.vector3d(0.978696, 0.158918, 0.129996)
                twistAxis2: Qt.vector3d(0.978696, 0.158918, 0.129996)
                planeAxis1: Qt.vector3d(-0.183871, 0.396708, 0.899341)
                planeAxis2: Qt.vector3d(-0.183871, 0.396708, 0.899341)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 20
                planeHalfConeAngle: 20
            }
            RagdollPart {
                id: spine1
                jointName: "Bip01 Spine1"
                mass: 4
                position: Qt.vector3d(0.0593981, -4.72851e-05, 0)
                rotation: Qt.quaternion(0.997138, -0.0465604, -0.0214715, 0.0555556)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0297, -0.0357, 0.003)
                    shape: BoxShape {
                        extents: Qt.vector3d(0.0594, 0.2397, 0.2126)
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.0593981, -4.72851e-05, 0)
                    position2: Qt.vector3d(0.0593981, -4.72851e-05, 0)
                    twistAxis1: Qt.vector3d(0.992905, 0.112793, 0.0376467)
                    twistAxis2: Qt.vector3d(0.992905, 0.112793, 0.0376467)
                    planeAxis1: Qt.vector3d(-0.0479935, 0.0904686, 0.994742)
                    planeAxis2: Qt.vector3d(-0.0479935, 0.0904686, 0.994742)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 20
                    planeHalfConeAngle: 20
                }
                RagdollPart {
                    id: spine2
                    jointName: "Bip01 Spine2"
                    mass: 4
                    position: Qt.vector3d(0.0593981, -3.97563e-05, 0)
                    rotation: Qt.quaternion(0.996167, -0.045301, -0.0371139, 0.0649822)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0249, -0.0284, 0.003)
                        shape: BoxShape {
                            extents: Qt.vector3d(0.0499, 0.2167, 0.1784)
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.0593981, -3.97563e-05, 0)
                        position2: Qt.vector3d(0.0593981, -3.97563e-05, 0)
                        twistAxis1: Qt.vector3d(0.9888, 0.132829, 0.0680557)
                        twistAxis2: Qt.vector3d(0.9888, 0.132829, 0.0680557)
                        planeAxis1: Qt.vector3d(-0.0798307, 0.0854312, 0.993141)
                        planeAxis2: Qt.vector3d(-0.0798307, 0.0854312, 0.993141)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 20
                        planeHalfConeAngle: 20
                    }
                    RagdollPart {
                        id: spine3
                        jointName: "Bip01 Spine3"
                        mass: 5
                        position: Qt.vector3d(0.0499144, -3.97563e-05, 0)
                        rotation: Qt.quaternion(0.998338, -0.0442145, 0.0291797, 0.0227029)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.0478, -0.0339, 0.003)
                            shape: BoxShape {
                                extents: Qt.vector3d(0.0956, 0.2277, 0.1846)
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0499144, -3.97563e-05, 0)
                            position2: Qt.vector3d(0.0499144, -3.97563e-05, 0)
                            twistAxis1: Qt.vector3d(0.997266, 0.04275, -0.06027)
                            twistAxis2: Qt.vector3d(0.997266, 0.04275, -0.06027)
                            planeAxis1: Qt.vector3d(0.0562548, 0.0896069, 0.994387)
                            planeAxis2: Qt.vector3d(0.0562548, 0.0896069, 0.994387)
                            twistMinAngle: -10
                            twistMaxAngle: 10
                            normalHalfConeAngle: 20
                            planeHalfConeAngle: 20
                        }
                        RagdollPart {
                            id: head
                            jointName: "Bip01 Head"
                            mass: 4
                            position: Qt.vector3d(0.0696882, -1.57353e-05, 0)
                            rotation: Qt.quaternion(0.934779, 0.313792, 0.160272, -0.0451213)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0422, 0.0117, 0.0071)
                                eulerRotation: Qt.vector3d(0, 0, -90)
                                shape: CapsuleShape {
                                    diameter: 0.106
                                    height: 0.0325
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0696882, -1.57353e-05, 0)
                                position2: Qt.vector3d(0.0696882, -1.57353e-05, 0)
                                twistAxis1: Qt.vector3d(0.944554, 0.0162273, -0.327955)
                                twistAxis2: Qt.vector3d(0.944554, 0.0162273, -0.327955)
                                planeAxis1: Qt.vector3d(0.27132, -0.601116, 0.751695)
                                planeAxis2: Qt.vector3d(0.27132, -0.601116, 0.751695)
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
                            position: Qt.vector3d(0.0499145, 0, 0.0363837)
                            rotation: Qt.quaternion(0.000318092, 0.59861, -0.000239414, 0.80104)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0442, 0.0076, 0.0154)
                                shape: CapsuleShape {
                                    diameter: 0.0463
                                    height: 0.1162
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0499145, 0, 0.0363837)
                                position2: Qt.vector3d(0.0499145, 0, 0.0363837)
                                twistAxis1: Qt.vector3d(-0.283331, 0.000222978, 0.959022)
                                twistAxis2: Qt.vector3d(-0.283331, 0.000222978, 0.959022)
                                planeAxis1: Qt.vector3d(0.959022, -0.000764386, 0.283331)
                                planeAxis2: Qt.vector3d(0.959022, -0.000764386, 0.283331)
                                twistMinAngle: -5
                                twistMaxAngle: 5
                                normalHalfConeAngle: 10
                                planeHalfConeAngle: 10
                            }
                            RagdollPart {
                                id: leftArm1
                                jointName: "Bip01 L Arm1"
                                mass: 2
                                position: Qt.vector3d(0.0884283, 0, 0)
                                rotation: Qt.quaternion(0.915022, 0.0498348, -0.218344, -0.335524)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0355, 0.014, -0.0018)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.0678
                                        height: 0.0606
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.0884283, 0, 0)
                                    position2: Qt.vector3d(0.0884283, 0, 0)
                                    twistAxis1: Qt.vector3d(0.679499, -0.635786, 0.366138)
                                    twistAxis2: Qt.vector3d(0.679499, -0.635786, 0.366138)
                                    planeAxis1: Qt.vector3d(-0.433021, 0.0553195, 0.899685)
                                    planeAxis2: Qt.vector3d(-0.433021, 0.0553195, 0.899685)
                                    twistMinAngle: -30
                                    twistMaxAngle: 30
                                    normalHalfConeAngle: 70
                                    planeHalfConeAngle: 70
                                }
                                RagdollPart {
                                    id: leftArm2
                                    jointName: "Bip01 L Arm2"
                                    mass: 1.5
                                    position: Qt.vector3d(0.0934194, 0, 0)
                                    rotation: Qt.quaternion(0.781755, 0, 0, -0.623586)
                                    shape: RotatedTranslatedShape {
                                        position: Qt.vector3d(0.056, 0.015, 0.0064)
                                        eulerRotation: Qt.vector3d(0, 0, -90)
                                        shape: CapsuleShape {
                                            diameter: 0.0489
                                            height: 0.0656
                                        }
                                    }
                                    constraintToParent: SwingTwistConstraintSettings {
                                        position1: Qt.vector3d(0.0934194, 0, 0)
                                        position2: Qt.vector3d(0.0934194, 0, 0)
                                        twistAxis1: Qt.vector3d(0.222281, -0.974983, 0)
                                        twistAxis2: Qt.vector3d(0.222281, -0.974983, 0)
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
                            position: Qt.vector3d(0.0499145, 0, -0.0363837)
                            rotation: Qt.quaternion(0.000342635, -0.515389, 0.000203368, 0.856956)
                            shape: RotatedTranslatedShape {
                                position: Qt.vector3d(0.0442, 0.0076, -0.0138)
                                shape: CapsuleShape {
                                    diameter: 0.0463
                                    height: 0.1162
                                }
                            }
                            constraintToParent: SwingTwistConstraintSettings {
                                position1: Qt.vector3d(0.0499145, 0, -0.0363837)
                                position2: Qt.vector3d(0.0499145, 0, -0.0363837)
                                twistAxis1: Qt.vector3d(-0.468748, 0.000377619, -0.883332)
                                twistAxis2: Qt.vector3d(-0.468748, 0.000377619, -0.883332)
                                planeAxis1: Qt.vector3d(-0.883332, 0.000701736, 0.468748)
                                planeAxis2: Qt.vector3d(-0.883332, 0.000701736, 0.468748)
                                twistMinAngle: -5
                                twistMaxAngle: 5
                                normalHalfConeAngle: 10
                                planeHalfConeAngle: 10
                            }
                            RagdollPart {
                                id: rightArm1
                                jointName: "Bip01 R Arm1"
                                mass: 2
                                position: Qt.vector3d(0.0884283, 0, 0)
                                rotation: Qt.quaternion(0.503845, -0.164685, -0.0939612, -0.842728)
                                shape: RotatedTranslatedShape {
                                    position: Qt.vector3d(0.0357, 0.014, 0.0068)
                                    eulerRotation: Qt.vector3d(0, 0, -90)
                                    shape: CapsuleShape {
                                        diameter: 0.0678
                                        height: 0.0604
                                    }
                                }
                                constraintToParent: SwingTwistConstraintSettings {
                                    position1: Qt.vector3d(0.0884283, 0, 0)
                                    position2: Qt.vector3d(0.0884283, 0, 0)
                                    twistAxis1: Qt.vector3d(-0.438038, -0.81826, 0.372253)
                                    twistAxis2: Qt.vector3d(-0.438038, -0.81826, 0.372253)
                                    planeAxis1: Qt.vector3d(0.182886, 0.324319, 0.9281)
                                    planeAxis2: Qt.vector3d(0.182886, 0.324319, 0.9281)
                                    twistMinAngle: -30
                                    twistMaxAngle: 30
                                    normalHalfConeAngle: 70
                                    planeHalfConeAngle: 70
                                }
                                RagdollPart {
                                    id: rightArm2
                                    jointName: "Bip01 R Arm2"
                                    mass: 1.5
                                    position: Qt.vector3d(0.0934194, 0, 0)
                                    rotation: Qt.quaternion(0.924292, 0, 0, -0.381686)
                                    shape: RotatedTranslatedShape {
                                        position: Qt.vector3d(0.0581, 0.015, -0.0036)
                                        eulerRotation: Qt.vector3d(0, 0, -90)
                                        shape: CapsuleShape {
                                            diameter: 0.0488
                                            height: 0.0687
                                        }
                                    }
                                    constraintToParent: SwingTwistConstraintSettings {
                                        position1: Qt.vector3d(0.0934194, 0, 0)
                                        position2: Qt.vector3d(0.0934194, 0, 0)
                                        twistAxis1: Qt.vector3d(0.708632, -0.705579, 0)
                                        twistAxis2: Qt.vector3d(0.708632, -0.705579, 0)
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
        RagdollPart {
            id: leftLeg
            jointName: "Bip01 L Leg"
            mass: 5
            position: Qt.vector3d(0, 0, 0.0561575)
            rotation: Qt.quaternion(0.0524228, -0.25213, -0.966093, 0.0186077)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0784, -0.0012, -0.0205)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0836
                    height: 0.0733
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, 0.0561575)
                position2: Qt.vector3d(0, 0, 0.0561575)
                twistAxis1: Qt.vector3d(-0.867365, 0.489113, 0.0919075)
                twistAxis2: Qt.vector3d(-0.867365, 0.489113, 0.0919075)
                planeAxis1: Qt.vector3d(-0.110674, -0.00951882, -0.993811)
                planeAxis2: Qt.vector3d(-0.110674, -0.00951882, -0.993811)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: leftLeg1
                jointName: "Bip01 L Leg1"
                mass: 3.5
                position: Qt.vector3d(0.156935, 0, 0)
                rotation: Qt.quaternion(0.984724, 0, 0, -0.174122)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.1107, 0.0024, -0.0001)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0922
                        height: 0.1293
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.156935, 0, 0)
                    position2: Qt.vector3d(0.156935, 0, 0)
                    twistAxis1: Qt.vector3d(0.939363, -0.342924, 0)
                    twistAxis2: Qt.vector3d(0.939363, -0.342924, 0)
                    planeAxis1: Qt.vector3d(0, 0, 1)
                    planeAxis2: Qt.vector3d(0, 0, 1)
                    twistMinAngle: -2
                    twistMaxAngle: 2
                    normalHalfConeAngle: 70
                    planeHalfConeAngle: 5
                }
                RagdollPart {
                    id: leftFoot
                    jointName: "Bip01 L Toe0"
                    mass: 1
                    position: Qt.vector3d(0.247402, 0.0609006, -0.00156417)
                    rotation: Qt.quaternion(0.662863, -0.0168559, 0.00682332, 0.74852)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(-0.0382, 0.0219, 0.0002)
                        eulerRotation: Qt.vector3d(0, 0, -90)
                        shape: CapsuleShape {
                            diameter: 0.0438
                            height: 0.0326
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.221466, 0, 0)
                        position2: Qt.vector3d(0.221466, 0, 0)
                        twistAxis1: Qt.vector3d(0.992562, 0.121132, 0.0121315)
                        twistAxis2: Qt.vector3d(0.992562, 0.121132, 0.0121315)
                        planeAxis1: Qt.vector3d(-0.016188, 0.032561, 0.999339)
                        planeAxis2: Qt.vector3d(-0.016188, 0.032561, 0.999339)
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
            position: Qt.vector3d(0, 0, -0.0561575)
            rotation: Qt.quaternion(0.0247804, 0.000758845, -0.999693, -0.000459632)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0784, -0.0012, 0.0146)
                eulerRotation: Qt.vector3d(0, 0, -90)
                shape: CapsuleShape {
                    diameter: 0.0836
                    height: 0.0733
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0, 0, -0.0561575)
                position2: Qt.vector3d(0, 0, -0.0561575)
                twistAxis1: Qt.vector3d(-0.998771, -0.00154, 0.0495448)
                twistAxis2: Qt.vector3d(-0.998771, -0.00154, 0.0495448)
                planeAxis1: Qt.vector3d(-0.0495462, 0.000881372, -0.998771)
                planeAxis2: Qt.vector3d(-0.0495462, 0.000881372, -0.998771)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 45
                planeHalfConeAngle: 25
            }
            RagdollPart {
                id: rightLeg1
                jointName: "Bip01 R Leg1"
                mass: 3.5
                position: Qt.vector3d(0.156935, 0, 0)
                rotation: Qt.quaternion(0.945247, 0, 0, -0.326357)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.1107, 0.0024, -0.0058)
                    eulerRotation: Qt.vector3d(0, 0, -90)
                    shape: CapsuleShape {
                        diameter: 0.0922
                        height: 0.1293
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.156935, 0, 0)
                    position2: Qt.vector3d(0.156935, 0, 0)
                    twistAxis1: Qt.vector3d(0.786982, -0.616975, 0)
                    twistAxis2: Qt.vector3d(0.786982, -0.616975, 0)
                    planeAxis1: Qt.vector3d(0, 0, 1)
                    planeAxis2: Qt.vector3d(0, 0, 1)
                    twistMinAngle: -2
                    twistMaxAngle: 2
                    normalHalfConeAngle: 70
                    planeHalfConeAngle: 5
                }
                RagdollPart {
                    id: rightFoot
                    jointName: "Bip01 R Toe0"
                    mass: 1
                    position: Qt.vector3d(0.242379, 0.0628225, 9.10256e-06)
                    rotation: Qt.quaternion(0.632127, -0.00673189, -0.00263017, 0.774831)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(-0.0382, 0.0219, -0.0021)
                        eulerRotation: Qt.vector3d(0, 0, -90)
                        shape: CapsuleShape {
                            diameter: 0.0438
                            height: 0.0326
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.221466, 0, 0)
                        position2: Qt.vector3d(0.221466, 0, 0)
                        twistAxis1: Qt.vector3d(0.979548, 0.200817, 0.0125867)
                        twistAxis2: Qt.vector3d(0.979548, 0.200817, 0.0125867)
                        planeAxis1: Qt.vector3d(-0.0137574, 0.00443495, 0.999896)
                        planeAxis2: Qt.vector3d(-0.0137574, 0.00443495, 0.999896)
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
