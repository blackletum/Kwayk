import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias model: modelGroup
    readonly property alias muzzle: attachment0
    readonly property alias lightPoint: lightPoint
    readonly property alias skin: skin

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_rubbergloveCHROME_png_texture
        objectName: "images/rubbergloveCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rubbergloveCHROME.png"
    }
    Texture {
        id: images_PLAYER_Chrome2_png_texture
        objectName: "images/PLAYER_Chrome2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Chrome2.png"
    }
    Texture {
        id: images_buttstockrear_png_texture
        objectName: "images/buttstockrear.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/buttstockrear.png"
    }
    Texture {
        id: images_Silencerback_png_texture
        objectName: "images/Silencerback.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Silencerback.png"
    }
    Texture {
        id: images_PLAYER_ForeArm1_png_texture
        objectName: "images/PLAYER_ForeArm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_ForeArm1.png"
    }
    Texture {
        id: images_HK_chrome_png_texture
        objectName: "images/HK_chrome.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/HK_chrome.png"
    }
    Texture {
        id: images_clip_png_texture
        objectName: "images/clip.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/clip.png"
    }
    Texture {
        id: images_PLAYER_Cuff1_png_texture
        objectName: "images/PLAYER_Cuff1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Cuff1.png"
    }
    Texture {
        id: images_handleback_png_texture
        objectName: "images/handleback.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/handleback.png"
    }
    Texture {
        id: images_sighttop_png_texture
        objectName: "images/sighttop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sighttop.png"
    }
    Texture {
        id: images_gunbodyrear_png_texture
        objectName: "images/gunbodyrear.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gunbodyrear.png"
    }
    Texture {
        id: images_gunsidemap_png_texture
        objectName: "images/gunsidemap.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gunsidemap.png"
    }
    Texture {
        id: images_glback_png_texture
        objectName: "images/glback.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glback.png"
    }
    StudioMaterial {
        id: sighttop_material
        objectName: "sighttop"
        colorMap: images_sighttop_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bone17,
            bone05,
            bone09,
            bone12,
            bone03,
            bone04,
            bone06,
            bone27,
            bone30,
            bone33,
            bone20,
            bone21,
            bone22,
            bone23,
            bone24
        ]
        inverseBindPoses: [
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.0741328, -5.96048e-08, 1, 4.17233e-07, 0.00248753, 4.17233e-07, 3.27826e-07, -1, 1.10032e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, -0.00594436, -5.96048e-08, 1, 4.17233e-07, 0.00586818, 4.17233e-07, 3.27826e-07, -1, 0.00088141, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.0128586, -5.96048e-08, 1, 4.17233e-07, -0.0281422, 4.17233e-07, 3.27826e-07, -1, 1.10032e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.0463038, -5.96048e-08, 1, 4.17233e-07, -0.00352277, 4.17233e-07, 3.27826e-07, -1, 1.10032e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, -0.143565, -5.96048e-08, 1, 4.17233e-07, 0.0358729, 4.17233e-07, 3.27826e-07, -1, 0.011426, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, -0.0249977, -5.96048e-08, 1, 4.17233e-07, 0.0232903, 4.17233e-07, 3.27826e-07, -1, 0.011426, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.00376509, -5.96048e-08, 1, 4.17233e-07, -0.00235892, 4.17233e-07, 3.27826e-07, -1, -0.00598029, 0, 0, 0, 1),
            Qt.matrix4x4(-7.74861e-07, -3.27826e-07, 1, -0.00501317, -5.96048e-08, 1, 4.17233e-07, 0.00839175, -1, -1.19209e-07, -6.85454e-07, 0.012474, 0, 0, 0, 1),
            Qt.matrix4x4(-7.74861e-07, -3.27826e-07, 1, -0.00702237, -5.96048e-08, 1, 4.17233e-07, 0.0160488, -1, -1.19209e-07, -6.85454e-07, 0.01061, 0, 0, 0, 1),
            Qt.matrix4x4(-7.74861e-07, -3.27826e-07, 1, -0.0112657, -5.96048e-08, 1, 4.17233e-07, 0.024333, -1, -1.19209e-07, -6.85454e-07, 0.0083731, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, -0.0999771, -5.96048e-08, 1, 4.17233e-07, 0.0750884, 4.17233e-07, 3.27826e-07, -1, -0.0911142, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.0354724, -5.96048e-08, 1, 4.17233e-07, 0.0433984, 4.17233e-07, 3.27826e-07, -1, -0.0250946, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.0667171, -5.96048e-08, 1, 4.17233e-07, 0.0246263, 4.17233e-07, 3.27826e-07, -1, -0.0172324, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.0781502, -5.96048e-08, 1, 4.17233e-07, 0.00786374, 4.17233e-07, 3.27826e-07, -1, -0.0167298, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.0844101, -5.96048e-08, 1, 4.17233e-07, -0.00561316, 4.17233e-07, 3.27826e-07, -1, -0.0125494, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: player_Cuff1_material
        objectName: "PLAYER_Cuff1"
        colorMap: images_PLAYER_Cuff1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_ForeArm1_material
        objectName: "PLAYER_ForeArm1"
        colorMap: images_PLAYER_ForeArm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: glback_material
        objectName: "glback"
        colorMap: images_glback_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Chrome2_material
        objectName: "PLAYER_Chrome2"
        colorMap: images_PLAYER_Chrome2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: buttstockrear_material
        objectName: "buttstockrear"
        colorMap: images_buttstockrear_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: silencerback_material
        objectName: "Silencerback"
        colorMap: images_Silencerback_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hk_chrome_material
        objectName: "HK_chrome"
        colorMap: images_HK_chrome_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: clip_material
        objectName: "clip"
        colorMap: images_clip_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: rubbergloveCHROME_material
        objectName: "rubbergloveCHROME"
        colorMap: images_rubbergloveCHROME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: handleback_material
        objectName: "handleback"
        colorMap: images_handleback_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gunbodyrear_material
        objectName: "gunbodyrear"
        colorMap: images_gunbodyrear_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gunsidemap_material
        objectName: "gunsidemap"
        colorMap: images_gunsidemap_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: v_9mmar
        objectName: "v_9mmar"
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
                    glback_material,
                    gunsidemap_material,
                    gunbodyrear_material,
                    handleback_material,
                    rubbergloveCHROME_material,
                    clip_material,
                    hk_chrome_material,
                    silencerback_material,
                    buttstockrear_material,
                    player_Chrome2_material,
                    player_ForeArm1_material,
                    player_Cuff1_material,
                    sighttop_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bone01
                objectName: "Bone01"
                position: Qt.vector3d(0.0199662, -0.115352, 0.132309)
                rotation: Qt.quaternion(0.707091, -1.26438e-07, -0.707123, -1.26443e-07)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bone02
                    objectName: "Bone02"
                    Node {
                        id: bone03
                        objectName: "Bone03"
                        position: Qt.vector3d(-0.0887814, -0.000483938, -0.0114259)
                        rotation: Qt.quaternion(1, 1.42291e-14, -9.09495e-13, -2.1684e-19)
                        Node {
                            id: bone04
                            objectName: "Bone04"
                            position: Qt.vector3d(-0.118567, 0.0125826, 0)
                            rotation: Qt.quaternion(1, 1.42291e-14, -9.09495e-13, -2.1684e-19)
                            Node {
                                id: bone05
                                objectName: "Bone05"
                                position: Qt.vector3d(-0.0190534, 0.0174221, 0.0105446)
                                rotation: Qt.quaternion(1, 1.42291e-14, -9.09495e-13, -2.1684e-19)
                                Node {
                                    id: bone06
                                    objectName: "Bone06"
                                }
                                Node {
                                    id: bone08
                                    objectName: "Bone08"
                                    position: Qt.vector3d(-0.018803, 0.0340104, 0.000881299)
                                    rotation: Qt.quaternion(1, 1.42291e-14, -9.09495e-13, -2.1684e-19)
                                    Node {
                                        id: bone09
                                        objectName: "Bone09"
                                        Node {
                                            id: attachment0
                                            objectName: "attachment 0"
                                            position: Qt.vector3d(-0.14, 0.01, -0.005)
                                        }
                                        Node {
                                            id: bone10
                                            objectName: "Bone10"
                                            position: Qt.vector3d(-0.0271743, 0.000929035, 0)
                                            rotation: Qt.quaternion(1, 1.42291e-14, -9.09495e-13, -2.1684e-19)
                                            Node {
                                                id: bone11
                                                objectName: "Bone11"
                                                position: Qt.vector3d(-0.00348389, -0.0169549, 1.86265e-09)
                                                rotation: Qt.quaternion(1, 1.42291e-14, -9.09495e-13, -2.1684e-19)
                                                Node {
                                                    id: bone12
                                                    objectName: "Bone12"
                                                }
                                            }
                                            Node {
                                                id: bone16
                                                objectName: "Bone16"
                                                position: Qt.vector3d(-0.0473372, 0.0051231, 0)
                                                rotation: Qt.quaternion(1, 1.42291e-14, -9.09495e-13, -2.1684e-19)
                                                Node {
                                                    id: bone17
                                                    objectName: "Bone17"
                                                    position: Qt.vector3d(0.0132373, -0.0366818, 0)
                                                    rotation: Qt.quaternion(1, 1.42291e-14, -9.09495e-13, -2.1684e-19)
                                                }
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: bone26
                                    objectName: "Bone26"
                                    position: Qt.vector3d(-0.0184184, -0.00252357, -0.00413176)
                                    rotation: Qt.quaternion(0.707107, 9.81659e-15, 0.707107, 1.03088e-14)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bone27
                                        objectName: "Bone27"
                                    }
                                }
                                Node {
                                    id: bone29
                                    objectName: "Bone29"
                                    position: Qt.vector3d(-0.0165543, -0.0101807, -0.00614096)
                                    rotation: Qt.quaternion(0.707107, 9.81659e-15, 0.707107, 1.03088e-14)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bone30
                                        objectName: "Bone30"
                                    }
                                }
                                Node {
                                    id: bone32
                                    objectName: "Bone32"
                                    position: Qt.vector3d(-0.0143175, -0.0184648, -0.0103843)
                                    rotation: Qt.quaternion(0.707107, 9.81659e-15, 0.707107, 1.03088e-14)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bone33
                                        objectName: "Bone33"
                                    }
                                }
                            }
                        }
                    }
                    Node {
                        id: bone19
                        objectName: "Bone19"
                        position: Qt.vector3d(-0.132369, -0.0396995, 0.0911144)
                        rotation: Qt.quaternion(1, 1.42291e-14, -9.09495e-13, -2.1684e-19)
                        Node {
                            id: bone20
                            objectName: "Bone20"
                            Node {
                                id: bone21
                                objectName: "Bone21"
                                position: Qt.vector3d(-0.135449, 0.0316901, -0.0660196)
                                rotation: Qt.quaternion(1, 1.42291e-14, -9.09495e-13, -2.1684e-19)
                                Node {
                                    id: bone22
                                    objectName: "Bone22"
                                    position: Qt.vector3d(-0.0312447, 0.018772, -0.00786219)
                                    rotation: Qt.quaternion(1, 1.42291e-14, -9.09495e-13, -2.1684e-19)
                                    Node {
                                        id: bone23
                                        objectName: "Bone23"
                                        position: Qt.vector3d(-0.0114332, 0.0167626, -0.00050264)
                                        rotation: Qt.quaternion(1, 1.42291e-14, -9.09495e-13, -2.1684e-19)
                                        Node {
                                            id: bone24
                                            objectName: "Bone24"
                                            position: Qt.vector3d(-0.0062599, 0.0134769, -0.00418034)
                                            rotation: Qt.quaternion(1, 1.42291e-14, -9.09495e-13, -2.1684e-19)
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: longidle_timeline
        objectName: "longidle"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 5000
        currentFrame: 0
        KeyframeGroup {
            target: bone24
            property: "position"
            keyframeSource: "animations/bone24_position_0.qad"
        }
        KeyframeGroup {
            target: bone24
            property: "rotation"
            keyframeSource: "animations/bone24_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone23
            property: "position"
            keyframeSource: "animations/bone23_position_0.qad"
        }
        KeyframeGroup {
            target: bone23
            property: "rotation"
            keyframeSource: "animations/bone23_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone22
            property: "position"
            keyframeSource: "animations/bone22_position_0.qad"
        }
        KeyframeGroup {
            target: bone22
            property: "rotation"
            keyframeSource: "animations/bone22_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone21
            property: "position"
            keyframeSource: "animations/bone21_position_0.qad"
        }
        KeyframeGroup {
            target: bone21
            property: "rotation"
            keyframeSource: "animations/bone21_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone20
            property: "position"
            keyframeSource: "animations/bone20_position_0.qad"
        }
        KeyframeGroup {
            target: bone20
            property: "rotation"
            keyframeSource: "animations/bone20_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone19
            property: "position"
            keyframeSource: "animations/bone19_position_0.qad"
        }
        KeyframeGroup {
            target: bone19
            property: "rotation"
            keyframeSource: "animations/bone19_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone33
            property: "position"
            keyframeSource: "animations/bone33_position_0.qad"
        }
        KeyframeGroup {
            target: bone33
            property: "rotation"
            keyframeSource: "animations/bone33_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone32
            property: "position"
            keyframeSource: "animations/bone32_position_0.qad"
        }
        KeyframeGroup {
            target: bone32
            property: "rotation"
            keyframeSource: "animations/bone32_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone30
            property: "position"
            keyframeSource: "animations/bone30_position_0.qad"
        }
        KeyframeGroup {
            target: bone30
            property: "rotation"
            keyframeSource: "animations/bone30_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone29
            property: "position"
            keyframeSource: "animations/bone29_position_0.qad"
        }
        KeyframeGroup {
            target: bone29
            property: "rotation"
            keyframeSource: "animations/bone29_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone27
            property: "position"
            keyframeSource: "animations/bone27_position_0.qad"
        }
        KeyframeGroup {
            target: bone27
            property: "rotation"
            keyframeSource: "animations/bone27_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone26
            property: "position"
            keyframeSource: "animations/bone26_position_0.qad"
        }
        KeyframeGroup {
            target: bone26
            property: "rotation"
            keyframeSource: "animations/bone26_rotation_0.qad"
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
            target: bone02
            property: "position"
            keyframeSource: "animations/bone02_position_0.qad"
        }
        KeyframeGroup {
            target: bone02
            property: "rotation"
            keyframeSource: "animations/bone02_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone03
            property: "position"
            keyframeSource: "animations/bone03_position_0.qad"
        }
        KeyframeGroup {
            target: bone03
            property: "rotation"
            keyframeSource: "animations/bone03_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone17
            property: "position"
            keyframeSource: "animations/bone17_position_0.qad"
        }
        KeyframeGroup {
            target: bone17
            property: "rotation"
            keyframeSource: "animations/bone17_rotation_0.qad"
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
            target: bone11
            property: "position"
            keyframeSource: "animations/bone11_position_0.qad"
        }
        KeyframeGroup {
            target: bone11
            property: "rotation"
            keyframeSource: "animations/bone11_rotation_0.qad"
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
            target: bone12
            property: "position"
            keyframeSource: "animations/bone12_position_0.qad"
        }
        KeyframeGroup {
            target: bone12
            property: "rotation"
            keyframeSource: "animations/bone12_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone06
            property: "position"
            keyframeSource: "animations/bone06_position_0.qad"
        }
        KeyframeGroup {
            target: bone06
            property: "rotation"
            keyframeSource: "animations/bone06_rotation_0.qad"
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
            target: bone10
            property: "position"
            keyframeSource: "animations/bone10_position_0.qad"
        }
        KeyframeGroup {
            target: bone10
            property: "rotation"
            keyframeSource: "animations/bone10_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone16
            property: "position"
            keyframeSource: "animations/bone16_position_0.qad"
        }
        KeyframeGroup {
            target: bone16
            property: "rotation"
            keyframeSource: "animations/bone16_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "longidle": longidle_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        longidle_timeline,
    ]
}
