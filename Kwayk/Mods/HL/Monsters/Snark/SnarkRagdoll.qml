// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

Ragdoll {
    readonly property string headJoint: ""

    readonly property string pelvisJoint: spine.jointName

    motionType: Body.Kinematic
    motionQuality: Body.LinearCast
    parts: [spine]

    RagdollPart {
        id: spine
        jointName: "Bip01 Spine"
        mass: 0.01
        position: Qt.vector3d(0.000764, 0.061174, 0.031907)
        rotation: Qt.quaternion(-0.046223, -0.70561, 0.046221, 0.70558)
        shape: RotatedTranslatedShape {
            position: Qt.vector3d(0.03175, -0.00505, -0.00095)
            shape: BoxShape {
                extents: Qt.vector3d(0.0795, 0.0727, 0.0739)
            }
        }
    }
}
