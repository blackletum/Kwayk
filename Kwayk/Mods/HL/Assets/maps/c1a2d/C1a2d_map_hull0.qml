import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core

Node {
    id: node

    // Nodes:
    Node {
        id: c1a2d
        objectName: "c1a2d"
        Body {
            id: solid_0_hull0
            objectName: "solid_0_hull0"
            userData: world
            shape: MeshShape {
                source: "meshes/solid_0_hull0_mesh.mesh"
            }
            objectLayer: Layers.Solid
            motionType: Body.Static
        }
    }

    // Animations:
}
