import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias model: modelGroup
    readonly property alias lightPoint: lightPoint
    readonly property alias skin: skin

    property int textureSkin: 0

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_canbutt_png_texture
        objectName: "images/canbutt.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/canbutt.png"
    }
    Texture {
        id: images_gensoda1_png_texture
        objectName: "images/gensoda1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gensoda1.png"
    }
    Texture {
        id: images_gensoda2_png_texture
        objectName: "images/gensoda2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gensoda2.png"
    }
    Texture {
        id: images_gensoda3_png_texture
        objectName: "images/gensoda3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gensoda3.png"
    }
    Texture {
        id: images_gensoda4_png_texture
        objectName: "images/gensoda4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gensoda4.png"
    }
    Texture {
        id: images_gensoda5_png_texture
        objectName: "images/gensoda5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gensoda5.png"
    }
    Texture {
        id: images_gensoda6_png_texture
        objectName: "images/gensoda6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gensoda6.png"
    }
    Texture {
        id: images_cantop_png_texture
        objectName: "images/cantop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cantop.png"
    }
    StudioMaterial {
        id: canbutt_material
        objectName: "canbutt"
        colorMap: images_canbutt_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gensoda1_material
        objectName: "gensoda1"
        colorMap: {
            const maps = [
                images_gensoda1_png_texture,
                images_gensoda2_png_texture,
                images_gensoda3_png_texture,
                images_gensoda4_png_texture,
                images_gensoda5_png_texture,
                images_gensoda6_png_texture
            ]
            const index = Math.max(0, Math.min(maps.length - 1, root.textureSkin))
            return maps[index]
        }
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: cantop_material
        objectName: "cantop"
        colorMap: images_cantop_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            cylinder01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.0165976, -0.99986, -0.00226593, 0.0358116, 0.999839, 0.0165815, 0.0069411, 0.00384611, -0.00690256, -0.00238077, 0.999973, 0.06363, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: can
        objectName: "can"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: can_0
                castsShadows: modelGroup.castsShadows
                objectName: "can_0"
                source: "meshes/can_0_mesh.mesh"
                skin: skin
                materials: [
                    canbutt_material,
                    gensoda1_material,
                    cantop_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: cylinder01
                objectName: "Cylinder01"
                position: Qt.vector3d(0.00396833, 0.0358942, 0.0635394)
                rotation: Qt.quaternion(0.00162582, -0.701212, 0.712943, -0.00326873)
                scale: Qt.vector3d(1, 1, 1)
            }
        }
    }

    // Animations:
    Timeline {
        id: idle_timeline
        objectName: "idle"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 0
        currentFrame: 0
        KeyframeGroup {
            target: cylinder01
            property: "position"
            keyframeSource: "animations/cylinder01_position_0.qad"
        }
        KeyframeGroup {
            target: cylinder01
            property: "rotation"
            keyframeSource: "animations/cylinder01_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "idle": idle_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        idle_timeline,
    ]
}
