import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core

Node {
    id: node

    property alias model_1: _1
    property alias model_2: _2
    property alias model_3: _3
    property alias model_4: _4
    property alias model_5: _5
    property alias model_6: _6
    property alias model_7: _7
    property alias model_8: _8
    property alias model_9: _9
    property alias model_10: _10
    property alias model_11: _11
    property alias model_12: _12
    property alias model_13: _13
    property alias model_14: _14
    property alias model_15: _15
    property alias model_16: _16
    property alias model_17: _17
    property alias model_18: _18
    property alias model_19: _19
    property alias model_20: _20
    property alias model_21: _21
    property alias model_22: _22
    property alias model_23: _23
    property alias model_24: _24
    property alias model_25: _25
    property alias model_26: _26
    property alias model_27: _27
    property alias model_28: _28
    property alias model_29: _29
    property alias model_30: _30
    property alias model_31: _31
    property alias model_32: _32
    property alias model_33: _33
    property alias model_34: _34
    property alias model_35: _35
    property alias model_36: _36
    property alias model_37: _37
    property alias model_38: _38
    property alias model_39: _39
    property alias model_40: _40
    property alias model_41: _41
    property alias model_42: _42
    property alias model_43: _43
    property alias model_44: _44
    property alias model_45: _45
    property alias model_46: _46
    property alias model_47: _47
    property alias model_48: _48
    property alias model_49: _49
    property alias model_50: _50
    property alias model_51: _51
    property alias model_52: _52
    property alias model_53: _53
    property alias model_54: _54
    property alias model_55: _55
    property alias model_56: _56
    property alias model_57: _57
    property alias model_58: _58
    property alias model_59: _59
    property alias model_60: _60
    property alias model_61: _61
    property alias model_62: _62
    property alias model_63: _63
    property alias model_64: _64
    property alias model_65: _65
    property alias model_66: _66
    property alias model_67: _67
    property alias model_68: _68
    property alias model_69: _69
    property alias model_70: _70
    property alias model_71: _71
    property alias model_72: _72
    property alias model_73: _73
    property alias model_74: _74
    property alias model_75: _75
    property alias model_76: _76
    property alias model_77: _77
    property alias model_78: _78
    property alias model_79: _79
    property alias model_80: _80
    property alias model_81: _81
    property alias model_82: _82
    property alias model_83: _83
    property alias model_84: _84
    property alias model_85: _85
    property alias model_86: _86
    property alias model_87: _87
    property alias model_88: _88
    property alias model_89: _89
    property alias model_90: _90
    property alias model_91: _91
    property alias model_92: _92
    property alias model_93: _93
    property alias model_94: _94
    property alias model_95: _95
    property alias model_96: _96
    property alias model_97: _97
    property alias model_98: _98
    property alias model_99: _99
    property alias model_100: _100
    property alias model_101: _101
    property alias model_102: _102
    // Resources
    Texture {
        id: images_xeno_8brd1_png_texture
        objectName: "images/xeno_8brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_8brd1.png"
    }
    Texture {
        id: images__xeno_16b_png_texture
        objectName: "images/_xeno_16b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_xeno_16b.png"
    }
    Texture {
        id: images_c4a2_shell1_png_texture
        objectName: "images/c4a2_shell1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a2_shell1.png"
    }
    Texture {
        id: images_crys_3top_png_texture
        objectName: "images/crys_3top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crys_3top.png"
    }
    Texture {
        id: images_pod1_png_texture
        objectName: "images/pod1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pod1.png"
    }
    Texture {
        id: images_scrollxen1_png_texture
        objectName: "images/scrollxen1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/scrollxen1.png"
    }
    Texture {
        id: images_tech_sup1_png_texture
        objectName: "images/tech_sup1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_sup1.png"
    }
    Texture {
        id: images_xeno_gird2_png_texture
        objectName: "images/xeno_gird2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_gird2.png"
    }
    Texture {
        id: images_xeno_bn4_png_texture
        objectName: "images/xeno_bn4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_bn4.png"
    }
    Texture {
        id: images_xeno_bn3_png_texture
        objectName: "images/xeno_bn3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_bn3.png"
    }
    Texture {
        id: images_xeno_7wa_png_texture
        objectName: "images/xeno_7wa.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_7wa.png"
    }
    Texture {
        id: images_xeno_6aw1_png_texture
        objectName: "images/xeno_6aw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6aw1.png"
    }
    Texture {
        id: images_tech_sup4_png_texture
        objectName: "images/tech_sup4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_sup4.png"
    }
    Texture {
        id: images__fluid1a_png_texture
        objectName: "images/!fluid1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!fluid1a.png"
    }
    Texture {
        id: images_tech_gen_png_texture
        objectName: "images/tech_gen.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_gen.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_c4a2_shell1b_png_texture
        objectName: "images/c4a2_shell1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a2_shell1b.png"
    }
    Texture {
        id: images_water3_png_texture
        objectName: "images/water3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/water3.png"
    }
    Texture {
        id: images_c4a1a_swmpwl_png_texture
        objectName: "images/c4a1a_swmpwl.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a1a_swmpwl.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model9__xeno_16b_material
        objectName: "_xeno_16b"
        frameMaps: [{ colorMap: images__xeno_16b_png_texture }]
    }
    BrushMaterial {
        id: model26__xeno_16b_material
        objectName: "_xeno_16b"
        frameMaps: [{ colorMap: images__xeno_16b_png_texture }]
    }
    WaterMaterial {
        id: model28_water3_material
        objectName: "water3"
        colorMap: images_water3_png_texture
        waterColor: "#97c3c2"
        cullMode: Material.NoCulling
    }
    WaterMaterial {
        id: model44_water3_material
        objectName: "water3"
        colorMap: images_water3_png_texture
        waterColor: "#97c3c2"
        cullMode: Material.NoCulling
    }
    BrushMaterial {
        id: model49_c4a1a_swmpwl_material
        objectName: "c4a1a_swmpwl"
        frameMaps: [{ colorMap: images_c4a1a_swmpwl_png_texture }]
    }
    BrushMaterial {
        id: model50_c4a1a_swmpwl_material
        objectName: "c4a1a_swmpwl"
        frameMaps: [{ colorMap: images_c4a1a_swmpwl_png_texture }]
    }
    BrushMaterial {
        id: model51_c4a1a_swmpwl_material
        objectName: "c4a1a_swmpwl"
        frameMaps: [{ colorMap: images_c4a1a_swmpwl_png_texture }]
    }
    BrushMaterial {
        id: model52_c4a1a_swmpwl_material
        objectName: "c4a1a_swmpwl"
        frameMaps: [{ colorMap: images_c4a1a_swmpwl_png_texture }]
    }
    BrushMaterial {
        id: model61_scrollxen1_material
        objectName: "scrollxen1"
        frameMaps: [{ colorMap: images_scrollxen1_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model89_xeno_7wa_material
        objectName: "xeno_7wa"
        frameMaps: [{ colorMap: images_xeno_7wa_png_texture }]
    }
    BrushMaterial {
        id: model98_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model99_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model100_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: tech_sup1_material
        objectName: "tech_sup1"
        frameMaps: [{ colorMap: images_tech_sup1_png_texture }]
    }
    WaterMaterial {
        id: _fluid1a_material
        objectName: "!fluid1a"
        colorMap: images__fluid1a_png_texture
        waterColor: "#321c19"
    }
    BrushMaterial {
        id: scrollxen1_material
        objectName: "scrollxen1"
        frameMaps: [{ colorMap: images_scrollxen1_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: pod1_material
        objectName: "pod1"
        frameMaps: [{ colorMap: images_pod1_png_texture }]
    }
    BrushMaterial {
        id: c4a2_shell1_material
        objectName: "c4a2_shell1"
        frameMaps: [{ colorMap: images_c4a2_shell1_png_texture }]
    }
    BrushMaterial {
        id: xeno_bn4_material
        objectName: "xeno_bn4"
        frameMaps: [{ colorMap: images_xeno_bn4_png_texture }]
    }
    BrushMaterial {
        id: crys_3top_material
        objectName: "crys_3top"
        frameMaps: [{ colorMap: images_crys_3top_png_texture }]
    }
    BrushMaterial {
        id: xeno_gird2_material
        objectName: "xeno_gird2"
        frameMaps: [{ colorMap: images_xeno_gird2_png_texture }]
    }
    BrushMaterial {
        id: xeno_8brd1_material
        objectName: "xeno_8brd1"
        frameMaps: [{ colorMap: images_xeno_8brd1_png_texture }]
    }
    BrushMaterial {
        id: xeno_7wa_material
        objectName: "xeno_7wa"
        frameMaps: [{ colorMap: images_xeno_7wa_png_texture }]
    }
    BrushMaterial {
        id: xeno_6aw1_material
        objectName: "xeno_6aw1"
        frameMaps: [{ colorMap: images_xeno_6aw1_png_texture }]
    }
    BrushMaterial {
        id: tech_sup4_material
        objectName: "tech_sup4"
        frameMaps: [{ colorMap: images_tech_sup4_png_texture }]
    }
    BrushMaterial {
        id: tech_gen_material
        objectName: "tech_gen"
        frameMaps: [{ colorMap: images_tech_gen_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: c4a2_shell1b_material
        objectName: "c4a2_shell1b"
        frameMaps: [{ colorMap: images_c4a2_shell1b_png_texture }]
    }
    BrushMaterial {
        id: c4a1a_swmpwl_material
        objectName: "c4a1a_swmpwl"
        frameMaps: [{ colorMap: images_c4a1a_swmpwl_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: water3_material
        objectName: "water3"
        frameMaps: [{ colorMap: images_water3_png_texture }]
    }
    BrushMaterial {
        id: xeno_bn3_material
        objectName: "xeno_bn3"
        frameMaps: [{ colorMap: images_xeno_bn3_png_texture }]
    }
    BrushMaterial {
        id: _xeno_16b_material
        objectName: "_xeno_16b"
        frameMaps: [{ colorMap: images__xeno_16b_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c4a1b_root
        objectName: "c4a1b_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c4a1b_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c4a1b
                castsShadows: false
                objectName: "c4a1b"
                source: "meshes/c4a1b_mesh.mesh"
                materials: [
                    _fluid1a_material,
                    black_material,
                    c4a1a_swmpwl_material,
                    c4a2_shell1b_material,
                    sky_material,
                    tech_gen_material,
                    tech_sup4_material,
                    xeno_6aw1_material,
                    xeno_7wa_material,
                    xeno_8brd1_material,
                    xeno_bn4_material,
                    xeno_gird2_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7wa_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7wa_mesh31.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh31.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7wa_mesh33.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh33.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7wa_mesh35.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh35.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/_5_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_5_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_swmpwl_material,
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/crys_3top_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3top_mesh.mesh"
                castsShadows: false
                materials: [
                    crys_3top_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/crys_3top_mesh43.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3top_mesh43.mesh"
                castsShadows: false
                materials: [
                    crys_3top_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/c4a1a_swmpwl_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_swmpwl_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_swmpwl_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/_xeno_16b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_xeno_16b_mesh.mesh"
                castsShadows: false
                materials: [
                    model9__xeno_16b_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/c4a1a_swmpwl_mesh51.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_swmpwl_mesh51.mesh"
                castsShadows: false
                materials: [
                    c4a1a_swmpwl_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/_11_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_11_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_swmpwl_material,
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/_12_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_12_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_swmpwl_material,
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/c4a1a_swmpwl_mesh57.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_swmpwl_mesh57.mesh"
                castsShadows: false
                materials: [
                    c4a1a_swmpwl_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: ConvexHullShape { source: "meshes/_14_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_14_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: ConvexHullShape { source: "meshes/_15_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_15_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/c4a1a_swmpwl_mesh65.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_swmpwl_mesh65.mesh"
                castsShadows: false
                materials: [
                    c4a1a_swmpwl_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7wa_mesh67.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh67.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7wa_mesh69.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh69.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7wa_mesh71.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh71.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: MeshShape { source: "meshes/xeno_bn3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_bn3_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_bn3_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: ConvexHullShape { source: "meshes/_21_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_21_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            position: Qt.vector3d(7.68, 0.48, -29.36)
            shape: MeshShape { source: "meshes/_22_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_22_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_swmpwl_material,
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/c4a1a_swmpwl_mesh81.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_swmpwl_mesh81.mesh"
                castsShadows: false
                materials: [
                    c4a1a_swmpwl_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/c4a1a_swmpwl_mesh83.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_swmpwl_mesh83.mesh"
                castsShadows: false
                materials: [
                    c4a1a_swmpwl_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: ConvexHullShape { source: "meshes/_25_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_25_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: MeshShape { source: "meshes/_xeno_16b_mesh87.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_xeno_16b_mesh87.mesh"
                castsShadows: false
                materials: [
                    model26__xeno_16b_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            shape: MeshShape { source: "meshes/_27_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_27_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: ConvexHullShape { source: "meshes/water3_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water3_mesh.mesh"
                castsShadows: false
                materials: [
                    model28_water3_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: ConvexHullShape { source: "meshes/_29_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_29_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: ConvexHullShape { source: "meshes/_30_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_30_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: ConvexHullShape { source: "meshes/_31_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_31_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            shape: MeshShape { source: "meshes/crys_3top_mesh101.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3top_mesh101.mesh"
                castsShadows: false
                materials: [
                    crys_3top_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/crys_3top_mesh103.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3top_mesh103.mesh"
                castsShadows: false
                materials: [
                    crys_3top_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/crys_3top_mesh105.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3top_mesh105.mesh"
                castsShadows: false
                materials: [
                    crys_3top_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: MeshShape { source: "meshes/crys_3top_mesh107.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3top_mesh107.mesh"
                castsShadows: false
                materials: [
                    crys_3top_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: MeshShape { source: "meshes/crys_3top_mesh109.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3top_mesh109.mesh"
                castsShadows: false
                materials: [
                    crys_3top_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: MeshShape { source: "meshes/crys_3top_mesh111.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3top_mesh111.mesh"
                castsShadows: false
                materials: [
                    crys_3top_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            shape: MeshShape { source: "meshes/crys_3top_mesh113.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3top_mesh113.mesh"
                castsShadows: false
                materials: [
                    crys_3top_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            shape: MeshShape { source: "meshes/crys_3top_mesh115.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3top_mesh115.mesh"
                castsShadows: false
                materials: [
                    crys_3top_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            shape: MeshShape { source: "meshes/crys_3top_mesh117.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3top_mesh117.mesh"
                castsShadows: false
                materials: [
                    crys_3top_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            shape: MeshShape { source: "meshes/tech_sup1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_sup1_mesh.mesh"
                castsShadows: false
                materials: [
                    tech_sup1_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            shape: MeshShape { source: "meshes/crys_3top_mesh123.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3top_mesh123.mesh"
                castsShadows: false
                materials: [
                    crys_3top_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/tech_sup1_mesh125.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_sup1_mesh125.mesh"
                castsShadows: false
                materials: [
                    tech_sup1_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: ConvexHullShape { source: "meshes/water3_mesh127.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water3_mesh127.mesh"
                castsShadows: false
                materials: [
                    model44_water3_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7wa_mesh129.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh129.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _46
            objectName: "_46"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7wa_mesh131.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh131.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _47
            objectName: "_47"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7wa_mesh133.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh133.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
            userData: world
            shape: ConvexHullShape { source: "meshes/_48_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_48_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _49
            objectName: "_49"
            userData: world
            position: Qt.vector3d(5.76, 2.16, -10.24)
            shape: MeshShape { source: "meshes/c4a1a_swmpwl_mesh137.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_swmpwl_mesh137.mesh"
                castsShadows: false
                materials: [
                    model49_c4a1a_swmpwl_material
                ]
            }
        }
        Body {
            id: _50
            objectName: "_50"
            userData: world
            position: Qt.vector3d(5.76, 2.16, -10.72)
            shape: MeshShape { source: "meshes/c4a1a_swmpwl_mesh139.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_swmpwl_mesh139.mesh"
                castsShadows: false
                materials: [
                    model50_c4a1a_swmpwl_material
                ]
            }
        }
        Body {
            id: _51
            objectName: "_51"
            userData: world
            position: Qt.vector3d(5.2, 2.16, -16.96)
            shape: MeshShape { source: "meshes/c4a1a_swmpwl_mesh141.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_swmpwl_mesh141.mesh"
                castsShadows: false
                materials: [
                    model51_c4a1a_swmpwl_material
                ]
            }
        }
        Body {
            id: _52
            objectName: "_52"
            userData: world
            position: Qt.vector3d(5.2, 2.16, -16.32)
            shape: MeshShape { source: "meshes/c4a1a_swmpwl_mesh143.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_swmpwl_mesh143.mesh"
                castsShadows: false
                materials: [
                    model52_c4a1a_swmpwl_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            position: Qt.vector3d(32.95, 2.08, 8.12)
            shape: MeshShape { source: "meshes/_53_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_53_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a2_shell1_material,
                    c4a2_shell1b_material,
                    pod1_material
                ]
            }
        }
        Body {
            id: _54
            objectName: "_54"
            userData: world
            shape: ConvexHullShape { source: "meshes/_54_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_54_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _55
            objectName: "_55"
            userData: world
            shape: ConvexHullShape { source: "meshes/_55_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_55_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            shape: ConvexHullShape { source: "meshes/_56_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_56_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            shape: ConvexHullShape { source: "meshes/_57_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_57_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _58
            objectName: "_58"
            userData: world
            shape: ConvexHullShape { source: "meshes/_58_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_58_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: ConvexHullShape { source: "meshes/_59_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_59_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _60
            objectName: "_60"
            userData: world
            shape: ConvexHullShape { source: "meshes/_60_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_60_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: MeshShape { source: "meshes/scrollxen1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/scrollxen1_mesh.mesh"
                castsShadows: false
                materials: [
                    model61_scrollxen1_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            shape: ConvexHullShape { source: "meshes/_62_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_62_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _63
            objectName: "_63"
            userData: world
            shape: MeshShape { source: "meshes/crys_3top_mesh171.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3top_mesh171.mesh"
                castsShadows: false
                materials: [
                    crys_3top_material
                ]
            }
        }
        Body {
            id: _64
            objectName: "_64"
            userData: world
            shape: MeshShape { source: "meshes/crys_3top_mesh173.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3top_mesh173.mesh"
                castsShadows: false
                materials: [
                    crys_3top_material
                ]
            }
        }
        Body {
            id: _65
            objectName: "_65"
            userData: world
            shape: MeshShape { source: "meshes/_65_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_65_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_swmpwl_material,
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            shape: MeshShape { source: "meshes/_66_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_66_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _67
            objectName: "_67"
            userData: world
            shape: ConvexHullShape { source: "meshes/_67_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_67_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: ConvexHullShape { source: "meshes/_68_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_68_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: ConvexHullShape { source: "meshes/_69_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_69_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            shape: ConvexHullShape { source: "meshes/_70_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_70_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            shape: ConvexHullShape { source: "meshes/_71_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_71_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            shape: ConvexHullShape { source: "meshes/_72_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_72_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            shape: ConvexHullShape { source: "meshes/_73_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_73_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            shape: ConvexHullShape { source: "meshes/_74_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_74_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _75
            objectName: "_75"
            userData: world
            shape: MeshShape { source: "meshes/crys_3top_mesh195.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3top_mesh195.mesh"
                castsShadows: false
                materials: [
                    crys_3top_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            shape: MeshShape { source: "meshes/crys_3top_mesh197.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3top_mesh197.mesh"
                castsShadows: false
                materials: [
                    crys_3top_material
                ]
            }
        }
        Body {
            id: _77
            objectName: "_77"
            userData: world
            shape: ConvexHullShape { source: "meshes/_77_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_77_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _78
            objectName: "_78"
            userData: world
            shape: ConvexHullShape { source: "meshes/_78_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_78_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _79
            objectName: "_79"
            userData: world
            shape: ConvexHullShape { source: "meshes/_79_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_79_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _80
            objectName: "_80"
            userData: world
            shape: ConvexHullShape { source: "meshes/_80_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_80_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _81
            objectName: "_81"
            userData: world
            shape: MeshShape { source: "meshes/xeno_gird2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_gird2_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_gird2_material
                ]
            }
        }
        Body {
            id: _82
            objectName: "_82"
            userData: world
            shape: MeshShape { source: "meshes/xeno_gird2_mesh209.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_gird2_mesh209.mesh"
                castsShadows: false
                materials: [
                    xeno_gird2_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
            userData: world
            shape: ConvexHullShape { source: "meshes/_83_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_83_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _84
            objectName: "_84"
            userData: world
            shape: ConvexHullShape { source: "meshes/_84_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_84_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _85
            objectName: "_85"
            userData: world
            shape: ConvexHullShape { source: "meshes/_85_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_85_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _86
            objectName: "_86"
            userData: world
            shape: MeshShape { source: "meshes/xeno_bn3_mesh217.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_bn3_mesh217.mesh"
                castsShadows: false
                materials: [
                    xeno_bn3_material
                ]
            }
        }
        Body {
            id: _87
            objectName: "_87"
            userData: world
            shape: ConvexHullShape { source: "meshes/_87_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_87_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            shape: ConvexHullShape { source: "meshes/_88_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_88_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _89
            objectName: "_89"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7wa_mesh223.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh223.mesh"
                castsShadows: false
                materials: [
                    model89_xeno_7wa_material
                ]
            }
        }
        Body {
            id: _90
            objectName: "_90"
            userData: world
            shape: ConvexHullShape { source: "meshes/_90_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_90_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _91
            objectName: "_91"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7wa_mesh227.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh227.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _92
            objectName: "_92"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7wa_mesh229.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh229.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _93
            objectName: "_93"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7wa_mesh231.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh231.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _94
            objectName: "_94"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7wa_mesh233.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh233.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _95
            objectName: "_95"
            userData: world
            shape: ConvexHullShape { source: "meshes/_95_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_95_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _96
            objectName: "_96"
            userData: world
            shape: ConvexHullShape { source: "meshes/_96_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_96_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _97
            objectName: "_97"
            userData: world
            shape: ConvexHullShape { source: "meshes/_97_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_97_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _98
            objectName: "_98"
            userData: world
            shape: MeshShape { source: "meshes/_98_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_98_mesh.mesh"
                castsShadows: false
                materials: [
                    model98_aaatrigger_material
                ]
            }
        }
        Body {
            id: _99
            objectName: "_99"
            userData: world
            shape: MeshShape { source: "meshes/_99_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_99_mesh.mesh"
                castsShadows: false
                materials: [
                    model99_aaatrigger_material
                ]
            }
        }
        Body {
            id: _100
            objectName: "_100"
            userData: world
            shape: MeshShape { source: "meshes/_100_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_100_mesh.mesh"
                castsShadows: false
                materials: [
                    model100_aaatrigger_material
                ]
            }
        }
        Body {
            id: _101
            objectName: "_101"
            userData: world
            shape: MeshShape { source: "meshes/_101_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_101_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _102
            objectName: "_102"
            userData: world
            shape: MeshShape { source: "meshes/_102_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_102_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
    }

    // Animations:
}
