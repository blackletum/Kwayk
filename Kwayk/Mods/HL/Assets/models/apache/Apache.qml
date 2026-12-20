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
    readonly property alias yawBone: bone04
    readonly property alias pitchBone: bone05
    readonly property alias muzzle: attachment0

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_APCHE_Side2_png_texture
        objectName: "images/APCHE_Side2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Side2.png"
    }
    Texture {
        id: images_APCHE_Eside1_png_texture
        objectName: "images/APCHE_Eside1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Eside1.png"
    }
    Texture {
        id: images_APCHE_Exhaust2_png_texture
        objectName: "images/APCHE_Exhaust2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Exhaust2.png"
    }
    Texture {
        id: images_APCHE_TopCanopy1_png_texture
        objectName: "images/APCHE_TopCanopy1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_TopCanopy1.png"
    }
    Texture {
        id: images_APCHE_Front2_png_texture
        objectName: "images/APCHE_Front2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Front2.png"
    }
    Texture {
        id: images_APCHE_Exhaust1_png_texture
        objectName: "images/APCHE_Exhaust1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Exhaust1.png"
    }
    Texture {
        id: images_APCHE_Bottom1_png_texture
        objectName: "images/APCHE_Bottom1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Bottom1.png"
    }
    Texture {
        id: images_APCHE_Side4_png_texture
        objectName: "images/APCHE_Side4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Side4.png"
    }
    Texture {
        id: images_APCHE_Brace1_png_texture
        objectName: "images/APCHE_Brace1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Brace1.png"
    }
    Texture {
        id: images_APCHE_Top_Rotor1_png_texture
        objectName: "images/APCHE_Top_Rotor1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Top_Rotor1.png"
    }
    Texture {
        id: images_APCHE_Top1_png_texture
        objectName: "images/APCHE_Top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Top1.png"
    }
    Texture {
        id: images_APCHE_Wing1_png_texture
        objectName: "images/APCHE_Wing1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Wing1.png"
    }
    Texture {
        id: images_APCHE_Pod_Fnt1_png_texture
        objectName: "images/APCHE_Pod_Fnt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Pod_Fnt1.png"
    }
    Texture {
        id: images_APCHE_Missles1_png_texture
        objectName: "images/APCHE_Missles1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Missles1.png"
    }
    Texture {
        id: images_APCHE_Wheel_Gun1_png_texture
        objectName: "images/APCHE_Wheel&Gun1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Wheel&Gun1.png"
    }
    Texture {
        id: images_APCHE_Tail1_png_texture
        objectName: "images/APCHE_Tail1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Tail1.png"
    }
    Texture {
        id: images_APCHE_TailRotor1_png_texture
        objectName: "images/APCHE_TailRotor1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_TailRotor1.png"
    }
    Texture {
        id: images_APCHE_Blade1_png_texture
        objectName: "images/APCHE_Blade1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Blade1.png"
    }
    Texture {
        id: images_APCHE_Tail_Fin1_png_texture
        objectName: "images/APCHE_Tail_Fin1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Tail_Fin1.png"
    }
    Texture {
        id: images_APCHE_Front1_png_texture
        objectName: "images/APCHE_Front1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Front1.png"
    }
    Texture {
        id: images_APCHE_Pod1_png_texture
        objectName: "images/APCHE_Pod1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Pod1.png"
    }
    Texture {
        id: images_APCHE_Side3_png_texture
        objectName: "images/APCHE_Side3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Side3.png"
    }
    Texture {
        id: images_APCHE_Extra1_png_texture
        objectName: "images/APCHE_Extra1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/APCHE_Extra1.png"
    }
    StudioMaterial {
        id: apche_Wing1_material
        objectName: "APCHE_Wing1"
        colorMap: images_APCHE_Wing1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Blade1_material
        objectName: "APCHE_Blade1"
        colorMap: images_APCHE_Blade1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Brace1_material
        objectName: "APCHE_Brace1"
        colorMap: images_APCHE_Brace1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Pod1_material
        objectName: "APCHE_Pod1"
        colorMap: images_APCHE_Pod1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Extra1_material
        objectName: "APCHE_Extra1"
        colorMap: images_APCHE_Extra1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Exhaust1_material
        objectName: "APCHE_Exhaust1"
        colorMap: images_APCHE_Exhaust1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Side2_material
        objectName: "APCHE_Side2"
        colorMap: images_APCHE_Side2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            dummy01,
            bone14,
            bone09,
            bone04,
            bone05,
            bone01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(-0.998631, -0.0523092, -2.89679e-07, 0.0830918, -0.0523091, 0.998631, 4.02631e-07, -0.895573, 3.72869e-07, 2.8812e-07, -1, -2.72404e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.30385e-07, -2.68221e-07, 2.00817, -1.1176e-08, 1, 4.17233e-07, -0.813885, 3.72869e-07, 2.8812e-07, -1, -3.62404e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.30385e-07, -2.68221e-07, -3.17448, -1.1176e-08, 1, 4.17233e-07, -1.10036, 3.72869e-07, 2.8812e-07, -1, -7.74036e-08, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.30385e-07, -2.68221e-07, 1.0667, -1.1176e-08, 1, 4.17233e-07, -0.561388, 3.72869e-07, 2.8812e-07, -1, -3.17404e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.30385e-07, -2.68221e-07, 1.0742, -1.1176e-08, 1, 4.17233e-07, -0.278867, 3.72869e-07, 2.8812e-07, -1, -3.17404e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.30385e-07, -2.68221e-07, 0.0953458, -1.1176e-08, 1, 4.17233e-07, -1.53636, 3.72869e-07, 2.8812e-07, -1, 0.00477234, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: apche_Exhaust2_material
        objectName: "APCHE_Exhaust2"
        colorMap: images_APCHE_Exhaust2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Eside1_material
        objectName: "APCHE_Eside1"
        colorMap: images_APCHE_Eside1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_TopCanopy1_material
        objectName: "APCHE_TopCanopy1"
        colorMap: images_APCHE_TopCanopy1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Front2_material
        objectName: "APCHE_Front2"
        colorMap: images_APCHE_Front2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Bottom1_material
        objectName: "APCHE_Bottom1"
        colorMap: images_APCHE_Bottom1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Side4_material
        objectName: "APCHE_Side4"
        colorMap: images_APCHE_Side4_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Top_Rotor1_material
        objectName: "APCHE_Top_Rotor1"
        colorMap: images_APCHE_Top_Rotor1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Top1_material
        objectName: "APCHE_Top1"
        colorMap: images_APCHE_Top1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Pod_Fnt1_material
        objectName: "APCHE_Pod_Fnt1"
        colorMap: images_APCHE_Pod_Fnt1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Missles1_material
        objectName: "APCHE_Missles1"
        colorMap: images_APCHE_Missles1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Wheel_Gun1_material
        objectName: "APCHE_Wheel&Gun1"
        colorMap: images_APCHE_Wheel_Gun1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Side3_material
        objectName: "APCHE_Side3"
        colorMap: images_APCHE_Side3_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Front1_material
        objectName: "APCHE_Front1"
        colorMap: images_APCHE_Front1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Tail_Fin1_material
        objectName: "APCHE_Tail_Fin1"
        colorMap: images_APCHE_Tail_Fin1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_TailRotor1_material
        objectName: "APCHE_TailRotor1"
        colorMap: images_APCHE_TailRotor1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: apche_Tail1_material
        objectName: "APCHE_Tail1"
        colorMap: images_APCHE_Tail1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: apache
        objectName: "apache"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: body_0
                castsShadows: modelGroup.castsShadows
                objectName: "body_0"
                source: "meshes/body_0_mesh.mesh"
                skin: skin
                materials: [
                    apche_Side2_material,
                    apche_Tail1_material,
                    apche_TailRotor1_material,
                    apche_Tail_Fin1_material,
                    apche_Front1_material,
                    apche_Side3_material,
                    apche_Wheel_Gun1_material,
                    apche_Missles1_material,
                    apche_Pod_Fnt1_material,
                    apche_Top1_material,
                    apche_Top_Rotor1_material,
                    apche_Side4_material,
                    apche_Bottom1_material,
                    apche_Front2_material,
                    apche_TopCanopy1_material,
                    apche_Eside1_material,
                    apche_Exhaust2_material,
                    apche_Exhaust1_material,
                    apche_Brace1_material,
                    apche_Wing1_material,
                    apche_Extra1_material,
                    apche_Pod1_material,
                    apche_Blade1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: dummy01
                objectName: "Dummy01"
                position: Qt.vector3d(3.64876e-05, -0.826307, 0.0688302)
                rotation: Qt.quaternion(0.706865, 0.0185003, -0.706865, -0.0185005)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: dummy04
                    objectName: "Dummy04"
                    position: Qt.vector3d(3.06374, -0.295142, -1.8e-07)
                    rotation: Qt.quaternion(0.999658, 1.06618e-14, -3.55393e-15, 0.0261635)
                    Node {
                        id: bone08
                        objectName: "Bone08"
                        position: Qt.vector3d(0.0239124, -0.0135132, 0)
                        rotation: Qt.quaternion(1, 6.85216e-15, 0, 0)
                        Node {
                            id: bone09
                            objectName: "Bone09"
                            position: Qt.vector3d(0.142591, 0.67018, -1.49994e-08)
                            rotation: Qt.quaternion(1, 6.85216e-15, 0, 0)
                        }
                    }
                }
                Node {
                    id: bone01
                    objectName: "Bone01"
                    position: Qt.vector3d(-0.0924891, 0.633698, -0.00477261)
                    rotation: Qt.quaternion(0.999658, 1.06618e-14, -3.55393e-15, 0.0261635)
                }
                Node {
                    id: bone04
                    objectName: "Bone04"
                    position: Qt.vector3d(-1.01151, -0.390751, 4.50018e-08)
                    rotation: Qt.quaternion(0.999658, 1.06618e-14, -3.55393e-15, 0.0261635)
                    Node {
                        id: bone05
                        objectName: "Bone05"
                        position: Qt.vector3d(-0.00750053, -0.282522, 3.63798e-12)
                        rotation: Qt.quaternion(1, 6.85216e-15, 0, 0)
                        Node {
                            id: attachment0
                            objectName: "attachment0"
                            position: Qt.vector3d(-0.55, 0, 0)
                        }
                    }
                }
                Node {
                    id: bone13
                    objectName: "Bone13"
                    position: Qt.vector3d(-1.29198, -0.160037, 6.00012e-08)
                    rotation: Qt.quaternion(0.999658, 1.06618e-14, -3.55393e-15, 0.0261635)
                    Node {
                        id: bone14
                        objectName: "Bone14"
                        position: Qt.vector3d(-0.673457, 0.00742775, 2.99988e-08)
                        rotation: Qt.quaternion(1, 6.85216e-15, 0, 0)
                    }
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: idle_timeline
        objectName: "idle"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 353
        currentFrame: 0
        KeyframeGroup {
            target: bone14
            property: "position"
            keyframeSource: "animations/bone14_position_0.qad"
        }
        KeyframeGroup {
            target: bone14
            property: "rotation"
            keyframeSource: "animations/bone14_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone13
            property: "position"
            keyframeSource: "animations/bone13_position_0.qad"
        }
        KeyframeGroup {
            target: bone13
            property: "rotation"
            keyframeSource: "animations/bone13_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone05
            property: "position"
            keyframeSource: "animations/bone05_position_0.qad"
        }
        KeyframeGroup {
            target: bone05
            property: "rotation"
            keyframeSource: "animations/bone05_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone04
            property: "position"
            keyframeSource: "animations/bone04_position_0.qad"
        }
        KeyframeGroup {
            target: bone04
            property: "rotation"
            keyframeSource: "animations/bone04_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone01
            property: "position"
            keyframeSource: "animations/bone01_position_0.qad"
        }
        KeyframeGroup {
            target: bone01
            property: "rotation"
            keyframeSource: "animations/bone01_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone09
            property: "position"
            keyframeSource: "animations/bone09_position_0.qad"
        }
        KeyframeGroup {
            target: bone09
            property: "rotation"
            keyframeSource: "animations/bone09_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone08
            property: "position"
            keyframeSource: "animations/bone08_position_0.qad"
        }
        KeyframeGroup {
            target: bone08
            property: "rotation"
            keyframeSource: "animations/bone08_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy04
            property: "position"
            keyframeSource: "animations/dummy04_position_0.qad"
        }
        KeyframeGroup {
            target: dummy04
            property: "rotation"
            keyframeSource: "animations/dummy04_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy01
            property: "position"
            keyframeSource: "animations/dummy01_position_0.qad"
        }
        KeyframeGroup {
            target: dummy01
            property: "rotation"
            keyframeSource: "animations/dummy01_rotation_0.qad"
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
