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
    // Resources
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_generic015m_png_texture
        objectName: "images/generic015m.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015m.png"
    }
    Texture {
        id: images_generic77_png_texture
        objectName: "images/generic77.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic77.png"
    }
    Texture {
        id: images_generic86_png_texture
        objectName: "images/generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic86.png"
    }
    Texture {
        id: images_rechargeedge1_png_texture
        objectName: "images/rechargeedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rechargeedge1.png"
    }
    Texture {
        id: images_generic86d_png_texture
        objectName: "images/generic86d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic86d.png"
    }
    Texture {
        id: images_generic91b_png_texture
        objectName: "images/generic91b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic91b.png"
    }
    Texture {
        id: images__0recharge_png_texture
        objectName: "images/+0recharge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0recharge.png"
    }
    Texture {
        id: images_pfab_vent1_png_texture
        objectName: "images/pfab_vent1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent1.png"
    }
    Texture {
        id: images_silo2_wet2_png_texture
        objectName: "images/silo2_wet2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wet2.png"
    }
    Texture {
        id: images_silo2_wet4c_png_texture
        objectName: "images/silo2_wet4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wet4c.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_tnnl_swr1_png_texture
        objectName: "images/tnnl_swr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swr1.png"
    }
    Texture {
        id: images__toxicgrn2_png_texture
        objectName: "images/!toxicgrn2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!toxicgrn2.png"
    }
    Texture {
        id: images_wet_ceil01_png_texture
        objectName: "images/wet_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/wet_ceil01.png"
    }
    Texture {
        id: images_wet_wall04_png_texture
        objectName: "images/wet_wall04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/wet_wall04.png"
    }
    Texture {
        id: images_wet_wall05_png_texture
        objectName: "images/wet_wall05.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/wet_wall05.png"
    }
    Texture {
        id: images_red_png_texture
        objectName: "images/red.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/red.png"
    }
    Texture {
        id: images_c1a4_fan_png_texture
        objectName: "images/c1a4_fan.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_fan.png"
    }
    Texture {
        id: images__ladder2_png_texture
        objectName: "images/_ladder2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder2.png"
    }
    Texture {
        id: images__grate4a_png_texture
        objectName: "images/_grate4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate4a.png"
    }
    Texture {
        id: images_c1a4_tent_png_texture
        objectName: "images/c1a4_tent.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_tent.png"
    }
    Texture {
        id: images__grid2_png_texture
        objectName: "images/_grid2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grid2.png"
    }
    Texture {
        id: images_water4b_png_texture
        objectName: "images/water4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/water4b.png"
    }
    Texture {
        id: images_yellow_png_texture
        objectName: "images/yellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/yellow.png"
    }
    Texture {
        id: images_introdr1e_png_texture
        objectName: "images/introdr1e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/introdr1e.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images__0_tnnl_lgt4_png_texture
        objectName: "images/+0~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt4.png"
    }
    Texture {
        id: images__watergreen_png_texture
        objectName: "images/!watergreen.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!watergreen.png"
    }
    Texture {
        id: images__rail2_png_texture
        objectName: "images/_rail2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail2.png"
    }
    Texture {
        id: images__a_generic86_png_texture
        objectName: "images/+a~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86.png"
    }
    Texture {
        id: images__0fifties_w13_png_texture
        objectName: "images/-0fifties_w13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0fifties_w13.png"
    }
    Texture {
        id: images__0silo2_p2b_png_texture
        objectName: "images/-0silo2_p2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p2b.png"
    }
    Texture {
        id: images__0_tnnl_lgt1_png_texture
        objectName: "images/+0~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt1.png"
    }
    Texture {
        id: images_c1a4b_w3_png_texture
        objectName: "images/c1a4b_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w3.png"
    }
    Texture {
        id: images_generic011_png_texture
        objectName: "images/generic011.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic011.png"
    }
    Texture {
        id: images_c1a4b_w3b_png_texture
        objectName: "images/c1a4b_w3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w3b.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images_con1_bord03_png_texture
        objectName: "images/con1_bord03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_bord03.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images__amedkit_png_texture
        objectName: "images/+amedkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+amedkit.png"
    }
    Texture {
        id: images__arecharge_png_texture
        objectName: "images/+arecharge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+arecharge.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__a_tnnl_lgt1_png_texture
        objectName: "images/+a~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt1.png"
    }
    Texture {
        id: images__a_tnnl_lgt4_png_texture
        objectName: "images/+a~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt4.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model4__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: model23__grid2_material
        objectName: "_grid2"
        frameMaps: [{ colorMap: images__grid2_png_texture }]
    }
    WaterMaterial {
        id: model28_water4b_material
        objectName: "water4b"
        colorMap: images_water4b_png_texture
        waterColor: "#215a73"
        cullMode: Material.NoCulling
    }
    BrushMaterial {
        id: model39_yellow_material
        objectName: "yellow"
        frameMaps: [{ colorMap: images_yellow_png_texture }]
    }
    BrushMaterial {
        id: model40__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: model54__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    WaterMaterial {
        id: model58_water4b_material
        objectName: "water4b"
        colorMap: images_water4b_png_texture
        waterColor: "#215a73"
        cullMode: Material.NoCulling
    }
    BrushMaterial {
        id: model85__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model89__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: model90__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model104__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model105__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model106__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: c1a4_tent_material
        objectName: "c1a4_tent"
        frameMaps: [{ colorMap: images_c1a4_tent_png_texture }]
    }
    WaterMaterial {
        id: _toxicgrn2_material
        objectName: "!toxicgrn2"
        colorMap: images__toxicgrn2_png_texture
        waterColor: "#7ba56b"
    }
    BrushMaterial {
        id: introdr1e_material
        objectName: "introdr1e"
        frameMaps: [{ colorMap: images_introdr1e_png_texture }]
    }
    BrushMaterial {
        id: _rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: rechargeedge1_material
        objectName: "rechargeedge1"
        frameMaps: [{ colorMap: images_rechargeedge1_png_texture }]
    }
    BrushMaterial {
        id: _0recharge_material
        objectName: "+0recharge"
        frameMaps: [{ colorMap: images__0recharge_png_texture }]
        alternateFrameMaps: [{ colorMap: images__arecharge_png_texture }]
    }
    BrushMaterial {
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
    }
    BrushMaterial {
        id: _grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: _0medkit_material
        objectName: "+0medkit"
        frameMaps: [{ colorMap: images__0medkit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__amedkit_png_texture }]
    }
    BrushMaterial {
        id: red_material
        objectName: "red"
        frameMaps: [{ colorMap: images_red_png_texture }]
    }
    BrushMaterial {
        id: generic77_material
        objectName: "generic77"
        frameMaps: [{ colorMap: images_generic77_png_texture }]
    }
    BrushMaterial {
        id: c1a4_fan_material
        objectName: "c1a4_fan"
        frameMaps: [{ colorMap: images_c1a4_fan_png_texture }]
    }
    BrushMaterial {
        id: wet_wall05_material
        objectName: "wet_wall05"
        frameMaps: [{ colorMap: images_wet_wall05_png_texture }]
    }
    BrushMaterial {
        id: wet_wall04_material
        objectName: "wet_wall04"
        frameMaps: [{ colorMap: images_wet_wall04_png_texture }]
    }
    BrushMaterial {
        id: wet_ceil01_material
        objectName: "wet_ceil01"
        frameMaps: [{ colorMap: images_wet_ceil01_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swr1_material
        objectName: "tnnl_swr1"
        frameMaps: [{ colorMap: images_tnnl_swr1_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: silo2_wet4c_material
        objectName: "silo2_wet4c"
        frameMaps: [{ colorMap: images_silo2_wet4c_png_texture }]
    }
    BrushMaterial {
        id: silo2_wet2_material
        objectName: "silo2_wet2"
        frameMaps: [{ colorMap: images_silo2_wet2_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent1_material
        objectName: "pfab_vent1"
        frameMaps: [{ colorMap: images_pfab_vent1_png_texture }]
    }
    BrushMaterial {
        id: generic91b_material
        objectName: "generic91b"
        frameMaps: [{ colorMap: images_generic91b_png_texture }]
    }
    BrushMaterial {
        id: generic86d_material
        objectName: "generic86d"
        frameMaps: [{ colorMap: images_generic86d_png_texture }]
    }
    BrushMaterial {
        id: generic86_material
        objectName: "generic86"
        frameMaps: [{ colorMap: images_generic86_png_texture }]
    }
    BrushMaterial {
        id: generic015m_material
        objectName: "generic015m"
        frameMaps: [{ colorMap: images_generic015m_png_texture }]
    }
    BrushMaterial {
        id: generic011_material
        objectName: "generic011"
        frameMaps: [{ colorMap: images_generic011_png_texture }]
    }
    BrushMaterial {
        id: con1_bord03_material
        objectName: "con1_bord03"
        frameMaps: [{ colorMap: images_con1_bord03_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w3b_material
        objectName: "c1a4b_w3b"
        frameMaps: [{ colorMap: images_c1a4b_w3b_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w3_material
        objectName: "c1a4b_w3"
        frameMaps: [{ colorMap: images_c1a4b_w3_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p2b_material
        objectName: "-0silo2_p2b"
        frameMaps: [{ colorMap: images__0silo2_p2b_png_texture }]
    }
    BrushMaterial {
        id: _0fifties_w13_material
        objectName: "-0fifties_w13"
        frameMaps: [{ colorMap: images__0fifties_w13_png_texture }]
    }
    BrushMaterial {
        id: _a_generic86_material
        objectName: "+a~generic86"
        frameMaps: [{ colorMap: images__a_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_generic86_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt4_material
        objectName: "+0~tnnl_lgt4"
        frameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt1_material
        objectName: "+0~tnnl_lgt1"
        frameMaps: [{ colorMap: images__0_tnnl_lgt1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt1_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    WaterMaterial {
        id: _watergreen_material
        objectName: "!watergreen"
        colorMap: images__watergreen_png_texture
        waterColor: "#212910"
    }
    BrushMaterial {
        id: yellow_material
        objectName: "yellow"
        frameMaps: [{ colorMap: images_yellow_png_texture }]
    }
    BrushMaterial {
        id: water4b_material
        objectName: "water4b"
        frameMaps: [{ colorMap: images_water4b_png_texture }]
    }
    BrushMaterial {
        id: _grid2_material
        objectName: "_grid2"
        frameMaps: [{ colorMap: images__grid2_png_texture }]
    }
    BrushMaterial {
        id: _ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c1a4g_root
        objectName: "c1a4g_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c1a4g_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c1a4g
                castsShadows: false
                objectName: "c1a4g"
                source: "meshes/c1a4g_mesh.mesh"
                materials: [
                    _toxicgrn2_material,
                    _watergreen_material,
                    _0_fifties_lgt2_material,
                    _0_generic86_material,
                    _0_tnnl_lgt1_material,
                    _0_tnnl_lgt4_material,
                    _a_generic86_material,
                    _0fifties_w13_material,
                    _0silo2_p2b_material,
                    black_material,
                    c1a4b_w3_material,
                    c1a4b_w3b_material,
                    con1_bord03_material,
                    generic011_material,
                    generic015m_material,
                    generic77_material,
                    generic86_material,
                    generic86d_material,
                    generic91b_material,
                    pfab_vent1_material,
                    silo2_wet2_material,
                    silo2_wet4c_material,
                    stripes2_material,
                    tnnl_swr1_material,
                    wet_ceil01_material,
                    wet_wall04_material,
                    wet_wall05_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            position: Qt.vector3d(12.12, -25.03, 8.31)
            shape: MeshShape { source: "meshes/c1a4_fan_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4_fan_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4_fan_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            position: Qt.vector3d(12.12, -25.03, 6.28)
            shape: MeshShape { source: "meshes/c1a4_fan_mesh63.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4_fan_mesh63.mesh"
                castsShadows: false
                materials: [
                    c1a4_fan_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            position: Qt.vector3d(12.12, -25.03, 4.25)
            shape: MeshShape { source: "meshes/c1a4_fan_mesh65.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4_fan_mesh65.mesh"
                castsShadows: false
                materials: [
                    c1a4_fan_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/_ladder2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder2_mesh.mesh"
                castsShadows: false
                materials: [
                    model4__ladder2_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder2_mesh71.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder2_mesh71.mesh"
                castsShadows: false
                materials: [
                    _ladder2_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh75.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh75.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh77.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh77.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh79.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh79.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh81.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh81.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh83.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh83.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh85.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh85.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh87.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh87.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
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
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh99.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh99.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: ConvexHullShape { source: "meshes/_19_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_19_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh105.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh105.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh107.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh107.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/_grid2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grid2_mesh.mesh"
                castsShadows: false
                materials: [
                    model23__grid2_material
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
            shape: ConvexHullShape { source: "meshes/_26_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_26_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: ConvexHullShape { source: "meshes/water4b_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water4b_mesh.mesh"
                castsShadows: false
                materials: [
                    model28_water4b_material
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
            shape: MeshShape { source: "meshes/generic86d_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic86d_mesh.mesh"
                castsShadows: false
                materials: [
                    generic86d_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/generic86d_mesh133.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic86d_mesh133.mesh"
                castsShadows: false
                materials: [
                    generic86d_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/generic86d_mesh135.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic86d_mesh135.mesh"
                castsShadows: false
                materials: [
                    generic86d_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: MeshShape { source: "meshes/generic86d_mesh137.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic86d_mesh137.mesh"
                castsShadows: false
                materials: [
                    generic86d_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: MeshShape { source: "meshes/generic86d_mesh139.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic86d_mesh139.mesh"
                castsShadows: false
                materials: [
                    generic86d_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: MeshShape { source: "meshes/generic86d_mesh141.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic86d_mesh141.mesh"
                castsShadows: false
                materials: [
                    generic86d_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            shape: MeshShape { source: "meshes/generic86d_mesh143.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic86d_mesh143.mesh"
                castsShadows: false
                materials: [
                    generic86d_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            shape: MeshShape { source: "meshes/yellow_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/yellow_mesh.mesh"
                castsShadows: false
                materials: [
                    model39_yellow_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            shape: MeshShape { source: "meshes/_ladder2_mesh149.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder2_mesh149.mesh"
                castsShadows: false
                materials: [
                    model40__ladder2_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder2_mesh151.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder2_mesh151.mesh"
                castsShadows: false
                materials: [
                    _ladder2_material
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
            shape: ConvexHullShape { source: "meshes/_50_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_50_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _51
            objectName: "_51"
            userData: world
            shape: ConvexHullShape { source: "meshes/_51_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_51_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/_ladder2_mesh177.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder2_mesh177.mesh"
                castsShadows: false
                materials: [
                    model54__ladder2_material
                ]
            }
        }
        Body {
            id: _55
            objectName: "_55"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder2_mesh179.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder2_mesh179.mesh"
                castsShadows: false
                materials: [
                    _ladder2_material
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
            shape: ConvexHullShape { source: "meshes/water4b_mesh185.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water4b_mesh185.mesh"
                castsShadows: false
                materials: [
                    model58_water4b_material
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
                    black_material,
                    generic86d_material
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
            shape: ConvexHullShape { source: "meshes/_61_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_61_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            position: Qt.vector3d(20.02, -23.46, -0.79)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-20.02, 23.46, 0.79)
                shape: ConvexHullShape { source: "meshes/_62_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-20.02, 23.46, 0.79)
                source: "meshes/_62_mesh.mesh"
                castsShadows: false
                materials: [
                    generic91b_material,
                    introdr1e_material
                ]
            }
        }
        Body {
            id: _63
            objectName: "_63"
            userData: world
            position: Qt.vector3d(20.3, -23.46, -0.26)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-20.3, 23.46, 0.26)
                shape: ConvexHullShape { source: "meshes/_63_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-20.3, 23.46, 0.26)
                source: "meshes/_63_mesh.mesh"
                castsShadows: false
                materials: [
                    generic91b_material,
                    introdr1e_material
                ]
            }
        }
        Body {
            id: _64
            objectName: "_64"
            userData: world
            position: Qt.vector3d(20.38, -23.46, -2.13)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-20.38, 23.46, 2.13)
                shape: ConvexHullShape { source: "meshes/_64_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-20.38, 23.46, 2.13)
                source: "meshes/_64_mesh.mesh"
                castsShadows: false
                materials: [
                    generic91b_material,
                    introdr1e_material
                ]
            }
        }
        Body {
            id: _65
            objectName: "_65"
            userData: world
            position: Qt.vector3d(6.8, -23.46, -10.25)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-6.8, 23.46, 10.25)
                shape: ConvexHullShape { source: "meshes/_65_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-6.8, 23.46, 10.25)
                source: "meshes/_65_mesh.mesh"
                castsShadows: false
                materials: [
                    generic91b_material,
                    introdr1e_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            position: Qt.vector3d(6.54, -25.16, -12.86)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-6.54, 25.16, 12.86)
                shape: ConvexHullShape { source: "meshes/_66_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-6.54, 25.16, 12.86)
                source: "meshes/_66_mesh.mesh"
                castsShadows: false
                materials: [
                    generic91b_material,
                    introdr1e_material
                ]
            }
        }
        Body {
            id: _67
            objectName: "_67"
            userData: world
            position: Qt.vector3d(12.94, -25.16, -11.57)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-12.94, 25.16, 11.57)
                shape: ConvexHullShape { source: "meshes/_67_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-12.94, 25.16, 11.57)
                source: "meshes/_67_mesh.mesh"
                castsShadows: false
                materials: [
                    generic91b_material,
                    introdr1e_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            position: Qt.vector3d(17.82, -25.16, -13.18)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-17.82, 25.16, 13.18)
                shape: ConvexHullShape { source: "meshes/_68_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-17.82, 25.16, 13.18)
                source: "meshes/_68_mesh.mesh"
                castsShadows: false
                materials: [
                    generic91b_material,
                    introdr1e_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            position: Qt.vector3d(21.18, -25.16, -11.98)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-21.18, 25.16, 11.98)
                shape: ConvexHullShape { source: "meshes/_69_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-21.18, 25.16, 11.98)
                source: "meshes/_69_mesh.mesh"
                castsShadows: false
                materials: [
                    generic91b_material,
                    introdr1e_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            position: Qt.vector3d(24.1, -25.16, -8.89)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-24.1, 25.16, 8.89)
                shape: ConvexHullShape { source: "meshes/_70_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-24.1, 25.16, 8.89)
                source: "meshes/_70_mesh.mesh"
                castsShadows: false
                materials: [
                    generic91b_material,
                    introdr1e_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            position: Qt.vector3d(24.7, -25.16, -8.21)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-24.7, 25.16, 8.21)
                shape: ConvexHullShape { source: "meshes/_71_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-24.7, 25.16, 8.21)
                source: "meshes/_71_mesh.mesh"
                castsShadows: false
                materials: [
                    generic91b_material,
                    introdr1e_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            position: Qt.vector3d(24.54, -24.54, 4.91)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-24.54, 24.54, -4.91)
                shape: ConvexHullShape { source: "meshes/_72_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-24.54, 24.54, -4.91)
                source: "meshes/_72_mesh.mesh"
                castsShadows: false
                materials: [
                    generic91b_material,
                    introdr1e_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            position: Qt.vector3d(22.1, -23.46, 4.3)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-22.1, 23.46, -4.3)
                shape: ConvexHullShape { source: "meshes/_73_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-22.1, 23.46, -4.3)
                source: "meshes/_73_mesh.mesh"
                castsShadows: false
                materials: [
                    generic91b_material,
                    introdr1e_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            position: Qt.vector3d(20.38, -23.46, 4.75)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-20.38, 23.46, -4.75)
                shape: ConvexHullShape { source: "meshes/_74_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-20.38, 23.46, -4.75)
                source: "meshes/_74_mesh.mesh"
                castsShadows: false
                materials: [
                    generic91b_material,
                    introdr1e_material
                ]
            }
        }
        Body {
            id: _75
            objectName: "_75"
            userData: world
            position: Qt.vector3d(15.14, -23.46, -2.81)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-15.14, 23.46, 2.81)
                shape: ConvexHullShape { source: "meshes/_75_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-15.14, 23.46, 2.81)
                source: "meshes/_75_mesh.mesh"
                castsShadows: false
                materials: [
                    generic91b_material,
                    introdr1e_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            position: Qt.vector3d(19.02, -23.46, -2.13)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-19.02, 23.46, 2.13)
                shape: ConvexHullShape { source: "meshes/_76_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-19.02, 23.46, 2.13)
                source: "meshes/_76_mesh.mesh"
                castsShadows: false
                materials: [
                    generic91b_material,
                    introdr1e_material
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
            shape: ConvexHullShape { source: "meshes/_81_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_81_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/_toxicgrn2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_toxicgrn2_mesh.mesh"
                castsShadows: false
                materials: [
                    _toxicgrn2_material
                ]
            }
        }
        Body {
            id: _84
            objectName: "_84"
            userData: world
            shape: MeshShape { source: "meshes/c1a4_tent_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4_tent_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4_tent_material
                ]
            }
        }
        Body {
            id: _85
            objectName: "_85"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh.mesh"
                castsShadows: false
                materials: [
                    model85__grate4a_material
                ]
            }
        }
        Body {
            id: _86
            objectName: "_86"
            userData: world
            position: Qt.vector3d(9.12, -23.75, -12.55)
            shape: MeshShape { source: "meshes/_86_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_86_mesh.mesh"
                castsShadows: false
                materials: [
                    generic011_material,
                    pfab_vent1_material
                ]
            }
        }
        Body {
            id: _87
            objectName: "_87"
            userData: world
            shape: MeshShape { source: "meshes/_87_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_87_mesh.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder2_mesh251.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder2_mesh251.mesh"
                castsShadows: false
                materials: [
                    _ladder2_material
                ]
            }
        }
        Body {
            id: _89
            objectName: "_89"
            userData: world
            shape: MeshShape { source: "meshes/_ladder2_mesh253.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder2_mesh253.mesh"
                castsShadows: false
                materials: [
                    model89__ladder2_material
                ]
            }
        }
        Body {
            id: _90
            objectName: "_90"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh255.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh255.mesh"
                castsShadows: false
                materials: [
                    model90__grate4a_material
                ]
            }
        }
        Body {
            id: _91
            objectName: "_91"
            userData: world
            shape: MeshShape { source: "meshes/red_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/red_mesh.mesh"
                castsShadows: false
                materials: [
                    red_material
                ]
            }
        }
        Body {
            id: _92
            objectName: "_92"
            userData: world
            shape: MeshShape { source: "meshes/pfab_vent1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/pfab_vent1_mesh.mesh"
                castsShadows: false
                materials: [
                    pfab_vent1_material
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
                    _0silo2_p2b_material,
                    stripes2_material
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
                    _0silo2_p2b_material,
                    black_material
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
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
                ]
            }
        }
        Body {
            id: _96
            objectName: "_96"
            userData: world
            shape: MeshShape { source: "meshes/_96_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_96_mesh.mesh"
                castsShadows: false
                materials: [
                    _0recharge_material,
                    black_material,
                    rechargeedge1_material
                ]
            }
        }
        Body {
            id: _97
            objectName: "_97"
            userData: world
            shape: MeshShape { source: "meshes/c1a4_tent_mesh279.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4_tent_mesh279.mesh"
                castsShadows: false
                materials: [
                    c1a4_tent_material
                ]
            }
        }
        Body {
            id: _98
            objectName: "_98"
            userData: world
            shape: MeshShape { source: "meshes/c1a4_tent_mesh281.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4_tent_mesh281.mesh"
                castsShadows: false
                materials: [
                    c1a4_tent_material
                ]
            }
        }
        Body {
            id: _99
            objectName: "_99"
            userData: world
            shape: MeshShape { source: "meshes/c1a4_tent_mesh283.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4_tent_mesh283.mesh"
                castsShadows: false
                materials: [
                    c1a4_tent_material
                ]
            }
        }
        Body {
            id: _100
            objectName: "_100"
            userData: world
            shape: MeshShape { source: "meshes/c1a4_tent_mesh285.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4_tent_mesh285.mesh"
                castsShadows: false
                materials: [
                    c1a4_tent_material
                ]
            }
        }
        Body {
            id: _101
            objectName: "_101"
            userData: world
            shape: MeshShape { source: "meshes/c1a4_tent_mesh287.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4_tent_mesh287.mesh"
                castsShadows: false
                materials: [
                    c1a4_tent_material
                ]
            }
        }
        Body {
            id: _102
            objectName: "_102"
            userData: world
            shape: MeshShape { source: "meshes/c1a4_tent_mesh289.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4_tent_mesh289.mesh"
                castsShadows: false
                materials: [
                    c1a4_tent_material
                ]
            }
        }
        Body {
            id: _103
            objectName: "_103"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder2_mesh291.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder2_mesh291.mesh"
                castsShadows: false
                materials: [
                    _ladder2_material
                ]
            }
        }
        Body {
            id: _104
            objectName: "_104"
            userData: world
            shape: MeshShape { source: "meshes/_rail2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail2_mesh.mesh"
                castsShadows: false
                materials: [
                    model104__rail2_material
                ]
            }
        }
        Body {
            id: _105
            objectName: "_105"
            userData: world
            shape: MeshShape { source: "meshes/_rail2_mesh297.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail2_mesh297.mesh"
                castsShadows: false
                materials: [
                    model105__rail2_material
                ]
            }
        }
        Body {
            id: _106
            objectName: "_106"
            userData: world
            shape: MeshShape { source: "meshes/_rail2_mesh299.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail2_mesh299.mesh"
                castsShadows: false
                materials: [
                    model106__rail2_material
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
            shape: MeshShape { source: "meshes/c1a4_tent_mesh303.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4_tent_mesh303.mesh"
                castsShadows: false
                materials: [
                    c1a4_tent_material
                ]
            }
        }
        Body {
            id: _109
            objectName: "_109"
            userData: world
            shape: ConvexHullShape { source: "meshes/_toxicgrn2_mesh305.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_toxicgrn2_mesh305.mesh"
                castsShadows: false
                materials: [
                    _toxicgrn2_material
                ]
            }
        }
        Body {
            id: _110
            objectName: "_110"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh307.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh307.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
    }

    // Animations:
}
