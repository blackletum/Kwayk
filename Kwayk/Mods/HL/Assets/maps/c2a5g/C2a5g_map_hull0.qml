import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core

Node {
    id: node

    property alias waterHull: water_hull0

    // Nodes:
    Node {
        id: c2a5g
        objectName: "c2a5g"
        Body {
            id: sky_hull0
            objectName: "sky_hull0"
            userData: world
            shape: MeshShape {
                source: "meshes/sky_hull0_mesh.mesh"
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
        Body {
            id: water_hull0
            objectName: "water_hull0"
            userData: world
            shape: MeshShape {
                source: "meshes/water_hull0_mesh.mesh"
            }
            objectLayer: Layers.NonSolid
            motionType: Body.Static
        }
    }

    // Animations:
}
