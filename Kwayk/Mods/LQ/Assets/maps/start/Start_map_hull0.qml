import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core

Node {
    id: node

    // Nodes:
    Node {
        id: start
        objectName: "start"
        Body {
            objectName: "water_hull0"
            userData: world
            shape: MeshShape {
                source: "meshes/water_hull0_mesh.mesh"
            }
            objectLayer: Layers.NonSolid
            motionType: Body.Static
        }
        Body {
            objectName: "slime_hull0"
            userData: world
            shape: MeshShape {
                source: "meshes/slime_hull0_mesh.mesh"
            }
            objectLayer: Layers.NonSolid
            motionType: Body.Static
        }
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
