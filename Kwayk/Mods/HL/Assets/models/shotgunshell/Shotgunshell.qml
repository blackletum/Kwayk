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
        id: images_shell_png_texture
        objectName: "images/shell.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/shell.png"
    }
    StudioMaterial {
        id: shell_material
        objectName: "shell"
        colorMap: images_shell_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            shell
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, -5.958e-05, -3.57628e-07, 1, 0, -0.00825173, 1, 3.57628e-07, 0, 0.0232428, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: shotgunshell
        objectName: "shotgunshell"
        Model {
            id: studio_0
            objectName: "studio_0"
            source: "meshes/studio_shell_0_mesh.mesh"
            skin: skin
            castsShadows: false
            materials: [
                shell_material
            ]
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: shell
                objectName: "shell"
                position: Qt.vector3d(-7.79915e-05, 0.00825172, 0.0232224)
                rotation: Qt.quaternion(1.49012e-08, -1.49012e-08, 1, 1.63913e-07)
            }
        }
    }
}
