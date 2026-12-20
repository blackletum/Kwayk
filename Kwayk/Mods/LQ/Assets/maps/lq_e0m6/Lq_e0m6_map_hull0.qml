import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core

Node {
    id: node

    // Nodes:
    Node {
        id: lq_e0m6
        objectName: "lq_e0m6"
        Body {
            objectName: "water_hull0"
            userData: world
            shape: MeshShape { source: "meshes/water_hull0_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Static
        }
        Body {
            objectName: "lava_hull0"
            userData: world
            shape: MeshShape { source: "meshes/lava_hull0_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Static
        }
        Body {
            id: solid_0_hull0
            objectName: "solid_0_hull0"
            userData: world
            shape: MeshShape { source: "meshes/solid_0_hull0_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Static
        }
    }

    // Animations:
}
