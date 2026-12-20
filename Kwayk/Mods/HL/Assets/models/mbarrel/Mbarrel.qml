import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Node {
    id: root

    property int body: 0
    property real alpha: 1

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    Texture {
        id: images_MBrrl1_png_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/MBrrl1.png"
    }
    StudioMaterial {
        id: mbrrl1_material
        colorMap: images_MBrrl1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    // without the skin Qt draws the parts squashed
    Skin {
        id: skin
        joints: [object04, object03, object02, object05, object06]
        inverseBindPoses: [
            Qt.matrix4x4(0, -0.026164, -0.999658, -0.00346263, -1, 0, 0, -0.00627883, 0, 0.999658, -0.026164, -0.00766383, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.232582, -1, 0, 0, 0.0465788, 0, 1, 0, -0.0064116, 0, 0, 0, 1),
            Qt.matrix4x4(0.0037974, 0.0434313, -0.999049, -0.00087306, -0.998134, 0.0610423, -0.00114026, 0.0132542, 0.0609347, 0.99719, 0.0435821, 0.012092, 0, 0, 0, 1),
            Qt.matrix4x4(0.0148368, -0.120901, -0.992554, 0.000705352, -0.992554, -0.121808, 3.05474e-07, -0.00212482, -0.120901, 0.985163, -0.121807, 0.00277109, 0, 0, 0, 1),
            Qt.matrix4x4(0, -0.147735, -0.989027, -9.57665e-05, -1, 0, 0, -0.00176811, 0, 0.989027, -0.147735, -0.00672474, 0, 0, 0, 1)
        ]
    }

    Node {
        id: dummy01
        position: Qt.vector3d(0.00123498, 0.00822754, -0.000626501)
        rotation: Qt.quaternion(2.10734e-08, -2.10734e-08, 0.707107, 0.707107)
        Node {
            id: object04
            position: Qt.vector3d(0.00346516, 0.00544343, -0.000656929)
            rotation: Qt.quaternion(0.999914, -2.7758e-17, 0.0130831, 8.88255e-16)
        }
        Node {
            id: object03
            position: Qt.vector3d(-0.232779, -0.0474142, -0.00181594)
        }
        Node {
            id: object02
            position: Qt.vector3d(0.00118731, -0.0133313, -0.0210567)
            rotation: Qt.quaternion(0.999296, 0.0305157, -0.0217687, -0.00123528)
        }
        Node {
            id: object05
            position: Qt.vector3d(-0.00123444, 0.00094904, -0.0111311)
            rotation: Qt.quaternion(0.996277, -0.0609039, 0.0609038, -0.00372299)
        }
        Node {
            id: object06
            position: Qt.vector3d(0.00116484, 0.00120616, -0.00209856)
            rotation: Qt.quaternion(0.997253, 0, 0.0740711, 8.90625e-16)
        }
    }

    readonly property var meshes: [
        "parts_MBarrel_Gib1_0_mesh", "parts_MBarrel_Gib2_1_mesh", "parts_MBarrel_Gib3_2_mesh",
        "parts_MBarrel_Gib4_3_mesh", "parts_MBarrel_Gib5_4_mesh"
    ]

    function hulls(part) {
        return [Qt.resolvedUrl("meshes/" + root.meshes[part] + ".mesh")]
    }

    Model {
        source: "meshes/" + root.meshes[root.body] + ".mesh"
        materials: [mbrrl1_material]
        skin: skin
        castsShadows: false
        receivesShadows: false
    }
}
