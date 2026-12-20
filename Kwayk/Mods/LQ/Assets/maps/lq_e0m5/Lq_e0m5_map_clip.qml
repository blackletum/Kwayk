import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core

Node {
    id: root
    objectName: "Root"

    // Resources

    // Nodes:
    Body {
        id: lq_e0m5_clip
        userData: world
        objectLayer: Layers.PlayerClip
        motionType: Body.Static
        shape: MeshShape {
            source: "meshes/clip_mesh.mesh"
        }
    }

    // Animations:
}
