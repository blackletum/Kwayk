import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core

Node {
    id: node

    // Nodes:
    Node {
        id: c2a2h
        objectName: "c2a2h"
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
    }

    // Animations:
}
