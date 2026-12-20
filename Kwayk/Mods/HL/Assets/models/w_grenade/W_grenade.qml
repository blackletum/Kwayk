import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Node {
    id: root
    objectName: "Root"

    readonly property alias model: modelGroup

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_grenade_side_png_texture
        objectName: "images/grenade_side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/grenade_side.png"
    }
    Texture {
        id: images_grenade_skin_png_texture
        objectName: "images/grenade_skin.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/grenade_skin.png"
    }
    Skin {
        id: skin
        joints: [
            line02
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, -0.03029, 5.96047e-07, 1, 0, -0.0781114, 1, -5.96047e-07, 0, 0.013, 0, 0, 0, 1)
        ]
    }

    StudioMaterial {
        id: studio_0_grenade_side_material
        objectName: "grenade_side"
        colorMap: images_grenade_side_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: studio_0_grenade_skin_material
        objectName: "grenade_skin"
        colorMap: images_grenade_skin_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: modelGroup
        property bool castsShadows: false
        objectName: "modelGroup"
        Model {
            id: studio_0
            castsShadows: modelGroup.castsShadows
            objectName: "studio_0"
            source: "meshes/studio_0_mesh.mesh"
            skin: skin
            materials: [
                studio_0_grenade_side_material,
                studio_0_grenade_skin_material
            ]
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: line02
                objectName: "Line02"
                position: Qt.vector3d(-0.0302662, 0.0781114, 0.0129926)
                rotation: Qt.quaternion(2.40281e-05, -7.45058e-09, 1, -3.20375e-07)
            }
        }
    }
}
