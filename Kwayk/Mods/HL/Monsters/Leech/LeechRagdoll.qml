// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

// the overlapping boxes do not collide
Ragdoll {
    readonly property string headJoint: ""

    readonly property string pelvisJoint: dummy01.jointName

    motionType: Body.Kinematic
    motionQuality: Body.LinearCast
    disableOverlappingPartCollisions: true

    parts: [
        dummy01,
        bone02,
        bone03,
        bone04,
        bone05
    ]

    RagdollPart {
        id: dummy01
        jointName: "Dummy01"
        mass: 0.002
        position: Qt.vector3d(2.44141e-05, 0.00042582, -0.0512516)
        rotation: Qt.quaternion(0.748967, 0, -0.662608, 0)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(-0.0034, 0.0036, -0.0001)
            shape: BoxShape {
                extents: Qt.vector3d(0.0092, 0.0187, 0.0129)
            }
        }
        RagdollPart {
            id: bone02
            jointName: "Bone02"
            mass: 0.001
            position: Qt.vector3d(0.00123837, 0.00094794, 0)
            rotation: Qt.quaternion(0.993077, 0, 0.117467, 0)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.0115, -0.0007, -0.0002)
                shape: BoxShape {
                    extents: Qt.vector3d(0.0229, 0.021, 0.0071)
                }
            }
            constraintToParent: SwingTwistConstraintSettings {
                position1: Qt.vector3d(0.00123837, 0.00094794, 0)
                position2: Qt.vector3d(0.00123837, 0.00094794, 0)
                twistAxis1: Qt.vector3d(0.972403, 0, -0.233308)
                twistAxis2: Qt.vector3d(0.972403, 0, -0.233308)
                planeAxis1: Qt.vector3d(0.233308, 0, 0.972403)
                planeAxis2: Qt.vector3d(0.233308, 0, 0.972403)
                twistMinAngle: -10
                twistMaxAngle: 10
                normalHalfConeAngle: 30
                planeHalfConeAngle: 30
            }
            RagdollPart {
                id: bone03
                jointName: "Bone03"
                mass: 0.001
                position: Qt.vector3d(0.0227549, -0.00015479, 0)
                rotation: Qt.quaternion(0.956351, 0, 0.292219, 0)
                shape: RotatedTranslatedShape {
                    position: Qt.vector3d(0.0151, -0.0002, -0.0001)
                    shape: BoxShape {
                        extents: Qt.vector3d(0.0302, 0.0283, 0.0153)
                    }
                }
                constraintToParent: SwingTwistConstraintSettings {
                    position1: Qt.vector3d(0.0227549, -0.00015479, 0)
                    position2: Qt.vector3d(0.0227549, -0.00015479, 0)
                    twistAxis1: Qt.vector3d(0.829215, 0, -0.558928)
                    twistAxis2: Qt.vector3d(0.829215, 0, -0.558928)
                    planeAxis1: Qt.vector3d(0.558928, 0, 0.829215)
                    planeAxis2: Qt.vector3d(0.558928, 0, 0.829215)
                    twistMinAngle: -10
                    twistMaxAngle: 10
                    normalHalfConeAngle: 30
                    planeHalfConeAngle: 30
                }
                RagdollPart {
                    id: bone04
                    jointName: "Bone04"
                    mass: 0.001
                    position: Qt.vector3d(0.0300303, -0.00015479, 0)
                    rotation: Qt.quaternion(0.911859, 0, -0.410504, 0)
                    shape: RotatedTranslatedShape {
                        position: Qt.vector3d(0.0237, 0, 0)
                        shape: BoxShape {
                            extents: Qt.vector3d(0.0474, 0.024, 0.012)
                        }
                    }
                    constraintToParent: SwingTwistConstraintSettings {
                        position1: Qt.vector3d(0.0300303, -0.00015479, 0)
                        position2: Qt.vector3d(0.0300303, -0.00015479, 0)
                        twistAxis1: Qt.vector3d(0.662973, 0, 0.748644)
                        twistAxis2: Qt.vector3d(0.662973, 0, 0.748644)
                        planeAxis1: Qt.vector3d(-0.748644, 0, 0.662973)
                        planeAxis2: Qt.vector3d(-0.748644, 0, 0.662973)
                        twistMinAngle: -10
                        twistMaxAngle: 10
                        normalHalfConeAngle: 30
                        planeHalfConeAngle: 30
                    }
                    RagdollPart {
                        id: bone05
                        jointName: "Bone05"
                        mass: 0.001
                        position: Qt.vector3d(0.0470578, -0.00046438, 0)
                        rotation: Qt.quaternion(0.972398, 0, -0.233329, 0)
                        shape: RotatedTranslatedShape {
                            position: Qt.vector3d(0.006, 0.0005, -0.0001)
                            shape: BoxShape {
                                extents: Qt.vector3d(0.0119, 0.0165, 0.0022)
                            }
                        }
                        constraintToParent: SwingTwistConstraintSettings {
                            position1: Qt.vector3d(0.0470578, -0.00046438, 0)
                            position2: Qt.vector3d(0.0470578, -0.00046438, 0)
                            twistAxis1: Qt.vector3d(0.891115, 0, 0.453777)
                            twistAxis2: Qt.vector3d(0.891115, 0, 0.453777)
                            planeAxis1: Qt.vector3d(-0.453777, 0, 0.891115)
                            planeAxis2: Qt.vector3d(-0.453777, 0, 0.891115)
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
