import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Node {
    id: root
    objectName: "Root"

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_Side1_png_texture
        objectName: "images/Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Side1.png"
    }
    Texture {
        id: images_Tip1_png_texture
        objectName: "images/Tip1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tip1.png"
    }
    StudioMaterial {
        id: side1_material
        objectName: "Side1"
        colorMap: images_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tip1_material
        objectName: "Tip1"
        colorMap: images_Tip1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bone_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 4e-06, -1, -9.53674e-07, 0, 0.0050306, -9.53674e-07, 1, 0, 0.000801003, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: grenade
        objectName: "grenade"
        Model {
            id: studio_0
            objectName: "studio_0"
            source: "meshes/studio_0_mesh.mesh"
            skin: skin
            castsShadows: false
            materials: [
                side1_material,
                tip1_material
            ]
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: ngon01
                objectName: "NGon01"
                position: Qt.vector3d(0, -0.001304, 0)
                rotation: Qt.quaternion(1.49012e-08, -1.49012e-08, 1, 1.63913e-07)
                Node {
                    id: bone_1
                    objectName: "bone_1"
                    position: Qt.vector3d(-4e-06, 0.000503, 0.0050306)
                    rotation: Qt.quaternion(0.707107, -0.707107, -2.51216e-15, 1.64709e-21)
                    scale: Qt.vector3d(1, 1, 1)
                }
            }
        }
    }
}
