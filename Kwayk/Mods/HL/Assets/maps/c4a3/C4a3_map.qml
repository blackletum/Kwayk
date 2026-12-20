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

    // Resources
    Texture {
        id: images_xeno_5w2a_png_texture
        objectName: "images/xeno_5w2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_5w2a.png"
    }
    Texture {
        id: images_water3_png_texture
        objectName: "images/water3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/water3.png"
    }
    Texture {
        id: images_xeno_16a_png_texture
        objectName: "images/xeno_16a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_16a.png"
    }
    Texture {
        id: images_biotech_1f2_png_texture
        objectName: "images/biotech_1f2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/biotech_1f2.png"
    }
    Texture {
        id: images_xeno_7wa_png_texture
        objectName: "images/xeno_7wa.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_7wa.png"
    }
    Texture {
        id: images_xeno_7w3_png_texture
        objectName: "images/xeno_7w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_7w3.png"
    }
    Texture {
        id: images_xeno_7w2_png_texture
        objectName: "images/xeno_7w2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_7w2.png"
    }
    Texture {
        id: images_xeno_7w1_png_texture
        objectName: "images/xeno_7w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_7w1.png"
    }
    Texture {
        id: images_xeno_6brd1_png_texture
        objectName: "images/xeno_6brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6brd1.png"
    }
    Texture {
        id: images_xeno_21_png_texture
        objectName: "images/xeno_21.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_21.png"
    }
    Texture {
        id: images_xeno_20d_png_texture
        objectName: "images/xeno_20d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_20d.png"
    }
    Texture {
        id: images_xeno_20a_png_texture
        objectName: "images/xeno_20a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_20a.png"
    }
    Texture {
        id: images_xeno_20_png_texture
        objectName: "images/xeno_20.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_20.png"
    }
    Texture {
        id: images_xeno_16e_png_texture
        objectName: "images/xeno_16e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_16e.png"
    }
    Texture {
        id: images_c4a1a_swmpwl_png_texture
        objectName: "images/c4a1a_swmpwl.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a1a_swmpwl.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images__fluid1a_png_texture
        objectName: "images/!fluid1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!fluid1a.png"
    }
    Texture {
        id: images__fluid1b_png_texture
        objectName: "images/!fluid1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!fluid1b.png"
    }
    Texture {
        id: images_c4a1a_swmpflr4_png_texture
        objectName: "images/c4a1a_swmpflr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a1a_swmpflr4.png"
    }
    Texture {
        id: images_c4a1a_sphinc1b_png_texture
        objectName: "images/c4a1a_sphinc1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a1a_sphinc1b.png"
    }
    Texture {
        id: images_c4a1a_sphinc1c_png_texture
        objectName: "images/c4a1a_sphinc1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a1a_sphinc1c.png"
    }
    Texture {
        id: images_c4a1a_swmpflr_png_texture
        objectName: "images/c4a1a_swmpflr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a1a_swmpflr.png"
    }
    Texture {
        id: images_c4a1a_swmpflr3_png_texture
        objectName: "images/c4a1a_swmpflr3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a1a_swmpflr3.png"
    }
    Texture {
        id: images_crys_3b_png_texture
        objectName: "images/crys_3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crys_3b.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    WaterMaterial {
        id: _fluid1a_material
        objectName: "!fluid1a"
        colorMap: images__fluid1a_png_texture
        waterColor: "#321c19"
    }
    WaterMaterial {
        id: model26_water3_material
        objectName: "water3"
        colorMap: images_water3_png_texture
        waterColor: "#97c3c2"
        cullMode: Material.NoCulling
    }
    WaterMaterial {
        id: model56_water3_material
        objectName: "water3"
        colorMap: images_water3_png_texture
        waterColor: "#97c3c2"
        cullMode: Material.NoCulling
    }
    WaterMaterial {
        id: model84_water3_material
        objectName: "water3"
        colorMap: images_water3_png_texture
        waterColor: "#97c3c2"
        cullMode: Material.NoCulling
    }
    BrushMaterial {
        id: xeno_16a_material
        objectName: "xeno_16a"
        frameMaps: [{ colorMap: images_xeno_16a_png_texture }]
    }
    BrushMaterial {
        id: crys_3b_material
        objectName: "crys_3b"
        frameMaps: [{ colorMap: images_crys_3b_png_texture }]
    }
    BrushMaterial {
        id: crys_3b_88_material
        objectName: "crys_3b"
        frameMaps: [{ colorMap: images_crys_3b_png_texture }]
    }
    BrushMaterial {
        id: crys_3b_90_material
        objectName: "crys_3b"
        frameMaps: [{ colorMap: images_crys_3b_png_texture }]
    }
    BrushMaterial {
        id: xeno_16e_material
        objectName: "xeno_16e"
        frameMaps: [{ colorMap: images_xeno_16e_png_texture }]
    }
    BrushMaterial {
        id: xeno_7w3_material
        objectName: "xeno_7w3"
        frameMaps: [{ colorMap: images_xeno_7w3_png_texture }]
    }
    BrushMaterial {
        id: xeno_7w2_material
        objectName: "xeno_7w2"
        frameMaps: [{ colorMap: images_xeno_7w2_png_texture }]
    }
    BrushMaterial {
        id: xeno_7w1_material
        objectName: "xeno_7w1"
        frameMaps: [{ colorMap: images_xeno_7w1_png_texture }]
    }
    BrushMaterial {
        id: xeno_6brd1_material
        objectName: "xeno_6brd1"
        frameMaps: [{ colorMap: images_xeno_6brd1_png_texture }]
    }
    BrushMaterial {
        id: xeno_5w2a_material
        objectName: "xeno_5w2a"
        frameMaps: [{ colorMap: images_xeno_5w2a_png_texture }]
    }
    BrushMaterial {
        id: xeno_21_material
        objectName: "xeno_21"
        frameMaps: [{ colorMap: images_xeno_21_png_texture }]
    }
    BrushMaterial {
        id: xeno_20d_material
        objectName: "xeno_20d"
        frameMaps: [{ colorMap: images_xeno_20d_png_texture }]
    }
    BrushMaterial {
        id: xeno_20a_material
        objectName: "xeno_20a"
        frameMaps: [{ colorMap: images_xeno_20a_png_texture }]
    }
    BrushMaterial {
        id: xeno_20_material
        objectName: "xeno_20"
        frameMaps: [{ colorMap: images_xeno_20_png_texture }]
    }
    BrushMaterial {
        id: xeno_7wa_material
        objectName: "xeno_7wa"
        frameMaps: [{ colorMap: images_xeno_7wa_png_texture }]
    }
    BrushMaterial {
        id: c4a1a_swmpwl_material
        objectName: "c4a1a_swmpwl"
        frameMaps: [{ colorMap: images_c4a1a_swmpwl_png_texture }]
    }
    BrushMaterial {
        id: c4a1a_swmpflr4_material
        objectName: "c4a1a_swmpflr4"
        frameMaps: [{ colorMap: images_c4a1a_swmpflr4_png_texture }]
    }
    BrushMaterial {
        id: c4a1a_swmpflr3_material
        objectName: "c4a1a_swmpflr3"
        frameMaps: [{ colorMap: images_c4a1a_swmpflr3_png_texture }]
    }
    BrushMaterial {
        id: c4a1a_swmpflr_material
        objectName: "c4a1a_swmpflr"
        frameMaps: [{ colorMap: images_c4a1a_swmpflr_png_texture }]
    }
    BrushMaterial {
        id: c4a1a_sphinc1c_material
        objectName: "c4a1a_sphinc1c"
        frameMaps: [{ colorMap: images_c4a1a_sphinc1c_png_texture }]
    }
    BrushMaterial {
        id: c4a1a_sphinc1b_material
        objectName: "c4a1a_sphinc1b"
        frameMaps: [{ colorMap: images_c4a1a_sphinc1b_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    WaterMaterial {
        id: _fluid1b_material
        objectName: "!fluid1b"
        colorMap: images__fluid1b_png_texture
        waterColor: "#271b0a"
    }
    BrushMaterial {
        id: biotech_1f2_material
        objectName: "biotech_1f2"
        frameMaps: [{ colorMap: images_biotech_1f2_png_texture }]
    }
    BrushMaterial {
        id: water3_material
        objectName: "water3"
        frameMaps: [{ colorMap: images_water3_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c4a3
        objectName: "c4a3"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c4a3_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c4a32
                castsShadows: false
                objectName: "c4a3"
                source: "meshes/c4a3_mesh.mesh"
                materials: [
                    _fluid1a_material,
                    _fluid1b_material,
                    black_material,
                    c4a1a_sphinc1b_material,
                    c4a1a_sphinc1c_material,
                    c4a1a_swmpflr_material,
                    c4a1a_swmpflr3_material,
                    c4a1a_swmpflr4_material,
                    c4a1a_swmpwl_material,
                    xeno_16e_material,
                    xeno_20_material,
                    xeno_20a_material,
                    xeno_20d_material,
                    xeno_21_material,
                    xeno_5w2a_material,
                    xeno_6brd1_material,
                    xeno_7w1_material,
                    xeno_7w2_material,
                    xeno_7w3_material,
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: ConvexHullShape { source: "meshes/_fluid1a_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_fluid1a_mesh.mesh"
                castsShadows: false
                materials: [
                    _fluid1a_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: ConvexHullShape { source: "meshes/_2_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_2_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/xeno_20a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_20a_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_20a_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/xeno_5w2a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_5w2a_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_5w2a_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/xeno_5w2a_mesh55.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_5w2a_mesh55.mesh"
                castsShadows: false
                materials: [
                    xeno_5w2a_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/xeno_5w2a_mesh57.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_5w2a_mesh57.mesh"
                castsShadows: false
                materials: [
                    xeno_5w2a_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/_7_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_7_mesh.mesh"
                castsShadows: false
                materials: [
                    black_material,
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: ConvexHullShape { source: "meshes/biotech_1f2_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/biotech_1f2_mesh.mesh"
                castsShadows: false
                materials: [
                    biotech_1f2_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: ConvexHullShape { source: "meshes/biotech_1f2_mesh65.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/biotech_1f2_mesh65.mesh"
                castsShadows: false
                materials: [
                    biotech_1f2_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: ConvexHullShape { source: "meshes/_10_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_10_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: ConvexHullShape { source: "meshes/_11_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_11_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/c4a1a_sphinc1c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_sphinc1c_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1c_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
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
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/c4a1a_swmpwl_mesh77.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_swmpwl_mesh77.mesh"
                castsShadows: false
                materials: [
                    c4a1a_swmpwl_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/c4a1a_swmpwl_mesh79.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_swmpwl_mesh79.mesh"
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
            shape: ConvexHullShape { source: "meshes/_17_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_17_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: ConvexHullShape { source: "meshes/_18_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_18_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/c4a1a_sphinc1b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_sphinc1b_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1b_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: ConvexHullShape { source: "meshes/_20_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_20_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/c4a1a_sphinc1b_mesh91.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_sphinc1b_mesh91.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1b_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: ConvexHullShape { source: "meshes/_23_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_23_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: ConvexHullShape { source: "meshes/_24_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_24_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/c4a1a_sphinc1b_mesh97.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_sphinc1b_mesh97.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1b_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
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
                    model26_water3_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            shape: ConvexHullShape { source: "meshes/_27_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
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
            shape: ConvexHullShape { source: "meshes/_28_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_28_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/c4a1a_sphinc1b_mesh109.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_sphinc1b_mesh109.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1b_material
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
            shape: ConvexHullShape { source: "meshes/_32_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_32_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: ConvexHullShape { source: "meshes/_33_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_33_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: ConvexHullShape { source: "meshes/_34_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_34_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: MeshShape { source: "meshes/xeno_16a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_16a_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_16a_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: ConvexHullShape { source: "meshes/_36_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_36_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: ConvexHullShape { source: "meshes/_37_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_37_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            shape: ConvexHullShape { source: "meshes/_38_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_38_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            shape: ConvexHullShape { source: "meshes/_39_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_39_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            shape: ConvexHullShape { source: "meshes/_40_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_40_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            shape: ConvexHullShape { source: "meshes/_41_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_41_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            shape: ConvexHullShape { source: "meshes/_42_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_42_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: ConvexHullShape { source: "meshes/_43_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_43_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: ConvexHullShape { source: "meshes/_44_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_44_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            shape: ConvexHullShape { source: "meshes/_45_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_45_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _46
            objectName: "_46"
            userData: world
            shape: ConvexHullShape { source: "meshes/_46_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_46_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _47
            objectName: "_47"
            userData: world
            shape: ConvexHullShape { source: "meshes/_47_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_47_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: ConvexHullShape { source: "meshes/_49_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_49_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _50
            objectName: "_50"
            userData: world
            shape: ConvexHullShape { source: "meshes/biotech_1f2_mesh151.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/biotech_1f2_mesh151.mesh"
                castsShadows: false
                materials: [
                    biotech_1f2_material
                ]
            }
        }
        Body {
            id: _51
            objectName: "_51"
            userData: world
            shape: ConvexHullShape { source: "meshes/biotech_1f2_mesh153.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/biotech_1f2_mesh153.mesh"
                castsShadows: false
                materials: [
                    biotech_1f2_material
                ]
            }
        }
        Body {
            id: _52
            objectName: "_52"
            userData: world
            shape: ConvexHullShape { source: "meshes/_52_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_52_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            shape: ConvexHullShape { source: "meshes/_53_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_53_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _54
            objectName: "_54"
            userData: world
            shape: MeshShape { source: "meshes/_54_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_54_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1b_material,
                    c4a1a_swmpflr3_material,
                    xeno_16e_material
                ]
            }
        }
        Body {
            id: _55
            objectName: "_55"
            userData: world
            shape: MeshShape { source: "meshes/_55_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_55_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1b_material,
                    xeno_16e_material,
                    xeno_20_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            shape: ConvexHullShape { source: "meshes/water3_mesh163.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water3_mesh163.mesh"
                castsShadows: false
                materials: [
                    model56_water3_material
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
            shape: MeshShape { source: "meshes/c4a1a_sphinc1b_mesh167.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_sphinc1b_mesh167.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1b_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: MeshShape { source: "meshes/xeno_16e_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_16e_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_16e_material
                ]
            }
        }
        Body {
            id: _60
            objectName: "_60"
            userData: world
            shape: ConvexHullShape { source: "meshes/biotech_1f2_mesh171.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/biotech_1f2_mesh171.mesh"
                castsShadows: false
                materials: [
                    biotech_1f2_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: ConvexHullShape { source: "meshes/xeno_16e_mesh173.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/xeno_16e_mesh173.mesh"
                castsShadows: false
                materials: [
                    xeno_16e_material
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
            shape: ConvexHullShape { source: "meshes/_63_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_63_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _64
            objectName: "_64"
            userData: world
            shape: MeshShape { source: "meshes/_64_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_64_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material,
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _65
            objectName: "_65"
            userData: world
            shape: MeshShape { source: "meshes/xeno_20_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_20_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_20_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _67
            objectName: "_67"
            userData: world
            shape: MeshShape { source: "meshes/_67_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_67_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_7w2_material,
                    xeno_7w3_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: MeshShape { source: "meshes/xeno_16e_mesh187.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_16e_mesh187.mesh"
                castsShadows: false
                materials: [
                    xeno_16e_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: MeshShape { source: "meshes/xeno_16e_mesh189.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_16e_mesh189.mesh"
                castsShadows: false
                materials: [
                    xeno_16e_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            shape: MeshShape { source: "meshes/xeno_16e_mesh191.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_16e_mesh191.mesh"
                castsShadows: false
                materials: [
                    xeno_16e_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            shape: MeshShape { source: "meshes/xeno_20a_mesh193.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_20a_mesh193.mesh"
                castsShadows: false
                materials: [
                    xeno_20a_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            shape: MeshShape { source: "meshes/xeno_20a_mesh195.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_20a_mesh195.mesh"
                castsShadows: false
                materials: [
                    xeno_20a_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            shape: MeshShape { source: "meshes/xeno_20a_mesh197.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_20a_mesh197.mesh"
                castsShadows: false
                materials: [
                    xeno_20a_material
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
            shape: ConvexHullShape { source: "meshes/_75_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_75_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            shape: MeshShape { source: "meshes/c4a1a_sphinc1b_mesh203.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_sphinc1b_mesh203.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1b_material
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
            shape: MeshShape { source: "meshes/_81_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_81_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_20_material,
                    xeno_20a_material
                ]
            }
        }
        Body {
            id: _82
            objectName: "_82"
            userData: world
            shape: ConvexHullShape { source: "meshes/_82_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_82_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
            userData: world
            shape: MeshShape { source: "meshes/_83_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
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
            shape: ConvexHullShape { source: "meshes/water3_mesh219.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water3_mesh219.mesh"
                castsShadows: false
                materials: [
                    model84_water3_material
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
            shape: MeshShape { source: "meshes/c4a1a_sphinc1b_mesh223.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_sphinc1b_mesh223.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1b_material
                ]
            }
        }
        Body {
            id: _87
            objectName: "_87"
            userData: world
            shape: MeshShape { source: "meshes/crys_3b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3b_mesh.mesh"
                castsShadows: false
                materials: [
                    crys_3b_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            shape: MeshShape { source: "meshes/crys_3b_mesh229.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3b_mesh229.mesh"
                castsShadows: false
                materials: [
                    crys_3b_88_material
                ]
            }
        }
        Body {
            id: _89
            objectName: "_89"
            userData: world
            shape: MeshShape { source: "meshes/xeno_16e_mesh231.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_16e_mesh231.mesh"
                castsShadows: false
                materials: [
                    xeno_16e_material
                ]
            }
        }
        Body {
            id: _90
            objectName: "_90"
            userData: world
            shape: MeshShape { source: "meshes/crys_3b_mesh233.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_3b_mesh233.mesh"
                castsShadows: false
                materials: [
                    crys_3b_90_material
                ]
            }
        }
        Body {
            id: _91
            objectName: "_91"
            userData: world
            shape: MeshShape { source: "meshes/xeno_16e_mesh235.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_16e_mesh235.mesh"
                castsShadows: false
                materials: [
                    xeno_16e_material
                ]
            }
        }
        Body {
            id: _92
            objectName: "_92"
            userData: world
            shape: MeshShape { source: "meshes/xeno_16e_mesh237.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_16e_mesh237.mesh"
                castsShadows: false
                materials: [
                    xeno_16e_material
                ]
            }
        }
        Body {
            id: _93
            objectName: "_93"
            userData: world
            shape: MeshShape { source: "meshes/_93_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_93_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _94
            objectName: "_94"
            userData: world
            shape: MeshShape { source: "meshes/_94_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_94_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _95
            objectName: "_95"
            userData: world
            shape: MeshShape { source: "meshes/_95_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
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
            shape: ConvexHullShape { source: "meshes/_98_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_98_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _99
            objectName: "_99"
            userData: world
            shape: ConvexHullShape { source: "meshes/_99_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_99_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _101
            objectName: "_101"
            userData: world
            shape: MeshShape { source: "meshes/c4a1a_sphinc1c_mesh255.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_sphinc1c_mesh255.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1c_material
                ]
            }
        }
    }

    // Animations:
}
