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
    // Resources
    Texture {
        id: images__fluid1a_png_texture
        objectName: "images/!fluid1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!fluid1a.png"
    }
    Texture {
        id: images__xeno_16_png_texture
        objectName: "images/_xeno_16.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_xeno_16.png"
    }
    Texture {
        id: images__xeno_6_png_texture
        objectName: "images/_xeno_6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_xeno_6.png"
    }
    Texture {
        id: images_xeno_6abrd1_png_texture
        objectName: "images/xeno_6abrd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6abrd1.png"
    }
    Texture {
        id: images_xeno_bn1_png_texture
        objectName: "images/xeno_bn1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_bn1.png"
    }
    Texture {
        id: images_xeno_2w1_png_texture
        objectName: "images/xeno_2w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_2w1.png"
    }
    Texture {
        id: images_xeno_muc1a_png_texture
        objectName: "images/xeno_muc1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_muc1a.png"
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
        id: images_xeno_4c1c_png_texture
        objectName: "images/xeno_4c1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_4c1c.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_xeno_6w1_png_texture
        objectName: "images/xeno_6w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6w1.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images_water3_png_texture
        objectName: "images/water3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/water3.png"
    }
    Texture {
        id: images_xeno_6flr2_png_texture
        objectName: "images/xeno_6flr2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6flr2.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model7_xeno_7w1_material
        objectName: "xeno_7w1"
        frameMaps: [{ colorMap: images_xeno_7w1_png_texture }]
    }
    BrushMaterial {
        id: model8_xeno_7w1_material
        objectName: "xeno_7w1"
        frameMaps: [{ colorMap: images_xeno_7w1_png_texture }]
    }
    BrushMaterial {
        id: model9_xeno_7w1_material
        objectName: "xeno_7w1"
        frameMaps: [{ colorMap: images_xeno_7w1_png_texture }]
    }
    BrushMaterial {
        id: model10_xeno_7w1_material
        objectName: "xeno_7w1"
        frameMaps: [{ colorMap: images_xeno_7w1_png_texture }]
    }
    BrushMaterial {
        id: model11__xeno_16_material
        objectName: "_xeno_16"
        frameMaps: [{ colorMap: images__xeno_16_png_texture }]
    }
    BrushMaterial {
        id: model17__xeno_16_material
        objectName: "_xeno_16"
        frameMaps: [{ colorMap: images__xeno_16_png_texture }]
    }
    BrushMaterial {
        id: model22_xeno_muc1a_material
        objectName: "xeno_muc1a"
        frameMaps: [{ colorMap: images_xeno_muc1a_png_texture }]
    }
    BrushMaterial {
        id: model41_xeno_muc1a_material
        objectName: "xeno_muc1a"
        frameMaps: [{ colorMap: images_xeno_muc1a_png_texture }]
    }
    BrushMaterial {
        id: model50_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model55_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model65_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model66_xeno_4c1c_material
        objectName: "xeno_4c1c"
        frameMaps: [{ colorMap: images_xeno_4c1c_png_texture }]
    }
    BrushMaterial {
        id: model67_xeno_4c1c_material
        objectName: "xeno_4c1c"
        frameMaps: [{ colorMap: images_xeno_4c1c_png_texture }]
    }
    BrushMaterial {
        id: model68_xeno_4c1c_material
        objectName: "xeno_4c1c"
        frameMaps: [{ colorMap: images_xeno_4c1c_png_texture }]
    }
    BrushMaterial {
        id: model69__xeno_6_material
        objectName: "_xeno_6"
        frameMaps: [{ colorMap: images__xeno_6_png_texture }]
    }
    BrushMaterial {
        id: model70_xeno_4c1c_material
        objectName: "xeno_4c1c"
        frameMaps: [{ colorMap: images_xeno_4c1c_png_texture }]
    }
    BrushMaterial {
        id: model71_xeno_4c1c_material
        objectName: "xeno_4c1c"
        frameMaps: [{ colorMap: images_xeno_4c1c_png_texture }]
    }
    BrushMaterial {
        id: model72_xeno_4c1c_material
        objectName: "xeno_4c1c"
        frameMaps: [{ colorMap: images_xeno_4c1c_png_texture }]
    }
    BrushMaterial {
        id: model74_xeno_4c1c_material
        objectName: "xeno_4c1c"
        frameMaps: [{ colorMap: images_xeno_4c1c_png_texture }]
    }
    BrushMaterial {
        id: model77_xeno_6abrd1_material
        objectName: "xeno_6abrd1"
        frameMaps: [{ colorMap: images_xeno_6abrd1_png_texture }]
    }
    BrushMaterial {
        id: model78_xeno_6abrd1_material
        objectName: "xeno_6abrd1"
        frameMaps: [{ colorMap: images_xeno_6abrd1_png_texture }]
    }
    BrushMaterial {
        id: model79_xeno_6abrd1_material
        objectName: "xeno_6abrd1"
        frameMaps: [{ colorMap: images_xeno_6abrd1_png_texture }]
    }
    BrushMaterial {
        id: model80_xeno_6abrd1_material
        objectName: "xeno_6abrd1"
        frameMaps: [{ colorMap: images_xeno_6abrd1_png_texture }]
    }
    BrushMaterial {
        id: model91_xeno_7w1_material
        objectName: "xeno_7w1"
        frameMaps: [{ colorMap: images_xeno_7w1_png_texture }]
    }
    BrushMaterial {
        id: model92_xeno_7w1_material
        objectName: "xeno_7w1"
        frameMaps: [{ colorMap: images_xeno_7w1_png_texture }]
    }
    WaterMaterial {
        id: model93_water3_material
        objectName: "water3"
        colorMap: images_water3_png_texture
        waterColor: "#97c3c2"
        cullMode: Material.NoCulling
    }
    BrushMaterial {
        id: xeno_bn1_material
        objectName: "xeno_bn1"
        frameMaps: [{ colorMap: images_xeno_bn1_png_texture }]
    }
    WaterMaterial {
        id: _fluid1a_material
        objectName: "!fluid1a"
        colorMap: images__fluid1a_png_texture
        waterColor: "#321c19"
    }
    BrushMaterial {
        id: water3_material
        objectName: "water3"
        frameMaps: [{ colorMap: images_water3_png_texture }]
    }
    BrushMaterial {
        id: xeno_6abrd1_material
        objectName: "xeno_6abrd1"
        frameMaps: [{ colorMap: images_xeno_6abrd1_png_texture }]
    }
    BrushMaterial {
        id: _xeno_6_material
        objectName: "_xeno_6"
        frameMaps: [{ colorMap: images__xeno_6_png_texture }]
    }
    BrushMaterial {
        id: xeno_2w1_material
        objectName: "xeno_2w1"
        frameMaps: [{ colorMap: images_xeno_2w1_png_texture }]
    }
    BrushMaterial {
        id: _xeno_16_material
        objectName: "_xeno_16"
        frameMaps: [{ colorMap: images__xeno_16_png_texture }]
    }
    BrushMaterial {
        id: xeno_muc1a_material
        objectName: "xeno_muc1a"
        frameMaps: [{ colorMap: images_xeno_muc1a_png_texture }]
    }
    BrushMaterial {
        id: xeno_7wa_material
        objectName: "xeno_7wa"
        frameMaps: [{ colorMap: images_xeno_7wa_png_texture }]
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
        id: xeno_6w1_material
        objectName: "xeno_6w1"
        frameMaps: [{ colorMap: images_xeno_6w1_png_texture }]
    }
    BrushMaterial {
        id: xeno_6flr2_material
        objectName: "xeno_6flr2"
        frameMaps: [{ colorMap: images_xeno_6flr2_png_texture }]
    }
    BrushMaterial {
        id: xeno_4c1c_material
        objectName: "xeno_4c1c"
        frameMaps: [{ colorMap: images_xeno_4c1c_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c4a1
        objectName: "c4a1"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c4a1_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c4a12
                castsShadows: false
                objectName: "c4a1"
                source: "meshes/c4a1_mesh.mesh"
                materials: [
                    _fluid1a_material,
                    black_material,
                    sky_material,
                    xeno_4c1c_material,
                    xeno_6flr2_material,
                    xeno_6w1_material,
                    xeno_7w1_material,
                    xeno_7w2_material,
                    xeno_7w3_material,
                    xeno_7wa_material,
                    xeno_muc1a_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            position: Qt.vector3d(-5.92, 6.96, 9.04)
            shape: MeshShape { source: "meshes/_1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_1_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_2w1_material,
                    xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            position: Qt.vector3d(-1.6, 14.96, -3.04)
            shape: MeshShape { source: "meshes/_2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_2_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_2w1_material,
                    xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            position: Qt.vector3d(-5.92, 8.16, 9.04)
            shape: MeshShape { source: "meshes/_3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_3_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_2w1_material,
                    xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            position: Qt.vector3d(4.64, 10.4, 2.72)
            shape: MeshShape { source: "meshes/_4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_4_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_2w1_material,
                    xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            position: Qt.vector3d(-1.6, 12.48, -3.04)
            shape: MeshShape { source: "meshes/_5_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_5_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_2w1_material,
                    xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            position: Qt.vector3d(4.56, 13.28, 2.64)
            shape: MeshShape { source: "meshes/_6_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_6_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_2w1_material,
                    xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            position: Qt.vector3d(-14.64, 8.24, 11.36)
            shape: MeshShape { source: "meshes/xeno_7w1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh.mesh"
                castsShadows: false
                materials: [
                    model7_xeno_7w1_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            position: Qt.vector3d(-14.64, 8.24, 11.36)
            shape: MeshShape { source: "meshes/xeno_7w1_mesh43.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh43.mesh"
                castsShadows: false
                materials: [
                    model8_xeno_7w1_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            position: Qt.vector3d(-16.02, 8.24, 11.34)
            shape: MeshShape { source: "meshes/xeno_7w1_mesh45.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh45.mesh"
                castsShadows: false
                materials: [
                    model9_xeno_7w1_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            position: Qt.vector3d(-16.02, 8.24, 11.34)
            shape: MeshShape { source: "meshes/xeno_7w1_mesh47.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh47.mesh"
                castsShadows: false
                materials: [
                    model10_xeno_7w1_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/_xeno_16_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_xeno_16_mesh.mesh"
                castsShadows: false
                materials: [
                    model11__xeno_16_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/xeno_6w1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_6w1_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_6w1_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/xeno_6w1_mesh55.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_6w1_mesh55.mesh"
                castsShadows: false
                materials: [
                    xeno_6w1_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/xeno_6w1_mesh57.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_6w1_mesh57.mesh"
                castsShadows: false
                materials: [
                    xeno_6w1_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/xeno_6w1_mesh59.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_6w1_mesh59.mesh"
                castsShadows: false
                materials: [
                    xeno_6w1_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: ConvexHullShape { source: "meshes/_16_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_16_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: MeshShape { source: "meshes/_xeno_16_mesh65.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_xeno_16_mesh65.mesh"
                castsShadows: false
                materials: [
                    model17__xeno_16_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: MeshShape { source: "meshes/_18_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_18_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_6flr2_material,
                    xeno_muc1a_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/_19_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_19_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_6flr2_material,
                    xeno_muc1a_material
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
            shape: MeshShape { source: "meshes/xeno_muc1a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_muc1a_mesh.mesh"
                castsShadows: false
                materials: [
                    model22_xeno_muc1a_material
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
            shape: MeshShape { source: "meshes/xeno_7w1_mesh79.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh79.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh81.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh81.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh83.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh83.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh85.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh85.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh87.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh87.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh89.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh89.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh91.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh91.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh93.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh93.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh95.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh95.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh97.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh97.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh99.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh99.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh101.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh101.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh103.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh103.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh105.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh105.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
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
            shape: ConvexHullShape { source: "meshes/xeno_muc1a_mesh109.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/xeno_muc1a_mesh109.mesh"
                castsShadows: false
                materials: [
                    xeno_muc1a_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh111.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh111.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            shape: MeshShape { source: "meshes/xeno_muc1a_mesh113.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_muc1a_mesh113.mesh"
                castsShadows: false
                materials: [
                    model41_xeno_muc1a_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            shape: MeshShape { source: "meshes/_42_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_42_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_2w1_material,
                    xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/_43_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_43_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_2w1_material,
                    xeno_4c1c_material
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
            position: Qt.vector3d(-3.76, -0.71, 2.06)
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
            id: _47
            objectName: "_47"
            userData: world
            position: Qt.vector3d(-3.76, -0.71, 2.1)
            shape: MeshShape { source: "meshes/xeno_7wa_mesh125.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh125.mesh"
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
            position: Qt.vector3d(-3.73, -0.71, 2.08)
            shape: MeshShape { source: "meshes/xeno_7wa_mesh127.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh127.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _49
            objectName: "_49"
            userData: world
            position: Qt.vector3d(-3.79, -0.71, 2.08)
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
            id: _50
            objectName: "_50"
            userData: world
            shape: MeshShape { source: "meshes/_50_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_50_mesh.mesh"
                castsShadows: false
                materials: [
                    model50_aaatrigger_material
                ]
            }
        }
        Body {
            id: _51
            objectName: "_51"
            userData: world
            position: Qt.vector3d(-3.6, -0.07, 7.3)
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
            id: _52
            objectName: "_52"
            userData: world
            position: Qt.vector3d(-3.6, -0.07, 7.26)
            shape: MeshShape { source: "meshes/xeno_7wa_mesh135.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh135.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            position: Qt.vector3d(-3.57, -0.07, 7.28)
            shape: MeshShape { source: "meshes/xeno_7wa_mesh137.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh137.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _54
            objectName: "_54"
            userData: world
            position: Qt.vector3d(-3.63, -0.07, 7.28)
            shape: MeshShape { source: "meshes/xeno_7wa_mesh139.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh139.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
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
                    model55_aaatrigger_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            position: Qt.vector3d(21.78, 3.89, 8.9)
            shape: MeshShape { source: "meshes/xeno_bn1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_bn1_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_bn1_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            position: Qt.vector3d(21.78, 3.89, 8.9)
            shape: MeshShape { source: "meshes/xeno_bn1_mesh147.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_bn1_mesh147.mesh"
                castsShadows: false
                materials: [
                    xeno_bn1_material
                ]
            }
        }
        Body {
            id: _58
            objectName: "_58"
            userData: world
            position: Qt.vector3d(21.78, 3.89, 8.9)
            shape: MeshShape { source: "meshes/xeno_bn1_mesh149.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_bn1_mesh149.mesh"
                castsShadows: false
                materials: [
                    xeno_bn1_material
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
            position: Qt.vector3d(0.48, 0.33, 6.02)
            shape: MeshShape { source: "meshes/xeno_7wa_mesh155.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh155.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            position: Qt.vector3d(0.48, 0.33, 5.98)
            shape: MeshShape { source: "meshes/xeno_7wa_mesh157.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh157.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _63
            objectName: "_63"
            userData: world
            position: Qt.vector3d(0.45, 0.33, 6)
            shape: MeshShape { source: "meshes/xeno_7wa_mesh159.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh159.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _64
            objectName: "_64"
            userData: world
            position: Qt.vector3d(0.51, 0.33, 6)
            shape: MeshShape { source: "meshes/xeno_7wa_mesh161.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh161.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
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
                    model65_aaatrigger_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            position: Qt.vector3d(-3.56, -0.6, 1.72)
            shape: MeshShape { source: "meshes/xeno_4c1c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_4c1c_mesh.mesh"
                castsShadows: false
                materials: [
                    model66_xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _67
            objectName: "_67"
            userData: world
            position: Qt.vector3d(-3.16, 0.46, 7.24)
            shape: MeshShape { source: "meshes/xeno_4c1c_mesh167.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_4c1c_mesh167.mesh"
                castsShadows: false
                materials: [
                    model67_xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            position: Qt.vector3d(0.12, 0.38, 6.76)
            shape: MeshShape { source: "meshes/xeno_4c1c_mesh169.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_4c1c_mesh169.mesh"
                castsShadows: false
                materials: [
                    model68_xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: MeshShape { source: "meshes/_xeno_6_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_xeno_6_mesh.mesh"
                castsShadows: false
                materials: [
                    model69__xeno_6_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            position: Qt.vector3d(0.12, 0.38, 6.68)
            shape: MeshShape { source: "meshes/xeno_4c1c_mesh175.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_4c1c_mesh175.mesh"
                castsShadows: false
                materials: [
                    model70_xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            position: Qt.vector3d(-3.16, 0.46, 7.16)
            shape: MeshShape { source: "meshes/xeno_4c1c_mesh177.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_4c1c_mesh177.mesh"
                castsShadows: false
                materials: [
                    model71_xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            position: Qt.vector3d(-3.56, -0.6, 1.64)
            shape: MeshShape { source: "meshes/xeno_4c1c_mesh179.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_4c1c_mesh179.mesh"
                castsShadows: false
                materials: [
                    model72_xeno_4c1c_material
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
            position: Qt.vector3d(-1.64, 0.46, 2.92)
            shape: MeshShape { source: "meshes/xeno_4c1c_mesh183.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_4c1c_mesh183.mesh"
                castsShadows: false
                materials: [
                    model74_xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _75
            objectName: "_75"
            userData: world
            shape: MeshShape { source: "meshes/xeno_6flr2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_6flr2_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_6flr2_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            shape: MeshShape { source: "meshes/_76_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_76_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _77
            objectName: "_77"
            userData: world
            position: Qt.vector3d(1.72, 0.07, 10.54)
            shape: MeshShape { source: "meshes/xeno_6abrd1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_6abrd1_mesh.mesh"
                castsShadows: false
                materials: [
                    model77_xeno_6abrd1_material
                ]
            }
        }
        Body {
            id: _78
            objectName: "_78"
            userData: world
            position: Qt.vector3d(7.04, -0.25, 1.44)
            shape: MeshShape { source: "meshes/xeno_6abrd1_mesh193.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_6abrd1_mesh193.mesh"
                castsShadows: false
                materials: [
                    model78_xeno_6abrd1_material
                ]
            }
        }
        Body {
            id: _79
            objectName: "_79"
            userData: world
            position: Qt.vector3d(0.1, 0.03, -5.86)
            shape: MeshShape { source: "meshes/xeno_6abrd1_mesh195.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_6abrd1_mesh195.mesh"
                castsShadows: false
                materials: [
                    model79_xeno_6abrd1_material
                ]
            }
        }
        Body {
            id: _80
            objectName: "_80"
            userData: world
            position: Qt.vector3d(-7.12, -0.41, -2.64)
            shape: MeshShape { source: "meshes/xeno_6abrd1_mesh197.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_6abrd1_mesh197.mesh"
                castsShadows: false
                materials: [
                    model80_xeno_6abrd1_material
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
                    xeno_6abrd1_material,
                    xeno_6flr2_material
                ]
            }
        }
        Body {
            id: _82
            objectName: "_82"
            userData: world
            shape: MeshShape { source: "meshes/_82_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_82_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_6abrd1_material,
                    xeno_6flr2_material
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
                    xeno_6abrd1_material,
                    xeno_6flr2_material
                ]
            }
        }
        Body {
            id: _84
            objectName: "_84"
            userData: world
            shape: MeshShape { source: "meshes/_84_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_84_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_6abrd1_material,
                    xeno_6flr2_material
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
            shape: ConvexHullShape { source: "meshes/_86_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_86_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: ConvexHullShape { source: "meshes/_89_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_89_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            position: Qt.vector3d(-11.28, 8.24, 11.36)
            shape: MeshShape { source: "meshes/xeno_7w1_mesh219.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh219.mesh"
                castsShadows: false
                materials: [
                    model91_xeno_7w1_material
                ]
            }
        }
        Body {
            id: _92
            objectName: "_92"
            userData: world
            position: Qt.vector3d(-12.88, 8.24, 11.36)
            shape: MeshShape { source: "meshes/xeno_7w1_mesh221.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh221.mesh"
                castsShadows: false
                materials: [
                    model92_xeno_7w1_material
                ]
            }
        }
        Body {
            id: _93
            objectName: "_93"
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
                    model93_water3_material
                ]
            }
        }
        Body {
            id: _94
            objectName: "_94"
            userData: world
            shape: ConvexHullShape { source: "meshes/_94_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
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
            shape: ConvexHullShape { source: "meshes/xeno_muc1a_mesh229.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/xeno_muc1a_mesh229.mesh"
                castsShadows: false
                materials: [
                    xeno_muc1a_material
                ]
            }
        }
        Body {
            id: _96
            objectName: "_96"
            userData: world
            shape: ConvexHullShape { source: "meshes/xeno_muc1a_mesh231.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/xeno_muc1a_mesh231.mesh"
                castsShadows: false
                materials: [
                    xeno_muc1a_material
                ]
            }
        }
        Body {
            id: _97
            objectName: "_97"
            userData: world
            shape: ConvexHullShape { source: "meshes/xeno_muc1a_mesh233.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/xeno_muc1a_mesh233.mesh"
                castsShadows: false
                materials: [
                    xeno_muc1a_material
                ]
            }
        }
    }

    // Animations:
}
