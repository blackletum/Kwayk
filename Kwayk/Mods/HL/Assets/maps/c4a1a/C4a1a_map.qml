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
    property alias model_103: _103
    property alias model_104: _104
    property alias model_105: _105
    property alias model_106: _106
    property alias model_107: _107
    property alias model_108: _108
    property alias model_109: _109
    property alias model_110: _110
    property alias model_111: _111
    property alias model_112: _112
    property alias model_113: _113
    property alias model_114: _114
    property alias model_115: _115
    property alias model_116: _116
    property alias model_117: _117
    property alias model_118: _118
    property alias model_119: _119
    property alias model_120: _120
    property alias model_121: _121
    property alias model_122: _122
    property alias model_123: _123
    property alias model_124: _124
    property alias model_125: _125
    property alias model_126: _126
    property alias model_127: _127
    property alias model_128: _128
    property alias model_129: _129
    property alias model_130: _130
    property alias model_131: _131
    property alias model_132: _132
    property alias model_133: _133
    property alias model_134: _134
    property alias model_135: _135
    property alias model_136: _136
    property alias model_137: _137
    property alias model_138: _138
    property alias model_139: _139
    property alias model_140: _140
    property alias model_141: _141
    property alias model_142: _142
    property alias model_143: _143
    property alias model_144: _144
    property alias model_145: _145
    property alias model_146: _146
    property alias model_147: _147
    property alias model_148: _148
    property alias model_149: _149
    property alias model_150: _150
    property alias model_151: _151
    property alias model_152: _152
    property alias model_153: _153
    property alias model_154: _154
    property alias model_155: _155
    property alias model_156: _156
    property alias model_157: _157
    property alias model_158: _158
    property alias model_159: _159
    property alias model_160: _160
    property alias model_161: _161
    property alias model_162: _162
    property alias model_163: _163
    property alias model_164: _164
    property alias model_165: _165
    // Resources
    Texture {
        id: images__fluid1a_png_texture
        objectName: "images/!fluid1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!fluid1a.png"
    }
    Texture {
        id: images_water3_png_texture
        objectName: "images/water3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/water3.png"
    }
    Texture {
        id: images__xeno_16b_png_texture
        objectName: "images/_xeno_16b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_xeno_16b.png"
    }
    Texture {
        id: images_xeno_bn2_png_texture
        objectName: "images/xeno_bn2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_bn2.png"
    }
    Texture {
        id: images_c4a2_shell1_png_texture
        objectName: "images/c4a2_shell1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a2_shell1.png"
    }
    Texture {
        id: images_xeno_2w1_png_texture
        objectName: "images/xeno_2w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_2w1.png"
    }
    Texture {
        id: images_xeno_bn4_png_texture
        objectName: "images/xeno_bn4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_bn4.png"
    }
    Texture {
        id: images_xeno_7wa_png_texture
        objectName: "images/xeno_7wa.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_7wa.png"
    }
    Texture {
        id: images_xeno_7w1_png_texture
        objectName: "images/xeno_7w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_7w1.png"
    }
    Texture {
        id: images_xeno_6w1_png_texture
        objectName: "images/xeno_6w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6w1.png"
    }
    Texture {
        id: images_xeno_6a_png_texture
        objectName: "images/xeno_6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6a.png"
    }
    Texture {
        id: images_xeno_5w2a_png_texture
        objectName: "images/xeno_5w2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_5w2a.png"
    }
    Texture {
        id: images_xeno_4c1c_png_texture
        objectName: "images/xeno_4c1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_4c1c.png"
    }
    Texture {
        id: images_tech_sup4_png_texture
        objectName: "images/tech_sup4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_sup4.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images_c4a1a_swmpwl_png_texture
        objectName: "images/c4a1a_swmpwl.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a1a_swmpwl.png"
    }
    Texture {
        id: images_crys_3top_png_texture
        objectName: "images/crys_3top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crys_3top.png"
    }
    Texture {
        id: images_xeno_bn3_png_texture
        objectName: "images/xeno_bn3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_bn3.png"
    }
    Texture {
        id: images_c4a1a_sphinc1_png_texture
        objectName: "images/c4a1a_sphinc1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a1a_sphinc1.png"
    }
    Texture {
        id: images_c4a2_shell1b_png_texture
        objectName: "images/c4a2_shell1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a2_shell1b.png"
    }
    Texture {
        id: images_c4a1a_swmpwl2_png_texture
        objectName: "images/c4a1a_swmpwl2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a1a_swmpwl2.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model2_c4a2_shell1b_material
        objectName: "c4a2_shell1b"
        frameMaps: [{ colorMap: images_c4a2_shell1b_png_texture }]
    }
    BrushMaterial {
        id: model3_c4a2_shell1b_material
        objectName: "c4a2_shell1b"
        frameMaps: [{ colorMap: images_c4a2_shell1b_png_texture }]
    }
    BrushMaterial {
        id: model4_c4a2_shell1b_material
        objectName: "c4a2_shell1b"
        frameMaps: [{ colorMap: images_c4a2_shell1b_png_texture }]
    }
    BrushMaterial {
        id: model4_xeno_bn4_material
        objectName: "xeno_bn4"
        frameMaps: [{ colorMap: images_xeno_bn4_png_texture }]
    }
    BrushMaterial {
        id: model5_c4a2_shell1b_material
        objectName: "c4a2_shell1b"
        frameMaps: [{ colorMap: images_c4a2_shell1b_png_texture }]
    }
    BrushMaterial {
        id: model5_xeno_bn4_material
        objectName: "xeno_bn4"
        frameMaps: [{ colorMap: images_xeno_bn4_png_texture }]
    }
    BrushMaterial {
        id: model6_c4a2_shell1b_material
        objectName: "c4a2_shell1b"
        frameMaps: [{ colorMap: images_c4a2_shell1b_png_texture }]
    }
    BrushMaterial {
        id: model6_xeno_bn4_material
        objectName: "xeno_bn4"
        frameMaps: [{ colorMap: images_xeno_bn4_png_texture }]
    }
    BrushMaterial {
        id: model7_c4a2_shell1b_material
        objectName: "c4a2_shell1b"
        frameMaps: [{ colorMap: images_c4a2_shell1b_png_texture }]
    }
    BrushMaterial {
        id: model9_c4a2_shell1b_material
        objectName: "c4a2_shell1b"
        frameMaps: [{ colorMap: images_c4a2_shell1b_png_texture }]
    }
    BrushMaterial {
        id: model9_xeno_bn4_material
        objectName: "xeno_bn4"
        frameMaps: [{ colorMap: images_xeno_bn4_png_texture }]
    }
    BrushMaterial {
        id: model10_c4a2_shell1b_material
        objectName: "c4a2_shell1b"
        frameMaps: [{ colorMap: images_c4a2_shell1b_png_texture }]
    }
    BrushMaterial {
        id: model10_xeno_bn4_material
        objectName: "xeno_bn4"
        frameMaps: [{ colorMap: images_xeno_bn4_png_texture }]
    }
    BrushMaterial {
        id: model11_c4a2_shell1b_material
        objectName: "c4a2_shell1b"
        frameMaps: [{ colorMap: images_c4a2_shell1b_png_texture }]
    }
    BrushMaterial {
        id: model11_xeno_bn4_material
        objectName: "xeno_bn4"
        frameMaps: [{ colorMap: images_xeno_bn4_png_texture }]
    }
    BrushMaterial {
        id: model64_c4a2_shell1b_material
        objectName: "c4a2_shell1b"
        frameMaps: [{ colorMap: images_c4a2_shell1b_png_texture }]
    }
    BrushMaterial {
        id: model64_xeno_bn4_material
        objectName: "xeno_bn4"
        frameMaps: [{ colorMap: images_xeno_bn4_png_texture }]
    }
    BrushMaterial {
        id: model65_c4a2_shell1b_material
        objectName: "c4a2_shell1b"
        frameMaps: [{ colorMap: images_c4a2_shell1b_png_texture }]
    }
    BrushMaterial {
        id: model65_xeno_bn4_material
        objectName: "xeno_bn4"
        frameMaps: [{ colorMap: images_xeno_bn4_png_texture }]
    }
    BrushMaterial {
        id: model67_c4a2_shell1b_material
        objectName: "c4a2_shell1b"
        frameMaps: [{ colorMap: images_c4a2_shell1b_png_texture }]
    }
    BrushMaterial {
        id: model67_xeno_bn4_material
        objectName: "xeno_bn4"
        frameMaps: [{ colorMap: images_xeno_bn4_png_texture }]
    }
    WaterMaterial {
        id: model69_water3_material
        objectName: "water3"
        colorMap: images_water3_png_texture
        waterColor: "#97c3c2"
        cullMode: Material.NoCulling
    }
    BrushMaterial {
        id: model71__xeno_16b_material
        objectName: "_xeno_16b"
        frameMaps: [{ colorMap: images__xeno_16b_png_texture }]
    }
    BrushMaterial {
        id: model75__xeno_16b_material
        objectName: "_xeno_16b"
        frameMaps: [{ colorMap: images__xeno_16b_png_texture }]
    }
    BrushMaterial {
        id: model76_c4a1a_swmpwl_material
        objectName: "c4a1a_swmpwl"
        frameMaps: [{ colorMap: images_c4a1a_swmpwl_png_texture }]
    }
    BrushMaterial {
        id: model76_xeno_7wa_material
        objectName: "xeno_7wa"
        frameMaps: [{ colorMap: images_xeno_7wa_png_texture }]
    }
    BrushMaterial {
        id: model76_xeno_bn2_material
        objectName: "xeno_bn2"
        frameMaps: [{ colorMap: images_xeno_bn2_png_texture }]
    }
    BrushMaterial {
        id: model78__xeno_16b_material
        objectName: "_xeno_16b"
        frameMaps: [{ colorMap: images__xeno_16b_png_texture }]
    }
    BrushMaterial {
        id: model79__xeno_16b_material
        objectName: "_xeno_16b"
        frameMaps: [{ colorMap: images__xeno_16b_png_texture }]
    }
    BrushMaterial {
        id: model81__xeno_16b_material
        objectName: "_xeno_16b"
        frameMaps: [{ colorMap: images__xeno_16b_png_texture }]
    }
    BrushMaterial {
        id: model92__xeno_16b_material
        objectName: "_xeno_16b"
        frameMaps: [{ colorMap: images__xeno_16b_png_texture }]
    }
    BrushMaterial {
        id: model163_c4a1a_swmpwl_material
        objectName: "c4a1a_swmpwl"
        frameMaps: [{ colorMap: images_c4a1a_swmpwl_png_texture }]
    }
    BrushMaterial {
        id: water3_material
        objectName: "water3"
        frameMaps: [{ colorMap: images_water3_png_texture }]
    }
    WaterMaterial {
        id: _fluid1a_material
        objectName: "!fluid1a"
        colorMap: images__fluid1a_png_texture
        waterColor: "#321c19"
    }
    BrushMaterial {
        id: xeno_bn3_material
        objectName: "xeno_bn3"
        frameMaps: [{ colorMap: images_xeno_bn3_png_texture }]
    }
    BrushMaterial {
        id: xeno_bn2_material
        objectName: "xeno_bn2"
        frameMaps: [{ colorMap: images_xeno_bn2_png_texture }]
    }
    BrushMaterial {
        id: _xeno_16b_material
        objectName: "_xeno_16b"
        frameMaps: [{ colorMap: images__xeno_16b_png_texture }]
    }
    BrushMaterial {
        id: xeno_bn4_material
        objectName: "xeno_bn4"
        frameMaps: [{ colorMap: images_xeno_bn4_png_texture }]
    }
    BrushMaterial {
        id: c4a2_shell1_material
        objectName: "c4a2_shell1"
        frameMaps: [{ colorMap: images_c4a2_shell1_png_texture }]
    }
    BrushMaterial {
        id: xeno_2w1_material
        objectName: "xeno_2w1"
        frameMaps: [{ colorMap: images_xeno_2w1_png_texture }]
    }
    BrushMaterial {
        id: xeno_7wa_material
        objectName: "xeno_7wa"
        frameMaps: [{ colorMap: images_xeno_7wa_png_texture }]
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
        id: xeno_6a_material
        objectName: "xeno_6a"
        frameMaps: [{ colorMap: images_xeno_6a_png_texture }]
    }
    BrushMaterial {
        id: xeno_5w2a_material
        objectName: "xeno_5w2a"
        frameMaps: [{ colorMap: images_xeno_5w2a_png_texture }]
    }
    BrushMaterial {
        id: xeno_4c1c_material
        objectName: "xeno_4c1c"
        frameMaps: [{ colorMap: images_xeno_4c1c_png_texture }]
    }
    BrushMaterial {
        id: tech_sup4_material
        objectName: "tech_sup4"
        frameMaps: [{ colorMap: images_tech_sup4_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: crys_3top_material
        objectName: "crys_3top"
        frameMaps: [{ colorMap: images_crys_3top_png_texture }]
    }
    BrushMaterial {
        id: c4a2_shell1b_material
        objectName: "c4a2_shell1b"
        frameMaps: [{ colorMap: images_c4a2_shell1b_png_texture }]
    }
    BrushMaterial {
        id: c4a1a_swmpwl2_material
        objectName: "c4a1a_swmpwl2"
        frameMaps: [{ colorMap: images_c4a1a_swmpwl2_png_texture }]
    }
    BrushMaterial {
        id: c4a1a_swmpwl_material
        objectName: "c4a1a_swmpwl"
        frameMaps: [{ colorMap: images_c4a1a_swmpwl_png_texture }]
    }
    BrushMaterial {
        id: c4a1a_sphinc1_material
        objectName: "c4a1a_sphinc1"
        frameMaps: [{ colorMap: images_c4a1a_sphinc1_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c4a1a
        objectName: "c4a1a"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c4a1a_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c4a1a2
                castsShadows: false
                objectName: "c4a1a"
                source: "meshes/c4a1a_mesh.mesh"
                materials: [
                    _fluid1a_material,
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl_material,
                    c4a1a_swmpwl2_material,
                    c4a2_shell1b_material,
                    crys_3top_material,
                    sky_material,
                    tech_sup4_material,
                    xeno_4c1c_material,
                    xeno_5w2a_material,
                    xeno_6a_material,
                    xeno_6w1_material,
                    xeno_7w1_material,
                    xeno_7wa_material,
                    xeno_bn4_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            position: Qt.vector3d(2.88, 15.52, -5.28)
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
            position: Qt.vector3d(-14.24, 4.96, -12.32)
            shape: MeshShape { source: "meshes/c4a2_shell1b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a2_shell1b_mesh.mesh"
                castsShadows: false
                materials: [
                    model2_c4a2_shell1b_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            position: Qt.vector3d(-2.72, 1.04, 1.12)
            shape: MeshShape { source: "meshes/c4a2_shell1b_mesh41.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a2_shell1b_mesh41.mesh"
                castsShadows: false
                materials: [
                    model3_c4a2_shell1b_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/_4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_4_mesh.mesh"
                castsShadows: false
                materials: [
                    model4_c4a2_shell1b_material,
                    model4_xeno_bn4_material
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
                    model5_c4a2_shell1b_material,
                    model5_xeno_bn4_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/_6_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_6_mesh.mesh"
                castsShadows: false
                materials: [
                    model6_c4a2_shell1b_material,
                    model6_xeno_bn4_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            position: Qt.vector3d(-13.28, 0.7, -13.33)
            shape: MeshShape { source: "meshes/c4a2_shell1b_mesh49.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a2_shell1b_mesh49.mesh"
                castsShadows: false
                materials: [
                    model7_c4a2_shell1b_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            position: Qt.vector3d(-2.72, 3.03, 1.12)
            shape: MeshShape { source: "meshes/_8_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_8_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a2_shell1_material,
                    c4a2_shell1b_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/_9_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_9_mesh.mesh"
                castsShadows: false
                materials: [
                    model9_c4a2_shell1b_material,
                    model9_xeno_bn4_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/_10_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_10_mesh.mesh"
                castsShadows: false
                materials: [
                    model10_c4a2_shell1b_material,
                    model10_xeno_bn4_material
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
                    model11_c4a2_shell1b_material,
                    model11_xeno_bn4_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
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
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7wa_mesh63.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh63.mesh"
                castsShadows: false
                materials: [
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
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
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/xeno_6w1_mesh67.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_6w1_mesh67.mesh"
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
            position: Qt.vector3d(-0.8, 19.04, 4.64)
            shape: MeshShape { source: "meshes/_18_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_18_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_2w1_material,
                    xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            position: Qt.vector3d(-9.13, 6.24, -1.59)
            shape: MeshShape { source: "meshes/_19_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_19_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_2w1_material,
                    xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            position: Qt.vector3d(-9.12, 9.6, -1.6)
            shape: MeshShape { source: "meshes/_20_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_20_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_2w1_material,
                    xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            position: Qt.vector3d(2.86, 13.36, -5.29)
            shape: MeshShape { source: "meshes/_21_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_21_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_2w1_material,
                    xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/_22_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_22_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/_23_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_23_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/_24_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_24_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/_25_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_25_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: MeshShape { source: "meshes/_26_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_26_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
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
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/_28_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_28_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/_29_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_29_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/_30_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_30_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/_31_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_31_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            shape: MeshShape { source: "meshes/_32_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_32_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/_33_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_33_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/_34_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_34_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: MeshShape { source: "meshes/_35_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_35_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: MeshShape { source: "meshes/_36_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_36_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: MeshShape { source: "meshes/_37_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_37_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            shape: MeshShape { source: "meshes/_38_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_38_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            shape: MeshShape { source: "meshes/_39_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_39_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            shape: MeshShape { source: "meshes/_40_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_40_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            shape: MeshShape { source: "meshes/_41_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_41_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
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
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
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
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: MeshShape { source: "meshes/_44_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_44_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            shape: MeshShape { source: "meshes/_45_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_45_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _46
            objectName: "_46"
            userData: world
            shape: MeshShape { source: "meshes/_46_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_46_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _47
            objectName: "_47"
            userData: world
            shape: MeshShape { source: "meshes/_47_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_47_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
            userData: world
            shape: MeshShape { source: "meshes/_48_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_48_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _49
            objectName: "_49"
            userData: world
            shape: MeshShape { source: "meshes/_49_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_49_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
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
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _51
            objectName: "_51"
            userData: world
            shape: MeshShape { source: "meshes/_51_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_51_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _52
            objectName: "_52"
            userData: world
            shape: MeshShape { source: "meshes/_52_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_52_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            shape: MeshShape { source: "meshes/_53_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_53_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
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
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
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
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            shape: MeshShape { source: "meshes/_56_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_56_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            shape: MeshShape { source: "meshes/_57_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_57_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _58
            objectName: "_58"
            userData: world
            shape: MeshShape { source: "meshes/_58_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_58_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: MeshShape { source: "meshes/_59_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_59_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _60
            objectName: "_60"
            userData: world
            shape: MeshShape { source: "meshes/_60_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_60_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: MeshShape { source: "meshes/_61_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_61_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_sphinc1_material,
                    c4a1a_swmpwl2_material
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
            position: Qt.vector3d(-7.74, 3.19, 3.63)
            shape: MeshShape { source: "meshes/_63_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_63_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a2_shell1_material,
                    c4a2_shell1b_material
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
                    model64_c4a2_shell1b_material,
                    model64_xeno_bn4_material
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
                    model65_c4a2_shell1b_material,
                    model65_xeno_bn4_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            position: Qt.vector3d(-9.49, 3.19, 1.71)
            shape: MeshShape { source: "meshes/_66_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_66_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a2_shell1_material,
                    c4a2_shell1b_material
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
                    model67_c4a2_shell1b_material,
                    model67_xeno_bn4_material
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
            shape: MeshShape { source: "meshes/water3_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water3_mesh.mesh"
                castsShadows: false
                materials: [
                    model69_water3_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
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
            id: _71
            objectName: "_71"
            userData: world
            shape: MeshShape { source: "meshes/_xeno_16b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_xeno_16b_mesh.mesh"
                castsShadows: false
                materials: [
                    model71__xeno_16b_material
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
            shape: MeshShape { source: "meshes/_xeno_16b_mesh193.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_xeno_16b_mesh193.mesh"
                castsShadows: false
                materials: [
                    model75__xeno_16b_material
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
                    model76_c4a1a_swmpwl_material,
                    model76_xeno_7wa_material,
                    model76_xeno_bn2_material
                ]
            }
        }
        Body {
            id: _77
            objectName: "_77"
            userData: world
            shape: MeshShape { source: "meshes/xeno_4c1c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_4c1c_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _78
            objectName: "_78"
            userData: world
            shape: MeshShape { source: "meshes/_xeno_16b_mesh201.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_xeno_16b_mesh201.mesh"
                castsShadows: false
                materials: [
                    model78__xeno_16b_material
                ]
            }
        }
        Body {
            id: _79
            objectName: "_79"
            userData: world
            shape: MeshShape { source: "meshes/_xeno_16b_mesh203.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_xeno_16b_mesh203.mesh"
                castsShadows: false
                materials: [
                    model79__xeno_16b_material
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
            shape: MeshShape { source: "meshes/_xeno_16b_mesh207.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_xeno_16b_mesh207.mesh"
                castsShadows: false
                materials: [
                    model81__xeno_16b_material
                ]
            }
        }
        Body {
            id: _82
            objectName: "_82"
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
            id: _83
            objectName: "_83"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh211.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh211.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _84
            objectName: "_84"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh213.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh213.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _85
            objectName: "_85"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh215.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh215.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _86
            objectName: "_86"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh217.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh217.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _87
            objectName: "_87"
            userData: world
            shape: MeshShape { source: "meshes/xeno_7w1_mesh219.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7w1_mesh219.mesh"
                castsShadows: false
                materials: [
                    xeno_7w1_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            shape: ConvexHullShape { source: "meshes/xeno_4c1c_mesh221.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/xeno_4c1c_mesh221.mesh"
                castsShadows: false
                materials: [
                    xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _89
            objectName: "_89"
            userData: world
            shape: ConvexHullShape { source: "meshes/xeno_6w1_mesh223.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/xeno_6w1_mesh223.mesh"
                castsShadows: false
                materials: [
                    xeno_6w1_material
                ]
            }
        }
        Body {
            id: _90
            objectName: "_90"
            userData: world
            shape: MeshShape { source: "meshes/_90_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_90_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_swmpwl_material,
                    xeno_4c1c_material
                ]
            }
        }
        Body {
            id: _91
            objectName: "_91"
            userData: world
            shape: ConvexHullShape { source: "meshes/xeno_6w1_mesh227.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/xeno_6w1_mesh227.mesh"
                castsShadows: false
                materials: [
                    xeno_6w1_material
                ]
            }
        }
        Body {
            id: _92
            objectName: "_92"
            userData: world
            shape: MeshShape { source: "meshes/_xeno_16b_mesh229.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_xeno_16b_mesh229.mesh"
                castsShadows: false
                materials: [
                    model92__xeno_16b_material
                ]
            }
        }
        Body {
            id: _93
            objectName: "_93"
            userData: world
            shape: MeshShape { source: "meshes/c4a1a_swmpwl_mesh231.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_swmpwl_mesh231.mesh"
                castsShadows: false
                materials: [
                    c4a1a_swmpwl_material
                ]
            }
        }
        Body {
            id: _94
            objectName: "_94"
            userData: world
            position: Qt.vector3d(-21.28, 10.88, 16.91)
            shape: MeshShape { source: "meshes/_94_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_94_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a2_shell1_material,
                    c4a2_shell1b_material
                ]
            }
        }
        Body {
            id: _95
            objectName: "_95"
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
            shape: MeshShape { source: "meshes/_97_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_97_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_swmpwl_material,
                    xeno_7wa_material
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
            shape: ConvexHullShape { source: "meshes/_100_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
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
            shape: ConvexHullShape { source: "meshes/_101_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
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
            position: Qt.vector3d(12.64, 4.16, 9.72)
            shape: MeshShape { source: "meshes/_102_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_102_mesh.mesh"
                castsShadows: false
                materials: [
                    c4a1a_swmpwl_material,
                    tech_sup4_material,
                    xeno_7wa_material,
                    xeno_bn3_material
                ]
            }
        }
        Body {
            id: _103
            objectName: "_103"
            userData: world
            shape: ConvexHullShape { source: "meshes/_103_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_103_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _104
            objectName: "_104"
            userData: world
            shape: ConvexHullShape { source: "meshes/_104_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_104_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _105
            objectName: "_105"
            userData: world
            shape: ConvexHullShape { source: "meshes/_105_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_105_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _106
            objectName: "_106"
            userData: world
            shape: ConvexHullShape { source: "meshes/_106_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_106_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _107
            objectName: "_107"
            userData: world
            shape: ConvexHullShape { source: "meshes/_107_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_107_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _108
            objectName: "_108"
            userData: world
            shape: ConvexHullShape { source: "meshes/_108_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_108_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _109
            objectName: "_109"
            userData: world
            shape: ConvexHullShape { source: "meshes/_109_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_109_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _110
            objectName: "_110"
            userData: world
            shape: ConvexHullShape { source: "meshes/_110_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_110_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _111
            objectName: "_111"
            userData: world
            shape: ConvexHullShape { source: "meshes/_111_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_111_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _112
            objectName: "_112"
            userData: world
            shape: ConvexHullShape { source: "meshes/_112_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_112_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _113
            objectName: "_113"
            userData: world
            shape: ConvexHullShape { source: "meshes/_113_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_113_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _114
            objectName: "_114"
            userData: world
            shape: ConvexHullShape { source: "meshes/_114_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_114_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _115
            objectName: "_115"
            userData: world
            shape: ConvexHullShape { source: "meshes/_115_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_115_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _116
            objectName: "_116"
            userData: world
            shape: ConvexHullShape { source: "meshes/_116_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_116_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _117
            objectName: "_117"
            userData: world
            shape: ConvexHullShape { source: "meshes/_117_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_117_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _118
            objectName: "_118"
            userData: world
            shape: ConvexHullShape { source: "meshes/_118_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_118_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _119
            objectName: "_119"
            userData: world
            shape: ConvexHullShape { source: "meshes/_119_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_119_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _120
            objectName: "_120"
            userData: world
            shape: ConvexHullShape { source: "meshes/_120_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_120_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _121
            objectName: "_121"
            userData: world
            shape: ConvexHullShape { source: "meshes/_121_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_121_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _122
            objectName: "_122"
            userData: world
            shape: ConvexHullShape { source: "meshes/_122_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_122_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _123
            objectName: "_123"
            userData: world
            shape: ConvexHullShape { source: "meshes/_123_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_123_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _124
            objectName: "_124"
            userData: world
            shape: ConvexHullShape { source: "meshes/_124_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_124_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _125
            objectName: "_125"
            userData: world
            shape: ConvexHullShape { source: "meshes/_125_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_125_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _126
            objectName: "_126"
            userData: world
            shape: ConvexHullShape { source: "meshes/_126_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_126_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _127
            objectName: "_127"
            userData: world
            shape: ConvexHullShape { source: "meshes/_127_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_127_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _128
            objectName: "_128"
            userData: world
            shape: ConvexHullShape { source: "meshes/_128_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_128_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _129
            objectName: "_129"
            userData: world
            shape: ConvexHullShape { source: "meshes/_129_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_129_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _130
            objectName: "_130"
            userData: world
            shape: ConvexHullShape { source: "meshes/_130_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_130_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _131
            objectName: "_131"
            userData: world
            shape: ConvexHullShape { source: "meshes/_131_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_131_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _132
            objectName: "_132"
            userData: world
            shape: ConvexHullShape { source: "meshes/_132_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_132_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _133
            objectName: "_133"
            userData: world
            shape: ConvexHullShape { source: "meshes/_133_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_133_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _134
            objectName: "_134"
            userData: world
            shape: ConvexHullShape { source: "meshes/_134_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_134_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _135
            objectName: "_135"
            userData: world
            shape: ConvexHullShape { source: "meshes/_135_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_135_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _136
            objectName: "_136"
            userData: world
            shape: ConvexHullShape { source: "meshes/_136_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_136_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _137
            objectName: "_137"
            userData: world
            shape: ConvexHullShape { source: "meshes/_137_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_137_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _138
            objectName: "_138"
            userData: world
            shape: ConvexHullShape { source: "meshes/_138_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_138_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _139
            objectName: "_139"
            userData: world
            shape: ConvexHullShape { source: "meshes/_139_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_139_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _140
            objectName: "_140"
            userData: world
            shape: ConvexHullShape { source: "meshes/_140_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_140_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _141
            objectName: "_141"
            userData: world
            shape: ConvexHullShape { source: "meshes/_141_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_141_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _142
            objectName: "_142"
            userData: world
            shape: ConvexHullShape { source: "meshes/_142_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_142_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _143
            objectName: "_143"
            userData: world
            shape: ConvexHullShape { source: "meshes/_143_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_143_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _144
            objectName: "_144"
            userData: world
            shape: ConvexHullShape { source: "meshes/_144_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_144_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _145
            objectName: "_145"
            userData: world
            shape: ConvexHullShape { source: "meshes/_145_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_145_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _146
            objectName: "_146"
            userData: world
            shape: ConvexHullShape { source: "meshes/_146_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_146_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _147
            objectName: "_147"
            userData: world
            shape: ConvexHullShape { source: "meshes/_147_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_147_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _148
            objectName: "_148"
            userData: world
            shape: ConvexHullShape { source: "meshes/_148_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_148_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _149
            objectName: "_149"
            userData: world
            shape: ConvexHullShape { source: "meshes/_149_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_149_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _150
            objectName: "_150"
            userData: world
            shape: ConvexHullShape { source: "meshes/_150_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_150_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _151
            objectName: "_151"
            userData: world
            shape: ConvexHullShape { source: "meshes/_151_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_151_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _152
            objectName: "_152"
            userData: world
            shape: MeshShape { source: "meshes/_152_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_152_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _153
            objectName: "_153"
            userData: world
            shape: MeshShape { source: "meshes/_153_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_153_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _154
            objectName: "_154"
            userData: world
            shape: MeshShape { source: "meshes/_154_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_154_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _155
            objectName: "_155"
            userData: world
            shape: MeshShape { source: "meshes/_155_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_155_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _156
            objectName: "_156"
            userData: world
            shape: MeshShape { source: "meshes/_156_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_156_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _157
            objectName: "_157"
            userData: world
            shape: ConvexHullShape { source: "meshes/_157_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_157_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _158
            objectName: "_158"
            userData: world
            shape: ConvexHullShape { source: "meshes/_158_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_158_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _159
            objectName: "_159"
            userData: world
            shape: ConvexHullShape { source: "meshes/_159_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_159_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _160
            objectName: "_160"
            userData: world
            shape: ConvexHullShape { source: "meshes/_160_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_160_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _161
            objectName: "_161"
            userData: world
            shape: ConvexHullShape { source: "meshes/_161_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_161_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _162
            objectName: "_162"
            userData: world
            shape: ConvexHullShape { source: "meshes/_162_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_162_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _163
            objectName: "_163"
            userData: world
            shape: MeshShape { source: "meshes/c4a1a_swmpwl_mesh373.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c4a1a_swmpwl_mesh373.mesh"
                castsShadows: false
                materials: [
                    model163_c4a1a_swmpwl_material
                ]
            }
        }
        Body {
            id: _164
            objectName: "_164"
            userData: world
            shape: ConvexHullShape { source: "meshes/_164_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_164_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _165
            objectName: "_165"
            userData: world
            shape: ConvexHullShape { source: "meshes/_165_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_165_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
    }

    // Animations:
}
