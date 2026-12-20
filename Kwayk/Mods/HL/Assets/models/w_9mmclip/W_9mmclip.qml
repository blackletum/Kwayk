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
        id: images_gclip_png_texture
        objectName: "images/gclip.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gclip.png"
    }
    StudioMaterial {
        id: gclip_material
        objectName: "gclip"
        colorMap: images_gclip_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            box02
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, -0.00512742, -1, 0, 0, 0.00886229, 0, 1, 0, 0, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_9mmclip
        objectName: "w_9mmclip"
        Model {
            id: w_9mmclip_mesh
            objectName: "w_9mmclip_mesh"
            source: "meshes/studio_gclip_0_mesh.mesh"
            skin: skin
            castsShadows: false
            materials: [
                gclip_material
            ]
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: box02
                objectName: "Box02"
                position: Qt.vector3d(-0.00512251, 0, -0.00883847)
                rotation: Qt.quaternion(2.10734e-08, -2.10734e-08, 0.707107, 0.707107)
                scale: Qt.vector3d(1, 1, 1)
            }
        }
    }

    // Animations:
}
