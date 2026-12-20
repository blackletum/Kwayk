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
    // Resources
    Texture {
        id: images__0freezerc4_png_texture
        objectName: "images/-0freezerc4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0freezerc4.png"
    }
    Texture {
        id: images_babtech_ceil03_png_texture
        objectName: "images/babtech_ceil03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil03.png"
    }
    Texture {
        id: images__0_drkmtls1_png_texture
        objectName: "images/+0~drkmtls1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~drkmtls1.png"
    }
    Texture {
        id: images_lab1_swch2_png_texture
        objectName: "images/lab1_swch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_swch2.png"
    }
    Texture {
        id: images_freezerc3_png_texture
        objectName: "images/freezerc3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezerc3.png"
    }
    Texture {
        id: images_fifties_dsk1_png_texture
        objectName: "images/fifties_dsk1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk1.png"
    }
    Texture {
        id: images_duct_flr02_png_texture
        objectName: "images/duct_flr02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_flr02.png"
    }
    Texture {
        id: images_babtech_ceil02_png_texture
        objectName: "images/babtech_ceil02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil02.png"
    }
    Texture {
        id: images_duct_flr01_png_texture
        objectName: "images/duct_flr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_flr01.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_freezerpan3_png_texture
        objectName: "images/freezerpan3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezerpan3.png"
    }
    Texture {
        id: images_generic006_png_texture
        objectName: "images/generic006.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic006.png"
    }
    Texture {
        id: images__a_fifts_lght01_png_texture
        objectName: "images/+a~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght01.png"
    }
    Texture {
        id: images__0_fifts_lght01_png_texture
        objectName: "images/+0~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght01.png"
    }
    Texture {
        id: images_fifties_hndle_png_texture
        objectName: "images/fifties_hndle.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_hndle.png"
    }
    Texture {
        id: images_generic45_png_texture
        objectName: "images/generic45.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic45.png"
    }
    Texture {
        id: images_fifties_bord06_png_texture
        objectName: "images/fifties_bord06.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_bord06.png"
    }
    Texture {
        id: images__0freezer_pan1_png_texture
        objectName: "images/-0freezer_pan1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0freezer_pan1.png"
    }
    Texture {
        id: images_freezerc2_png_texture
        objectName: "images/freezerc2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezerc2.png"
    }
    Texture {
        id: images_duct_wall02_png_texture
        objectName: "images/duct_wall02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_wall02.png"
    }
    Texture {
        id: images_generic46_png_texture
        objectName: "images/generic46.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic46.png"
    }
    Texture {
        id: images_drkmtlt_flr01_png_texture
        objectName: "images/drkmtlt_flr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_flr01.png"
    }
    Texture {
        id: images_freezer_bx8_png_texture
        objectName: "images/freezer_bx8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezer_bx8.png"
    }
    Texture {
        id: images_c2a4_conv2_png_texture
        objectName: "images/c2a4_conv2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_conv2.png"
    }
    Texture {
        id: images_generic115b_png_texture
        objectName: "images/generic115b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic115b.png"
    }
    Texture {
        id: images_generic104_png_texture
        objectName: "images/generic104.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic104.png"
    }
    Texture {
        id: images_freezerd1_png_texture
        objectName: "images/freezerd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezerd1.png"
    }
    Texture {
        id: images_pfab_vent2_png_texture
        objectName: "images/pfab_vent2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent2.png"
    }
    Texture {
        id: images_pfab_vent1_png_texture
        objectName: "images/pfab_vent1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent1.png"
    }
    Texture {
        id: images_pfab_vent3_png_texture
        objectName: "images/pfab_vent3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent3.png"
    }
    Texture {
        id: images_bcrate26_png_texture
        objectName: "images/bcrate26.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate26.png"
    }
    Texture {
        id: images__ladder2_png_texture
        objectName: "images/_ladder2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder2.png"
    }
    Texture {
        id: images_bcrate02_png_texture
        objectName: "images/bcrate02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate02.png"
    }
    Texture {
        id: images_duct_wall01_png_texture
        objectName: "images/duct_wall01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_wall01.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images_freezerd2_png_texture
        objectName: "images/freezerd2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezerd2.png"
    }
    Texture {
        id: images_crete_bord03_png_texture
        objectName: "images/crete_bord03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete_bord03.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images_table2_png_texture
        objectName: "images/table2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/table2.png"
    }
    Texture {
        id: images_freezer_bx3_png_texture
        objectName: "images/freezer_bx3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezer_bx3.png"
    }
    Texture {
        id: images_freezer_bx1_png_texture
        objectName: "images/freezer_bx1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezer_bx1.png"
    }
    Texture {
        id: images_freezer_meat_png_texture
        objectName: "images/freezer_meat.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezer_meat.png"
    }
    Texture {
        id: images__0_generic86b_png_texture
        objectName: "images/+0~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86b.png"
    }
    Texture {
        id: images_generic036_png_texture
        objectName: "images/generic036.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic036.png"
    }
    Texture {
        id: images_pfab_trsh1d_png_texture
        objectName: "images/pfab_trsh1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_trsh1d.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_pfab_trsh1c_png_texture
        objectName: "images/pfab_trsh1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_trsh1c.png"
    }
    Texture {
        id: images_duct_vnt_png_texture
        objectName: "images/duct_vnt.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_vnt.png"
    }
    Texture {
        id: images_generic027_png_texture
        objectName: "images/generic027.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic027.png"
    }
    Texture {
        id: images_pfab_trsh1a_png_texture
        objectName: "images/pfab_trsh1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_trsh1a.png"
    }
    Texture {
        id: images_elev1_trim_png_texture
        objectName: "images/elev1_trim.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev1_trim.png"
    }
    Texture {
        id: images_generic102_png_texture
        objectName: "images/generic102.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic102.png"
    }
    Texture {
        id: images__0_light2a_png_texture
        objectName: "images/+0~light2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light2a.png"
    }
    Texture {
        id: images_fifties_wall14_png_texture
        objectName: "images/fifties_wall14.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_wall14.png"
    }
    Texture {
        id: images_fifties_wall07_png_texture
        objectName: "images/fifties_wall07.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_wall07.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_generic102b_png_texture
        objectName: "images/generic102b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic102b.png"
    }
    Texture {
        id: images_pfab_trsh1b_png_texture
        objectName: "images/pfab_trsh1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_trsh1b.png"
    }
    Texture {
        id: images_generic103b_png_texture
        objectName: "images/generic103b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic103b.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_generic103c_png_texture
        objectName: "images/generic103c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic103c.png"
    }
    Texture {
        id: images_fifties_dsk2_png_texture
        objectName: "images/fifties_dsk2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk2.png"
    }
    Texture {
        id: images_chromebar_png_texture
        objectName: "images/chromebar.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chromebar.png"
    }
    Texture {
        id: images__0freezer_pan2_png_texture
        objectName: "images/-0freezer_pan2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0freezer_pan2.png"
    }
    Texture {
        id: images_fifties_ceil01_png_texture
        objectName: "images/fifties_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_ceil01.png"
    }
    Texture {
        id: images_table_png_texture
        objectName: "images/table.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/table.png"
    }
    Texture {
        id: images__0fifties_f03b_png_texture
        objectName: "images/-0fifties_f03b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0fifties_f03b.png"
    }
    Texture {
        id: images_freezer_bx2_png_texture
        objectName: "images/freezer_bx2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezer_bx2.png"
    }
    Texture {
        id: images_generic025_png_texture
        objectName: "images/generic025.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic025.png"
    }
    Texture {
        id: images__a_light2a_png_texture
        objectName: "images/+a~light2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light2a.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__a_drkmtls1_png_texture
        objectName: "images/+a~drkmtls1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~drkmtls1.png"
    }
    Texture {
        id: images__a_generic86b_png_texture
        objectName: "images/+a~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86b.png"
    }
    Texture {
        id: images__amedkit_png_texture
        objectName: "images/+amedkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+amedkit.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model2_generic027_material
        objectName: "generic027"
        frameMaps: [{ colorMap: images_generic027_png_texture }]
    }
    BrushMaterial {
        id: model2_crete_bord03_material
        objectName: "crete_bord03"
        frameMaps: [{ colorMap: images_crete_bord03_png_texture }]
    }
    BrushMaterial {
        id: model7_generic027_material
        objectName: "generic027"
        frameMaps: [{ colorMap: images_generic027_png_texture }]
    }
    BrushMaterial {
        id: model8_generic027_material
        objectName: "generic027"
        frameMaps: [{ colorMap: images_generic027_png_texture }]
    }
    BrushMaterial {
        id: model33__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: model45__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: generic104_material
        objectName: "generic104"
        frameMaps: [{ colorMap: images_generic104_png_texture }]
    }
    BrushMaterial {
        id: fifties_wall14_material
        objectName: "fifties_wall14"
        frameMaps: [{ colorMap: images_fifties_wall14_png_texture }]
    }
    BrushMaterial {
        id: crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: _0medkit_material
        objectName: "+0medkit"
        frameMaps: [{ colorMap: images__0medkit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__amedkit_png_texture }]
    }
    BrushMaterial {
        id: bcrate26_material
        objectName: "bcrate26"
        frameMaps: [{ colorMap: images_bcrate26_png_texture }]
    }
    BrushMaterial {
        id: _ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: freezer_bx2_material
        objectName: "freezer_bx2"
        frameMaps: [{ colorMap: images_freezer_bx2_png_texture }]
    }
    BrushMaterial {
        id: freezer_bx3_material
        objectName: "freezer_bx3"
        frameMaps: [{ colorMap: images_freezer_bx3_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: _0freezerc4_material
        objectName: "-0freezerc4"
        frameMaps: [{ colorMap: images__0freezerc4_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_flr01_material
        objectName: "drkmtlt_flr01"
        frameMaps: [{ colorMap: images_drkmtlt_flr01_png_texture }]
    }
    BrushMaterial {
        id: generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: duct_wall02_material
        objectName: "duct_wall02"
        frameMaps: [{ colorMap: images_duct_wall02_png_texture }]
    }
    BrushMaterial {
        id: freezerc2_material
        objectName: "freezerc2"
        frameMaps: [{ colorMap: images_freezerc2_png_texture }]
    }
    BrushMaterial {
        id: _0freezer_pan1_material
        objectName: "-0freezer_pan1"
        frameMaps: [{ colorMap: images__0freezer_pan1_png_texture }]
    }
    BrushMaterial {
        id: fifties_bord06_material
        objectName: "fifties_bord06"
        frameMaps: [{ colorMap: images_fifties_bord06_png_texture }]
    }
    BrushMaterial {
        id: generic45_material
        objectName: "generic45"
        frameMaps: [{ colorMap: images_generic45_png_texture }]
    }
    BrushMaterial {
        id: fifties_hndle_material
        objectName: "fifties_hndle"
        frameMaps: [{ colorMap: images_fifties_hndle_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght01_material
        objectName: "+0~fifts_lght01"
        frameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: _a_fifts_lght01_material
        objectName: "+a~fifts_lght01"
        frameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: _0freezer_pan2_material
        objectName: "-0freezer_pan2"
        frameMaps: [{ colorMap: images__0freezer_pan2_png_texture }]
    }
    BrushMaterial {
        id: freezerpan3_material
        objectName: "freezerpan3"
        frameMaps: [{ colorMap: images_freezerpan3_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: duct_wall01_material
        objectName: "duct_wall01"
        frameMaps: [{ colorMap: images_duct_wall01_png_texture }]
    }
    BrushMaterial {
        id: duct_flr01_material
        objectName: "duct_flr01"
        frameMaps: [{ colorMap: images_duct_flr01_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil02_material
        objectName: "babtech_ceil02"
        frameMaps: [{ colorMap: images_babtech_ceil02_png_texture }]
    }
    BrushMaterial {
        id: duct_flr02_material
        objectName: "duct_flr02"
        frameMaps: [{ colorMap: images_duct_flr02_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk1_material
        objectName: "fifties_dsk1"
        frameMaps: [{ colorMap: images_fifties_dsk1_png_texture }]
    }
    BrushMaterial {
        id: freezerc3_material
        objectName: "freezerc3"
        frameMaps: [{ colorMap: images_freezerc3_png_texture }]
    }
    BrushMaterial {
        id: lab1_swch2_material
        objectName: "lab1_swch2"
        frameMaps: [{ colorMap: images_lab1_swch2_png_texture }]
    }
    BrushMaterial {
        id: fifties_wall07_material
        objectName: "fifties_wall07"
        frameMaps: [{ colorMap: images_fifties_wall07_png_texture }]
    }
    BrushMaterial {
        id: _0fifties_f03b_material
        objectName: "-0fifties_f03b"
        frameMaps: [{ colorMap: images__0fifties_f03b_png_texture }]
    }
    BrushMaterial {
        id: fifties_ceil01_material
        objectName: "fifties_ceil01"
        frameMaps: [{ colorMap: images_fifties_ceil01_png_texture }]
    }
    BrushMaterial {
        id: pfab_trsh1c_material
        objectName: "pfab_trsh1c"
        frameMaps: [{ colorMap: images_pfab_trsh1c_png_texture }]
    }
    BrushMaterial {
        id: pfab_trsh1a_material
        objectName: "pfab_trsh1a"
        frameMaps: [{ colorMap: images_pfab_trsh1a_png_texture }]
    }
    BrushMaterial {
        id: pfab_trsh1d_material
        objectName: "pfab_trsh1d"
        frameMaps: [{ colorMap: images_pfab_trsh1d_png_texture }]
    }
    BrushMaterial {
        id: pfab_trsh1b_material
        objectName: "pfab_trsh1b"
        frameMaps: [{ colorMap: images_pfab_trsh1b_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk2_material
        objectName: "fifties_dsk2"
        frameMaps: [{ colorMap: images_fifties_dsk2_png_texture }]
    }
    BrushMaterial {
        id: generic103c_material
        objectName: "generic103c"
        frameMaps: [{ colorMap: images_generic103c_png_texture }]
    }
    BrushMaterial {
        id: generic103b_material
        objectName: "generic103b"
        frameMaps: [{ colorMap: images_generic103b_png_texture }]
    }
    BrushMaterial {
        id: generic102b_material
        objectName: "generic102b"
        frameMaps: [{ colorMap: images_generic102b_png_texture }]
    }
    BrushMaterial {
        id: _0_drkmtls1_material
        objectName: "+0~drkmtls1"
        frameMaps: [{ colorMap: images__0_drkmtls1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_drkmtls1_png_texture }]
    }
    BrushMaterial {
        id: _0_light2a_material
        objectName: "+0~light2a"
        frameMaps: [{ colorMap: images__0_light2a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light2a_png_texture }]
    }
    BrushMaterial {
        id: generic102_material
        objectName: "generic102"
        frameMaps: [{ colorMap: images_generic102_png_texture }]
    }
    BrushMaterial {
        id: elev1_trim_material
        objectName: "elev1_trim"
        frameMaps: [{ colorMap: images_elev1_trim_png_texture }]
    }
    BrushMaterial {
        id: generic027_material
        objectName: "generic027"
        frameMaps: [{ colorMap: images_generic027_png_texture }]
    }
    BrushMaterial {
        id: duct_vnt_material
        objectName: "duct_vnt"
        frameMaps: [{ colorMap: images_duct_vnt_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: table_material
        objectName: "table"
        frameMaps: [{ colorMap: images_table_png_texture }]
    }
    BrushMaterial {
        id: chromebar_material
        objectName: "chromebar"
        frameMaps: [{ colorMap: images_chromebar_png_texture }]
    }
    BrushMaterial {
        id: generic025_material
        objectName: "generic025"
        frameMaps: [{ colorMap: images_generic025_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent1_material
        objectName: "pfab_vent1"
        frameMaps: [{ colorMap: images_pfab_vent1_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent3_material
        objectName: "pfab_vent3"
        frameMaps: [{ colorMap: images_pfab_vent3_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent2_material
        objectName: "pfab_vent2"
        frameMaps: [{ colorMap: images_pfab_vent2_png_texture }]
    }
    BrushMaterial {
        id: freezerd1_material
        objectName: "freezerd1"
        frameMaps: [{ colorMap: images_freezerd1_png_texture }]
    }
    BrushMaterial {
        id: c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil03_material
        objectName: "babtech_ceil03"
        frameMaps: [{ colorMap: images_babtech_ceil03_png_texture }]
    }
    BrushMaterial {
        id: generic006_material
        objectName: "generic006"
        frameMaps: [{ colorMap: images_generic006_png_texture }]
    }
    BrushMaterial {
        id: generic036_material
        objectName: "generic036"
        frameMaps: [{ colorMap: images_generic036_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86b_material
        objectName: "+0~generic86b"
        frameMaps: [{ colorMap: images__0_generic86b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86b_png_texture }]
    }
    BrushMaterial {
        id: freezer_meat_material
        objectName: "freezer_meat"
        frameMaps: [{ colorMap: images_freezer_meat_png_texture }]
    }
    BrushMaterial {
        id: freezer_bx1_material
        objectName: "freezer_bx1"
        frameMaps: [{ colorMap: images_freezer_bx1_png_texture }]
    }
    BrushMaterial {
        id: table2_material
        objectName: "table2"
        frameMaps: [{ colorMap: images_table2_png_texture }]
    }
    BrushMaterial {
        id: crete_bord03_material
        objectName: "crete_bord03"
        frameMaps: [{ colorMap: images_crete_bord03_png_texture }]
    }
    BrushMaterial {
        id: generic115b_material
        objectName: "generic115b"
        frameMaps: [{ colorMap: images_generic115b_png_texture }]
    }
    BrushMaterial {
        id: freezerd2_material
        objectName: "freezerd2"
        frameMaps: [{ colorMap: images_freezerd2_png_texture }]
    }
    BrushMaterial {
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
    }
    BrushMaterial {
        id: freezer_bx8_material
        objectName: "freezer_bx8"
        frameMaps: [{ colorMap: images_freezer_bx8_png_texture }]
    }
    BrushMaterial {
        id: bcrate02_material
        objectName: "bcrate02"
        frameMaps: [{ colorMap: images_bcrate02_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c1a2c_root
        objectName: "c1a2c_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c1a2c_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c1a2c
                castsShadows: false
                objectName: "c1a2c"
                source: "meshes/c1a2c_mesh.mesh"
                materials: [
                    fifties_wall14_material,
                    _0fifties_f03b_material,
                    fifties_ceil01_material,
                    pfab_trsh1c_material,
                    pfab_trsh1a_material,
                    pfab_trsh1d_material,
                    pfab_trsh1b_material,
                    fifties_dsk2_material,
                    generic103c_material,
                    generic103b_material,
                    generic102b_material,
                    fifties_wall07_material,
                    _0_light2a_material,
                    generic102_material,
                    elev1_trim_material,
                    generic027_material,
                    duct_vnt_material,
                    _0_fifties_lgt2_material,
                    table_material,
                    chromebar_material,
                    generic025_material,
                    _0freezer_pan2_material,
                    drkmtlt_flr01_material,
                    generic46_material,
                    duct_wall02_material,
                    freezerc2_material,
                    _0freezer_pan1_material,
                    fifties_bord06_material,
                    generic45_material,
                    fifties_hndle_material,
                    _0_fifts_lght01_material,
                    _a_fifts_lght01_material,
                    _0freezerc4_material,
                    freezerpan3_material,
                    stripes2_material,
                    babtech_ceil01_material,
                    duct_wall01_material,
                    duct_flr01_material,
                    babtech_ceil02_material,
                    duct_flr02_material,
                    fifties_dsk1_material,
                    freezerc3_material,
                    lab1_swch2_material,
                    _0_drkmtls1_material,
                    babtech_ceil03_material,
                    generic006_material,
                    generic036_material,
                    _0_generic86b_material,
                    freezer_meat_material,
                    freezer_bx1_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            position: Qt.vector3d(8.78, -1.81, 16.55)
            shape: MeshShape { source: "meshes/table2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/table2_mesh.mesh"
                castsShadows: false
                materials: [
                    table2_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/_2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_2_mesh.mesh"
                castsShadows: false
                materials: [
                    model2_generic027_material,
                    model2_crete_bord03_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/_3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_3_mesh.mesh"
                castsShadows: false
                materials: [
                    generic027_material,
                    freezerd2_material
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
                    medkitedge1_material,
                    freezer_bx8_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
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
                    elev1_trim_material,
                    generic027_material,
                    duct_vnt_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/generic027_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic027_mesh.mesh"
                castsShadows: false
                materials: [
                    model7_generic027_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/generic027_mesh131.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic027_mesh131.mesh"
                castsShadows: false
                materials: [
                    model8_generic027_material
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
                    generic027_material,
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: ConvexHullShape { source: "meshes/fifties_wall14_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/fifties_wall14_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_wall14_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: ConvexHullShape { source: "meshes/generic027_mesh137.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/generic027_mesh137.mesh"
                castsShadows: false
                materials: [
                    generic027_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh139.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh139.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: ConvexHullShape { source: "meshes/generic027_mesh141.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/generic027_mesh141.mesh"
                castsShadows: false
                materials: [
                    generic027_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: ConvexHullShape { source: "meshes/generic027_mesh143.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/generic027_mesh143.mesh"
                castsShadows: false
                materials: [
                    generic027_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: ConvexHullShape { source: "meshes/fifties_wall14_mesh145.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/fifties_wall14_mesh145.mesh"
                castsShadows: false
                materials: [
                    fifties_wall14_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: ConvexHullShape { source: "meshes/generic027_mesh147.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/generic027_mesh147.mesh"
                castsShadows: false
                materials: [
                    generic027_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh149.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh149.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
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
                    pfab_vent3_material,
                    pfab_vent1_material,
                    pfab_vent2_material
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
                    pfab_vent3_material,
                    pfab_vent1_material,
                    pfab_vent2_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            position: Qt.vector3d(12.27, -1.69, 17.12)
            shape: MeshShape { source: "meshes/table2_mesh161.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/table2_mesh161.mesh"
                castsShadows: false
                materials: [
                    table2_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            position: Qt.vector3d(12.77, -1.69, 17.32)
            shape: MeshShape { source: "meshes/table2_mesh163.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/table2_mesh163.mesh"
                castsShadows: false
                materials: [
                    table2_material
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
                    generic027_material,
                    freezerc3_material,
                    freezerd1_material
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
                    generic027_material,
                    freezerc3_material,
                    freezerd1_material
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
            position: Qt.vector3d(0, 0, 0)
            shape: MeshShape { source: "meshes/_25_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_25_mesh.mesh"
                castsShadows: false
                materials: [
                    generic46_material,
                    c2a4_conv2_material,
                    generic115b_material,
                    generic104_material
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
                    elev1_trim_material,
                    generic027_material,
                    duct_vnt_material,
                    freezerpan3_material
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
                    elev1_trim_material,
                    generic027_material,
                    duct_vnt_material,
                    freezerpan3_material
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
                    generic027_material,
                    fifties_hndle_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            position: Qt.vector3d(14.47, -1.86, 24.88)
            shape: MeshShape { source: "meshes/_0freezer_pan1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0freezer_pan1_mesh.mesh"
                castsShadows: false
                materials: [
                    _0freezer_pan1_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            position: Qt.vector3d(14.01, -0.68, 18)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-14.01, 0.68, -18)
                shape: ConvexHullShape { source: "meshes/bcrate26_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-14.01, 0.68, -18)
                source: "meshes/bcrate26_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate26_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            position: Qt.vector3d(13.24, -0.68, 17.6)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-13.24, 0.68, -17.6)
                shape: ConvexHullShape { source: "meshes/bcrate26_mesh195.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-13.24, 0.68, -17.6)
                source: "meshes/bcrate26_mesh195.mesh"
                castsShadows: false
                materials: [
                    bcrate26_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            position: Qt.vector3d(13.85, -0.68, 17.51)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-13.85, 0.68, -17.51)
                shape: ConvexHullShape { source: "meshes/bcrate26_mesh197.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-13.85, 0.68, -17.51)
                source: "meshes/bcrate26_mesh197.mesh"
                castsShadows: false
                materials: [
                    bcrate26_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/_ladder2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder2_mesh.mesh"
                castsShadows: false
                materials: [
                    model33__ladder2_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder2_mesh203.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder2_mesh203.mesh"
                castsShadows: false
                materials: [
                    _ladder2_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            position: Qt.vector3d(3.38, -1.69, 23.65)
            shape: MeshShape { source: "meshes/table2_mesh205.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/table2_mesh205.mesh"
                castsShadows: false
                materials: [
                    table2_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            position: Qt.vector3d(5.96, -1.69, 23.15)
            shape: MeshShape { source: "meshes/table2_mesh207.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/table2_mesh207.mesh"
                castsShadows: false
                materials: [
                    table2_material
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
                    generic027_material,
                    freezerc3_material,
                    freezerd1_material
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
                    generic027_material,
                    freezerc3_material,
                    freezerd1_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            position: Qt.vector3d(8.45, -1.69, 26.72)
            shape: MeshShape { source: "meshes/table2_mesh213.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/table2_mesh213.mesh"
                castsShadows: false
                materials: [
                    table2_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            position: Qt.vector3d(7.95, -1.69, 29.3)
            shape: MeshShape { source: "meshes/table2_mesh215.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/table2_mesh215.mesh"
                castsShadows: false
                materials: [
                    table2_material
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
                    generic027_material,
                    freezerc3_material,
                    freezerd1_material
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
                    generic027_material,
                    freezerc3_material,
                    freezerd1_material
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
                    pfab_vent3_material,
                    pfab_vent2_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: MeshShape { source: "meshes/babtech_ceil01_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/babtech_ceil01_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            shape: MeshShape { source: "meshes/_ladder2_mesh225.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder2_mesh225.mesh"
                castsShadows: false
                materials: [
                    model45__ladder2_material
                ]
            }
        }
        Body {
            id: _46
            objectName: "_46"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder2_mesh227.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder2_mesh227.mesh"
                castsShadows: false
                materials: [
                    _ladder2_material
                ]
            }
        }
        Body {
            id: _47
            objectName: "_47"
            userData: world
            shape: ConvexHullShape { source: "meshes/babtech_ceil01_mesh229.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/babtech_ceil01_mesh229.mesh"
                castsShadows: false
                materials: [
                    babtech_ceil01_material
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
                    crate09b_material,
                    freezer_bx3_material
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
                    crate09b_material,
                    freezer_bx3_material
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
                    crate09b_material,
                    freezer_bx3_material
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
                    crate09b_material,
                    freezer_bx3_material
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
                    crate09b_material,
                    freezer_bx3_material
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
                    medkitedge1_material,
                    freezer_bx8_material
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
                    crate09b_material,
                    freezer_bx3_material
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
                    crate09b_material,
                    freezer_bx3_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            position: Qt.vector3d(10.19, -2.15, 26.6)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-10.19, 2.15, -26.6)
                shape: ConvexHullShape { source: "meshes/_56_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-10.19, 2.15, -26.6)
                source: "meshes/_56_mesh.mesh"
                castsShadows: false
                materials: [
                    crate09b_material,
                    freezer_bx3_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            position: Qt.vector3d(9.71, -2.15, 26.3)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-9.71, 2.15, -26.3)
                shape: ConvexHullShape { source: "meshes/_57_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-9.71, 2.15, -26.3)
                source: "meshes/_57_mesh.mesh"
                castsShadows: false
                materials: [
                    crate09b_material,
                    freezer_bx3_material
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
                    crate09b_material,
                    freezer_bx3_material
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
                    crate09b_material,
                    freezer_bx3_material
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
                    crate09b_material,
                    freezer_bx3_material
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
                    crate09b_material,
                    freezer_bx3_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            shape: MeshShape { source: "meshes/_62_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_62_mesh.mesh"
                castsShadows: false
                materials: [
                    crate09b_material,
                    freezer_bx3_material
                ]
            }
        }
        Body {
            id: _63
            objectName: "_63"
            userData: world
            shape: MeshShape { source: "meshes/_63_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_63_mesh.mesh"
                castsShadows: false
                materials: [
                    crate09b_material,
                    freezer_bx3_material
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
                    medkitedge1_material,
                    freezer_bx8_material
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
                    crate09b_material,
                    freezer_bx3_material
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
                    medkitedge1_material,
                    freezer_bx8_material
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
                    medkitedge1_material,
                    freezer_bx8_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: MeshShape { source: "meshes/duct_flr01_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/duct_flr01_mesh.mesh"
                castsShadows: false
                materials: [
                    duct_flr01_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: MeshShape { source: "meshes/freezer_meat_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/freezer_meat_mesh.mesh"
                castsShadows: false
                materials: [
                    freezer_meat_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            shape: MeshShape { source: "meshes/freezer_meat_mesh279.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/freezer_meat_mesh279.mesh"
                castsShadows: false
                materials: [
                    freezer_meat_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            shape: MeshShape { source: "meshes/duct_flr01_mesh281.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/duct_flr01_mesh281.mesh"
                castsShadows: false
                materials: [
                    duct_flr01_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            shape: MeshShape { source: "meshes/freezer_meat_mesh283.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/freezer_meat_mesh283.mesh"
                castsShadows: false
                materials: [
                    freezer_meat_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            shape: MeshShape { source: "meshes/freezer_meat_mesh285.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/freezer_meat_mesh285.mesh"
                castsShadows: false
                materials: [
                    freezer_meat_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            shape: MeshShape { source: "meshes/duct_flr01_mesh287.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/duct_flr01_mesh287.mesh"
                castsShadows: false
                materials: [
                    duct_flr01_material
                ]
            }
        }
        Body {
            id: _75
            objectName: "_75"
            userData: world
            shape: MeshShape { source: "meshes/freezer_meat_mesh289.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/freezer_meat_mesh289.mesh"
                castsShadows: false
                materials: [
                    freezer_meat_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            shape: MeshShape { source: "meshes/freezer_meat_mesh291.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/freezer_meat_mesh291.mesh"
                castsShadows: false
                materials: [
                    freezer_meat_material
                ]
            }
        }
        Body {
            id: _77
            objectName: "_77"
            userData: world
            shape: MeshShape { source: "meshes/duct_flr01_mesh293.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/duct_flr01_mesh293.mesh"
                castsShadows: false
                materials: [
                    duct_flr01_material
                ]
            }
        }
        Body {
            id: _78
            objectName: "_78"
            userData: world
            shape: MeshShape { source: "meshes/freezer_meat_mesh295.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/freezer_meat_mesh295.mesh"
                castsShadows: false
                materials: [
                    freezer_meat_material
                ]
            }
        }
        Body {
            id: _79
            objectName: "_79"
            userData: world
            shape: MeshShape { source: "meshes/freezer_meat_mesh297.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/freezer_meat_mesh297.mesh"
                castsShadows: false
                materials: [
                    freezer_meat_material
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
                    crate09b_material,
                    freezer_bx3_material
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
                    crate09b_material,
                    freezer_bx3_material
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
                    crate09b_material,
                    freezer_bx3_material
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
            shape: MeshShape { source: "meshes/duct_flr01_mesh309.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/duct_flr01_mesh309.mesh"
                castsShadows: false
                materials: [
                    duct_flr01_material
                ]
            }
        }
        Body {
            id: _86
            objectName: "_86"
            userData: world
            shape: MeshShape { source: "meshes/freezer_meat_mesh311.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/freezer_meat_mesh311.mesh"
                castsShadows: false
                materials: [
                    freezer_meat_material
                ]
            }
        }
        Body {
            id: _87
            objectName: "_87"
            userData: world
            shape: MeshShape { source: "meshes/freezer_meat_mesh313.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/freezer_meat_mesh313.mesh"
                castsShadows: false
                materials: [
                    freezer_meat_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            shape: MeshShape { source: "meshes/_88_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_88_mesh.mesh"
                castsShadows: false
                materials: [
                    medkitedge1_material,
                    black_material,
                    _0medkit_material
                ]
            }
        }
        Body {
            id: _89
            objectName: "_89"
            userData: world
            shape: MeshShape { source: "meshes/_89_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_89_mesh.mesh"
                castsShadows: false
                materials: [
                    generic027_material,
                    table2_material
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
            shape: MeshShape { source: "meshes/_91_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_91_mesh.mesh"
                castsShadows: false
                materials: [
                    generic027_material,
                    table2_material
                ]
            }
        }
        Body {
            id: _92
            objectName: "_92"
            userData: world
            shape: ConvexHullShape { source: "meshes/_92_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_92_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _93
            objectName: "_93"
            userData: world
            shape: ConvexHullShape { source: "meshes/fifties_wall14_mesh329.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/fifties_wall14_mesh329.mesh"
                castsShadows: false
                materials: [
                    fifties_wall14_material
                ]
            }
        }
        Body {
            id: _94
            objectName: "_94"
            userData: world
            position: Qt.vector3d(7.34, -1.94, 26.62)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-7.34, 1.94, -26.62)
                shape: ConvexHullShape { source: "meshes/freezer_bx2_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-7.34, 1.94, -26.62)
                source: "meshes/freezer_bx2_mesh.mesh"
                castsShadows: false
                materials: [
                    freezer_bx2_material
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
                    medkitedge1_material,
                    freezer_bx8_material
                ]
            }
        }
    }

    // Animations:
}
