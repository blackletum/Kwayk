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
    // Resources
    Texture {
        id: images_silo2_wet4c_png_texture
        objectName: "images/silo2_wet4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wet4c.png"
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
        id: images__light5f_png_texture
        objectName: "images/~light5f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light5f.png"
    }
    Texture {
        id: images_tnnl_w5g_png_texture
        objectName: "images/tnnl_w5g.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5g.png"
    }
    Texture {
        id: images_tnnl_w5b_png_texture
        objectName: "images/tnnl_w5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5b.png"
    }
    Texture {
        id: images_tnnl_w5_png_texture
        objectName: "images/tnnl_w5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5.png"
    }
    Texture {
        id: images_tnnl_w4b4_png_texture
        objectName: "images/tnnl_w4b4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4b4.png"
    }
    Texture {
        id: images_tnnl_w4b_png_texture
        objectName: "images/tnnl_w4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4b.png"
    }
    Texture {
        id: images_tnnl_swr1_png_texture
        objectName: "images/tnnl_swr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swr1.png"
    }
    Texture {
        id: images_tnnl_flr6b_png_texture
        objectName: "images/tnnl_flr6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr6b.png"
    }
    Texture {
        id: images_generic101b2_png_texture
        objectName: "images/generic101b2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic101b2.png"
    }
    Texture {
        id: images_tnnl_c3d_png_texture
        objectName: "images/tnnl_c3d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_c3d.png"
    }
    Texture {
        id: images_tnnl_brd1b_png_texture
        objectName: "images/tnnl_brd1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1b.png"
    }
    Texture {
        id: images_stripes5_png_texture
        objectName: "images/stripes5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes5.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images_silo2_wet2_png_texture
        objectName: "images/silo2_wet2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wet2.png"
    }
    Texture {
        id: images_signc3a1_4a_png_texture
        objectName: "images/signc3a1_4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/signc3a1_4a.png"
    }
    Texture {
        id: images__ladder2_png_texture
        objectName: "images/_ladder2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder2.png"
    }
    Texture {
        id: images_out_wall6g_png_texture
        objectName: "images/out_wall6g.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall6g.png"
    }
    Texture {
        id: images_out_wall6d_png_texture
        objectName: "images/out_wall6d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall6d.png"
    }
    Texture {
        id: images_out_wall6c2_png_texture
        objectName: "images/out_wall6c2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall6c2.png"
    }
    Texture {
        id: images_out_wall5_png_texture
        objectName: "images/out_wall5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall5.png"
    }
    Texture {
        id: images_out_wall4b_png_texture
        objectName: "images/out_wall4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall4b.png"
    }
    Texture {
        id: images_out_roof3_png_texture
        objectName: "images/out_roof3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_roof3.png"
    }
    Texture {
        id: images_out_pav3_png_texture
        objectName: "images/out_pav3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_pav3.png"
    }
    Texture {
        id: images_out_dmplid_png_texture
        objectName: "images/out_dmplid.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_dmplid.png"
    }
    Texture {
        id: images_lab1_brd3_png_texture
        objectName: "images/lab1_brd3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3.png"
    }
    Texture {
        id: images_out_dmp1c_png_texture
        objectName: "images/out_dmp1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_dmp1c.png"
    }
    Texture {
        id: images_out_dmp1b_png_texture
        objectName: "images/out_dmp1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_dmp1b.png"
    }
    Texture {
        id: images_c2a5button1_png_texture
        objectName: "images/c2a5button1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a5button1.png"
    }
    Texture {
        id: images_lab1_gdpnl5_png_texture
        objectName: "images/lab1_gdpnl5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gdpnl5.png"
    }
    Texture {
        id: images__stairrail1_png_texture
        objectName: "images/_stairrail1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_stairrail1.png"
    }
    Texture {
        id: images__tension4_png_texture
        objectName: "images/_tension4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_tension4.png"
    }
    Texture {
        id: images__0genpipe1_png_texture
        objectName: "images/-0genpipe1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0genpipe1.png"
    }
    Texture {
        id: images_out_roof1_png_texture
        objectName: "images/out_roof1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_roof1.png"
    }
    Texture {
        id: images_out_wall3a_png_texture
        objectName: "images/out_wall3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall3a.png"
    }
    Texture {
        id: images_out_wall3b_png_texture
        objectName: "images/out_wall3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall3b.png"
    }
    Texture {
        id: images_out_wall3c_png_texture
        objectName: "images/out_wall3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall3c.png"
    }
    Texture {
        id: images_generic64_png_texture
        objectName: "images/generic64.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic64.png"
    }
    Texture {
        id: images_generic009_png_texture
        objectName: "images/generic009.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic009.png"
    }
    Texture {
        id: images_yellow_png_texture
        objectName: "images/yellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/yellow.png"
    }
    Texture {
        id: images_sign2_png_texture
        objectName: "images/sign2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign2.png"
    }
    Texture {
        id: images__0_lab_crt1_png_texture
        objectName: "images/+0~lab_crt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab_crt1.png"
    }
    Texture {
        id: images_c2a4_cmp1_png_texture
        objectName: "images/c2a4_cmp1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_cmp1.png"
    }
    Texture {
        id: images__waterblue_png_texture
        objectName: "images/!waterblue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!waterblue.png"
    }
    Texture {
        id: images_c2a5button2_png_texture
        objectName: "images/c2a5button2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a5button2.png"
    }
    Texture {
        id: images_c2a5g_map_png_texture
        objectName: "images/c2a5g_map.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a5g_map.png"
    }
    Texture {
        id: images__rail1_png_texture
        objectName: "images/_rail1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images_emerglight_png_texture
        objectName: "images/emerglight.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/emerglight.png"
    }
    Texture {
        id: images_ca1x_con1b_png_texture
        objectName: "images/ca1x_con1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_con1b.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images_generic46_png_texture
        objectName: "images/generic46.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic46.png"
    }
    Texture {
        id: images_generic108a_png_texture
        objectName: "images/generic108a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic108a.png"
    }
    Texture {
        id: images__spotyellow_png_texture
        objectName: "images/~spotyellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotyellow.png"
    }
    Texture {
        id: images__0_drkmtls1_png_texture
        objectName: "images/+0~drkmtls1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~drkmtls1.png"
    }
    Texture {
        id: images__0_tnnl_lgt4_png_texture
        objectName: "images/+0~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt4.png"
    }
    Texture {
        id: images_c2a5mound2_png_texture
        objectName: "images/c2a5mound2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a5mound2.png"
    }
    Texture {
        id: images__0_fuse_png_texture
        objectName: "images/+0~fuse.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fuse.png"
    }
    Texture {
        id: images_trk_tread_png_texture
        objectName: "images/trk_tread.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_tread.png"
    }
    Texture {
        id: images_generic48_png_texture
        objectName: "images/generic48.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic48.png"
    }
    Texture {
        id: images_trk2_hood_png_texture
        objectName: "images/trk2_hood.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk2_hood.png"
    }
    Texture {
        id: images_c2a5g_sign1_png_texture
        objectName: "images/c2a5g_sign1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a5g_sign1.png"
    }
    Texture {
        id: images_generic014h_png_texture
        objectName: "images/generic014h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic014h.png"
    }
    Texture {
        id: images_c1a4tnnl1_png_texture
        objectName: "images/c1a4tnnl1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4tnnl1.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images_out_dmp1a_png_texture
        objectName: "images/out_dmp1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_dmp1a.png"
    }
    Texture {
        id: images_generic012_png_texture
        objectName: "images/generic012.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic012.png"
    }
    Texture {
        id: images_c2a5mound_png_texture
        objectName: "images/c2a5mound.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a5mound.png"
    }
    Texture {
        id: images_trk2_roof_png_texture
        objectName: "images/trk2_roof.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk2_roof.png"
    }
    Texture {
        id: images_cretecrumble2_png_texture
        objectName: "images/cretecrumble2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cretecrumble2.png"
    }
    Texture {
        id: images_c2a3_gar2_png_texture
        objectName: "images/c2a3_gar2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3_gar2.png"
    }
    Texture {
        id: images_crete4_trd01_png_texture
        objectName: "images/crete4_trd01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_trd01.png"
    }
    Texture {
        id: images_c3a1_w5b_png_texture
        objectName: "images/c3a1_w5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w5b.png"
    }
    Texture {
        id: images_trk2_side_png_texture
        objectName: "images/trk2_side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk2_side.png"
    }
    Texture {
        id: images__0crete2_flr5_png_texture
        objectName: "images/-0crete2_flr5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0crete2_flr5.png"
    }
    Texture {
        id: images_crete4_flr01_png_texture
        objectName: "images/crete4_flr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr01.png"
    }
    Texture {
        id: images__1out_w3_png_texture
        objectName: "images/-1out_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-1out_w3.png"
    }
    Texture {
        id: images_crete3_wall02_png_texture
        objectName: "images/crete3_wall02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_wall02.png"
    }
    Texture {
        id: images_babtech_dr4c_png_texture
        objectName: "images/babtech_dr4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4c.png"
    }
    Texture {
        id: images_trk_seat_png_texture
        objectName: "images/trk_seat.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_seat.png"
    }
    Texture {
        id: images_crete2_flr02_png_texture
        objectName: "images/crete2_flr02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete2_flr02.png"
    }
    Texture {
        id: images_lab10_dr1a_png_texture
        objectName: "images/lab10_dr1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab10_dr1a.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images_c2a3_gar1_png_texture
        objectName: "images/c2a3_gar1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3_gar1.png"
    }
    Texture {
        id: images_c2a4_vat2_png_texture
        objectName: "images/c2a4_vat2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_vat2.png"
    }
    Texture {
        id: images_lab1_cab2_png_texture
        objectName: "images/lab1_cab2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_cab2.png"
    }
    Texture {
        id: images_tnnl_lgtbrd2_png_texture
        objectName: "images/tnnl_lgtbrd2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_lgtbrd2.png"
    }
    Texture {
        id: images_trk2_back_png_texture
        objectName: "images/trk2_back.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk2_back.png"
    }
    Texture {
        id: images_lab1_trim3_png_texture
        objectName: "images/lab1_trim3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_trim3.png"
    }
    Texture {
        id: images_c2a3_door_png_texture
        objectName: "images/c2a3_door.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3_door.png"
    }
    Texture {
        id: images__watergreen_png_texture
        objectName: "images/!watergreen.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!watergreen.png"
    }
    Texture {
        id: images_generic_111d_png_texture
        objectName: "images/generic_111d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic_111d.png"
    }
    Texture {
        id: images_c2a3_gar3_png_texture
        objectName: "images/c2a3_gar3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3_gar3.png"
    }
    Texture {
        id: images_trk2_front_png_texture
        objectName: "images/trk2_front.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk2_front.png"
    }
    Texture {
        id: images_generic77_png_texture
        objectName: "images/generic77.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic77.png"
    }
    Texture {
        id: images__0_fifts_lght5_png_texture
        objectName: "images/+0~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght5.png"
    }
    Texture {
        id: images_c2a4_vat4_png_texture
        objectName: "images/c2a4_vat4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_vat4.png"
    }
    Texture {
        id: images__a_drkmtls1_png_texture
        objectName: "images/+a~drkmtls1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~drkmtls1.png"
    }
    Texture {
        id: images__a_fifts_lght5_png_texture
        objectName: "images/+a~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght5.png"
    }
    Texture {
        id: images__a_fuse_png_texture
        objectName: "images/+a~fuse.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fuse.png"
    }
    Texture {
        id: images__a_generic86_png_texture
        objectName: "images/+a~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86.png"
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
        id: model10_generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: model10__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model33_generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: model33__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model33__stairrail1_material
        objectName: "_stairrail1"
        frameMaps: [{ colorMap: images__stairrail1_png_texture }]
    }
    BrushMaterial {
        id: model34_generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: model34__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model35_generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: model35__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model35__stairrail1_material
        objectName: "_stairrail1"
        frameMaps: [{ colorMap: images__stairrail1_png_texture }]
    }
    BrushMaterial {
        id: model53_crete4_flr01_material
        objectName: "crete4_flr01"
        frameMaps: [{ colorMap: images_crete4_flr01_png_texture }]
    }
    BrushMaterial {
        id: model53_lab1_gdpnl5_material
        objectName: "lab1_gdpnl5"
        frameMaps: [{ colorMap: images_lab1_gdpnl5_png_texture }]
    }
    BrushMaterial {
        id: model53__tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: model56_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model57_yellow_material
        objectName: "yellow"
        frameMaps: [{ colorMap: images_yellow_png_texture }]
    }
    BrushMaterial {
        id: model59_yellow_material
        objectName: "yellow"
        frameMaps: [{ colorMap: images_yellow_png_texture }]
    }
    BrushMaterial {
        id: model68_c1a4tnnl1_material
        objectName: "c1a4tnnl1"
        frameMaps: [{ colorMap: images_c1a4tnnl1_png_texture }]
    }
    BrushMaterial {
        id: model69_c1a4tnnl1_material
        objectName: "c1a4tnnl1"
        frameMaps: [{ colorMap: images_c1a4tnnl1_png_texture }]
    }
    BrushMaterial {
        id: model70_c1a4tnnl1_material
        objectName: "c1a4tnnl1"
        frameMaps: [{ colorMap: images_c1a4tnnl1_png_texture }]
    }
    BrushMaterial {
        id: model74_c3a1_w5b_material
        objectName: "c3a1_w5b"
        frameMaps: [{ colorMap: images_c3a1_w5b_png_texture }]
    }
    BrushMaterial {
        id: model78_c2a3_gar3_material
        objectName: "c2a3_gar3"
        frameMaps: [{ colorMap: images_c2a3_gar3_png_texture }]
    }
    BrushMaterial {
        id: model78__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: model82_generic101b2_material
        objectName: "generic101b2"
        frameMaps: [{ colorMap: images_generic101b2_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: c2a4_cmp1_material
        objectName: "c2a4_cmp1"
        frameMaps: [{ colorMap: images_c2a4_cmp1_png_texture }]
    }
    BrushMaterial {
        id: crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: c2a5button1_material
        objectName: "c2a5button1"
        frameMaps: [{ colorMap: images_c2a5button1_png_texture }]
    }
    BrushMaterial {
        id: c2a5g_map_material
        objectName: "c2a5g_map"
        frameMaps: [{ colorMap: images_c2a5g_map_png_texture }]
    }
    BrushMaterial {
        id: c2a5button2_material
        objectName: "c2a5button2"
        frameMaps: [{ colorMap: images_c2a5button2_png_texture }]
    }
    BrushMaterial {
        id: out_roof1_material
        objectName: "out_roof1"
        frameMaps: [{ colorMap: images_out_roof1_png_texture }]
    }
    BrushMaterial {
        id: lab1_gdpnl5_material
        objectName: "lab1_gdpnl5"
        frameMaps: [{ colorMap: images_lab1_gdpnl5_png_texture }]
    }
    BrushMaterial {
        id: _tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    WaterMaterial {
        id: _waterblue_material
        objectName: "!waterblue"
        colorMap: images__waterblue_png_texture
        waterColor: "#3d626e"
    }
    BrushMaterial {
        id: out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: out_wall3b_material
        objectName: "out_wall3b"
        frameMaps: [{ colorMap: images_out_wall3b_png_texture }]
    }
    BrushMaterial {
        id: out_wall3c_material
        objectName: "out_wall3c"
        frameMaps: [{ colorMap: images_out_wall3c_png_texture }]
    }
    BrushMaterial {
        id: c2a5g_sign1_material
        objectName: "c2a5g_sign1"
        frameMaps: [{ colorMap: images_c2a5g_sign1_png_texture }]
    }
    BrushMaterial {
        id: yellow_material
        objectName: "yellow"
        frameMaps: [{ colorMap: images_yellow_png_texture }]
    }
    BrushMaterial {
        id: _0_lab_crt1_material
        objectName: "+0~lab_crt1"
        frameMaps: [{ colorMap: images__0_lab_crt1_png_texture }]
        frameCount: 2
        frameDuration: 100
        interpolateFrames: false
    }
    BrushMaterial {
        id: trk2_side_material
        objectName: "trk2_side"
        frameMaps: [{ colorMap: images_trk2_side_png_texture }]
    }
    BrushMaterial {
        id: trk2_roof_material
        objectName: "trk2_roof"
        frameMaps: [{ colorMap: images_trk2_roof_png_texture }]
    }
    BrushMaterial {
        id: _ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: trk2_hood_material
        objectName: "trk2_hood"
        frameMaps: [{ colorMap: images_trk2_hood_png_texture }]
    }
    BrushMaterial {
        id: generic101b2_material
        objectName: "generic101b2"
        frameMaps: [{ colorMap: images_generic101b2_png_texture }]
    }
    BrushMaterial {
        id: trk2_front_material
        objectName: "trk2_front"
        frameMaps: [{ colorMap: images_trk2_front_png_texture }]
    }
    BrushMaterial {
        id: trk2_back_material
        objectName: "trk2_back"
        frameMaps: [{ colorMap: images_trk2_back_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3_material
        objectName: "lab1_brd3"
        frameMaps: [{ colorMap: images_lab1_brd3_png_texture }]
    }
    BrushMaterial {
        id: tnnl_lgtbrd2_material
        objectName: "tnnl_lgtbrd2"
        frameMaps: [{ colorMap: images_tnnl_lgtbrd2_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: generic108a_material
        objectName: "generic108a"
        frameMaps: [{ colorMap: images_generic108a_png_texture }]
    }
    BrushMaterial {
        id: _0_drkmtls1_material
        objectName: "+0~drkmtls1"
        frameMaps: [{ colorMap: images__0_drkmtls1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_drkmtls1_png_texture }]
    }
    BrushMaterial {
        id: _0_fuse_material
        objectName: "+0~fuse"
        frameMaps: [{ colorMap: images__0_fuse_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fuse_png_texture }]
    }
    BrushMaterial {
        id: trk_tread_material
        objectName: "trk_tread"
        frameMaps: [{ colorMap: images_trk_tread_png_texture }]
    }
    BrushMaterial {
        id: trk_seat_material
        objectName: "trk_seat"
        frameMaps: [{ colorMap: images_trk_seat_png_texture }]
    }
    BrushMaterial {
        id: signc3a1_4a_material
        objectName: "signc3a1_4a"
        frameMaps: [{ colorMap: images_signc3a1_4a_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: lab1_trim3_material
        objectName: "lab1_trim3"
        frameMaps: [{ colorMap: images_lab1_trim3_png_texture }]
    }
    BrushMaterial {
        id: out_dmp1a_material
        objectName: "out_dmp1a"
        frameMaps: [{ colorMap: images_out_dmp1a_png_texture }]
    }
    BrushMaterial {
        id: out_dmp1b_material
        objectName: "out_dmp1b"
        frameMaps: [{ colorMap: images_out_dmp1b_png_texture }]
    }
    BrushMaterial {
        id: out_dmp1c_material
        objectName: "out_dmp1c"
        frameMaps: [{ colorMap: images_out_dmp1c_png_texture }]
    }
    BrushMaterial {
        id: out_dmplid_material
        objectName: "out_dmplid"
        frameMaps: [{ colorMap: images_out_dmplid_png_texture }]
    }
    BrushMaterial {
        id: out_pav3_material
        objectName: "out_pav3"
        frameMaps: [{ colorMap: images_out_pav3_png_texture }]
    }
    BrushMaterial {
        id: out_roof3_material
        objectName: "out_roof3"
        frameMaps: [{ colorMap: images_out_roof3_png_texture }]
    }
    BrushMaterial {
        id: out_wall4b_material
        objectName: "out_wall4b"
        frameMaps: [{ colorMap: images_out_wall4b_png_texture }]
    }
    BrushMaterial {
        id: out_wall5_material
        objectName: "out_wall5"
        frameMaps: [{ colorMap: images_out_wall5_png_texture }]
    }
    BrushMaterial {
        id: out_wall6c2_material
        objectName: "out_wall6c2"
        frameMaps: [{ colorMap: images_out_wall6c2_png_texture }]
    }
    BrushMaterial {
        id: out_wall6d_material
        objectName: "out_wall6d"
        frameMaps: [{ colorMap: images_out_wall6d_png_texture }]
    }
    BrushMaterial {
        id: out_wall6g_material
        objectName: "out_wall6g"
        frameMaps: [{ colorMap: images_out_wall6g_png_texture }]
    }
    BrushMaterial {
        id: lab1_cab2_material
        objectName: "lab1_cab2"
        frameMaps: [{ colorMap: images_lab1_cab2_png_texture }]
    }
    BrushMaterial {
        id: silo2_wet2_material
        objectName: "silo2_wet2"
        frameMaps: [{ colorMap: images_silo2_wet2_png_texture }]
    }
    BrushMaterial {
        id: silo2_wet4c_material
        objectName: "silo2_wet4c"
        frameMaps: [{ colorMap: images_silo2_wet4c_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: stripes5_material
        objectName: "stripes5"
        frameMaps: [{ colorMap: images_stripes5_png_texture }]
    }
    BrushMaterial {
        id: tnnl_brd1b_material
        objectName: "tnnl_brd1b"
        frameMaps: [{ colorMap: images_tnnl_brd1b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_c3d_material
        objectName: "tnnl_c3d"
        frameMaps: [{ colorMap: images_tnnl_c3d_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr6b_material
        objectName: "tnnl_flr6b"
        frameMaps: [{ colorMap: images_tnnl_flr6b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swr1_material
        objectName: "tnnl_swr1"
        frameMaps: [{ colorMap: images_tnnl_swr1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4b_material
        objectName: "tnnl_w4b"
        frameMaps: [{ colorMap: images_tnnl_w4b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4b4_material
        objectName: "tnnl_w4b4"
        frameMaps: [{ colorMap: images_tnnl_w4b4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5_material
        objectName: "tnnl_w5"
        frameMaps: [{ colorMap: images_tnnl_w5_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5b_material
        objectName: "tnnl_w5b"
        frameMaps: [{ colorMap: images_tnnl_w5b_png_texture }]
    }
    BrushMaterial {
        id: c2a5mound_material
        objectName: "c2a5mound"
        frameMaps: [{ colorMap: images_c2a5mound_png_texture }]
    }
    WaterMaterial {
        id: _watergreen_material
        objectName: "!watergreen"
        colorMap: images__watergreen_png_texture
        waterColor: "#212910"
    }
    BrushMaterial {
        id: _0_fifts_lght5_material
        objectName: "+0~fifts_lght5"
        frameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
    }
    BrushMaterial {
        id: _0crete2_flr5_material
        objectName: "-0crete2_flr5"
        frameMaps: [{ colorMap: images__0crete2_flr5_png_texture }]
    }
    BrushMaterial {
        id: _1out_w3_material
        objectName: "-1out_w3"
        frameMaps: [{ colorMap: images__1out_w3_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: c1a4tnnl1_material
        objectName: "c1a4tnnl1"
        frameMaps: [{ colorMap: images_c1a4tnnl1_png_texture }]
    }
    BrushMaterial {
        id: c2a3_door_material
        objectName: "c2a3_door"
        frameMaps: [{ colorMap: images_c2a3_door_png_texture }]
    }
    BrushMaterial {
        id: c2a3_gar1_material
        objectName: "c2a3_gar1"
        frameMaps: [{ colorMap: images_c2a3_gar1_png_texture }]
    }
    BrushMaterial {
        id: c2a3_gar2_material
        objectName: "c2a3_gar2"
        frameMaps: [{ colorMap: images_c2a3_gar2_png_texture }]
    }
    BrushMaterial {
        id: c2a3_gar3_material
        objectName: "c2a3_gar3"
        frameMaps: [{ colorMap: images_c2a3_gar3_png_texture }]
    }
    BrushMaterial {
        id: c2a4_vat2_material
        objectName: "c2a4_vat2"
        frameMaps: [{ colorMap: images_c2a4_vat2_png_texture }]
    }
    BrushMaterial {
        id: c2a4_vat4_material
        objectName: "c2a4_vat4"
        frameMaps: [{ colorMap: images_c2a4_vat4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5g_material
        objectName: "tnnl_w5g"
        frameMaps: [{ colorMap: images_tnnl_w5g_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w5b_material
        objectName: "c3a1_w5b"
        frameMaps: [{ colorMap: images_c3a1_w5b_png_texture }]
    }
    BrushMaterial {
        id: crete2_flr02_material
        objectName: "crete2_flr02"
        frameMaps: [{ colorMap: images_crete2_flr02_png_texture }]
    }
    BrushMaterial {
        id: crete3_wall02_material
        objectName: "crete3_wall02"
        frameMaps: [{ colorMap: images_crete3_wall02_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr01_material
        objectName: "crete4_flr01"
        frameMaps: [{ colorMap: images_crete4_flr01_png_texture }]
    }
    BrushMaterial {
        id: crete4_trd01_material
        objectName: "crete4_trd01"
        frameMaps: [{ colorMap: images_crete4_trd01_png_texture }]
    }
    BrushMaterial {
        id: cretecrumble2_material
        objectName: "cretecrumble2"
        frameMaps: [{ colorMap: images_cretecrumble2_png_texture }]
    }
    BrushMaterial {
        id: generic012_material
        objectName: "generic012"
        frameMaps: [{ colorMap: images_generic012_png_texture }]
    }
    BrushMaterial {
        id: generic014h_material
        objectName: "generic014h"
        frameMaps: [{ colorMap: images_generic014h_png_texture }]
    }
    BrushMaterial {
        id: generic48_material
        objectName: "generic48"
        frameMaps: [{ colorMap: images_generic48_png_texture }]
    }
    BrushMaterial {
        id: generic77_material
        objectName: "generic77"
        frameMaps: [{ colorMap: images_generic77_png_texture }]
    }
    BrushMaterial {
        id: generic_111d_material
        objectName: "generic_111d"
        frameMaps: [{ colorMap: images_generic_111d_png_texture }]
    }
    BrushMaterial {
        id: lab10_dr1a_material
        objectName: "lab10_dr1a"
        frameMaps: [{ colorMap: images_lab10_dr1a_png_texture }]
    }
    BrushMaterial {
        id: sign2_material
        objectName: "sign2"
        frameMaps: [{ colorMap: images_sign2_png_texture }]
    }
    BrushMaterial {
        id: generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: generic64_material
        objectName: "generic64"
        frameMaps: [{ colorMap: images_generic64_png_texture }]
    }
    BrushMaterial {
        id: _0genpipe1_material
        objectName: "-0genpipe1"
        frameMaps: [{ colorMap: images__0genpipe1_png_texture }]
    }
    BrushMaterial {
        id: _stairrail1_material
        objectName: "_stairrail1"
        frameMaps: [{ colorMap: images__stairrail1_png_texture }]
    }
    BrushMaterial {
        id: _spotyellow_material
        objectName: "~spotyellow"
        frameMaps: [{ colorMap: images__spotyellow_png_texture }]
    }
    BrushMaterial {
        id: _light5f_material
        objectName: "~light5f"
        frameMaps: [{ colorMap: images__light5f_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: c2a5mound2_material
        objectName: "c2a5mound2"
        frameMaps: [{ colorMap: images_c2a5mound2_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt4_material
        objectName: "+0~tnnl_lgt4"
        frameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
    }
    BrushMaterial {
        id: generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: ca1x_con1b_material
        objectName: "ca1x_con1b"
        frameMaps: [{ colorMap: images_ca1x_con1b_png_texture }]
    }
    BrushMaterial {
        id: emerglight_material
        objectName: "emerglight"
        frameMaps: [{ colorMap: images_emerglight_png_texture }]
    }
    BrushMaterial {
        id: _rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a5g
        objectName: "c2a5g"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a5g_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a5g2
                castsShadows: false
                objectName: "c2a5g"
                source: "meshes/c2a5g_mesh.mesh"
                materials: [
                    _waterblue_material,
                    _watergreen_material,
                    _0_fifts_lght5_material,
                    _0_generic86_material,
                    _0crete2_flr5_material,
                    _1out_w3_material,
                    babtech_dr4c_material,
                    c1a4tnnl1_material,
                    c2a3_door_material,
                    c2a3_gar1_material,
                    c2a3_gar2_material,
                    c2a3_gar3_material,
                    c2a4_vat2_material,
                    c2a4_vat4_material,
                    c2a5mound_material,
                    c3a1_w5b_material,
                    crete2_flr02_material,
                    crete3_wall02_material,
                    crete4_flr01_material,
                    crete4_trd01_material,
                    cretecrumble2_material,
                    generic012_material,
                    generic014h_material,
                    generic48_material,
                    generic77_material,
                    generic_111d_material,
                    lab10_dr1a_material,
                    lab1_cab2_material,
                    lab1_stair2b_material,
                    lab1_trim3_material,
                    out_dmp1a_material,
                    out_dmp1b_material,
                    out_dmp1c_material,
                    out_dmplid_material,
                    out_pav3_material,
                    out_roof3_material,
                    out_wall4b_material,
                    out_wall5_material,
                    out_wall6c2_material,
                    out_wall6d_material,
                    out_wall6g_material,
                    signc3a1_4a_material,
                    silo2_wet2_material,
                    silo2_wet4c_material,
                    stripes2_material,
                    stripes5_material,
                    tnnl_brd1b_material,
                    tnnl_c3d_material,
                    tnnl_flr6b_material,
                    tnnl_swr1_material,
                    tnnl_w4b_material,
                    tnnl_w4b4_material,
                    tnnl_w5_material,
                    tnnl_w5b_material,
                    tnnl_w5g_material,
                    _light5f_material,
                    black_material,
                    sky_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/c2a5mound2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a5mound2_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a5mound2_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/c2a5mound2_mesh125.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a5mound2_mesh125.mesh"
                castsShadows: false
                materials: [
                    c2a5mound2_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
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
                    lab1_cab2_material,
                    _spotyellow_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/generic46_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic46_mesh.mesh"
                castsShadows: false
                materials: [
                    generic46_material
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
                    babtech_dr4c_material,
                    ca1x_con1b_material,
                    emerglight_material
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
                    model10_generic46_material,
                    model10__rail1_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/_13_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_13_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_tnnl_lgt4_material,
                    generic014h_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/_14_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_14_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_tnnl_lgt4_material,
                    generic014h_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/_15_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_15_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_tnnl_lgt4_material,
                    generic014h_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/_16_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_16_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_tnnl_lgt4_material,
                    generic014h_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: MeshShape { source: "meshes/_17_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_17_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_tnnl_lgt4_material,
                    generic014h_material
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
                    out_pav3_material,
                    sign2_material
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
            position: Qt.vector3d(-30.09, -15.42, 2.73)
            shape: MeshShape { source: "meshes/_20_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_20_mesh.mesh"
                castsShadows: false
                materials: [
                    generic009_material,
                    generic64_material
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
            shape: MeshShape { source: "meshes/c3a1_w5b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_w5b_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_w5b_material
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
                    c3a1_w5b_material,
                    crete2_flr02_material,
                    cretecrumble2_material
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
                    c3a1_w5b_material,
                    crete2_flr02_material,
                    cretecrumble2_material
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
                    c3a1_w5b_material,
                    crete2_flr02_material,
                    cretecrumble2_material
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
                    c3a1_w5b_material,
                    crete2_flr02_material,
                    cretecrumble2_material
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
                    c3a1_w5b_material,
                    crete2_flr02_material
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
            shape: MeshShape { source: "meshes/_29_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_29_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_w5b_material,
                    crete2_flr02_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/crete2_flr02_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crete2_flr02_mesh.mesh"
                castsShadows: false
                materials: [
                    crete2_flr02_material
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
                    c3a1_w5b_material,
                    out_wall5_material,
                    tnnl_brd1b_material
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
                    _0genpipe1_material,
                    crete2_flr02_material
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
                    model33_generic46_material,
                    model33__rail1_material,
                    model33__stairrail1_material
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
                    model34_generic46_material,
                    model34__rail1_material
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
                    model35_generic46_material,
                    model35__rail1_material,
                    model35__stairrail1_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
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
                    out_dmp1a_material,
                    out_dmp1b_material,
                    out_dmp1c_material,
                    out_dmplid_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
            position: Qt.vector3d(-23.74, -17.04, -12.64)
            shape: MeshShape { source: "meshes/_53_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_53_mesh.mesh"
                castsShadows: false
                materials: [
                    model53_crete4_flr01_material,
                    model53_lab1_gdpnl5_material,
                    model53__tension4_material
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
                    cretecrumble2_material,
                    out_roof1_material,
                    out_wall3a_material,
                    out_wall3b_material,
                    out_wall3c_material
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
                    out_roof1_material,
                    out_wall3a_material,
                    out_wall3b_material,
                    out_wall3c_material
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
                    model56_aaatrigger_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            shape: MeshShape { source: "meshes/yellow_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/yellow_mesh.mesh"
                castsShadows: false
                materials: [
                    model57_yellow_material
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
                    _0_lab_crt1_material,
                    c2a4_cmp1_material,
                    c2a5button1_material,
                    c2a5button2_material,
                    c2a5g_map_material,
                    crate09b_material,
                    drkmtlt_bord11_material,
                    generic108a_material,
                    black_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: MeshShape { source: "meshes/yellow_mesh293.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/yellow_mesh293.mesh"
                castsShadows: false
                materials: [
                    model59_yellow_material
                ]
            }
        }
        Body {
            id: _60
            objectName: "_60"
            userData: world
            position: Qt.vector3d(-15.37, -13.4, -10.81)
            shape: MeshShape { source: "meshes/_60_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_60_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_drkmtls1_material,
                    drkmtlt_bord11_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            position: Qt.vector3d(-15.34, -13.41, -10.08)
            shape: MeshShape { source: "meshes/_61_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_61_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_drkmtls1_material,
                    drkmtlt_bord11_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            shape: MeshShape { source: "meshes/_0_fuse_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_fuse_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_fuse_material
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
                    babtech_ceil01_material,
                    c1a4tnnl1_material
                ]
            }
        }
        Body {
            id: _65
            objectName: "_65"
            userData: world
            shape: MeshShape { source: "meshes/c1a4tnnl1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4tnnl1_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4tnnl1_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            shape: MeshShape { source: "meshes/c1a4tnnl1_mesh313.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4tnnl1_mesh313.mesh"
                castsShadows: false
                materials: [
                    c1a4tnnl1_material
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
                    babtech_ceil01_material,
                    c1a4tnnl1_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: MeshShape { source: "meshes/c1a4tnnl1_mesh317.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4tnnl1_mesh317.mesh"
                castsShadows: false
                materials: [
                    model68_c1a4tnnl1_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: MeshShape { source: "meshes/c1a4tnnl1_mesh319.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4tnnl1_mesh319.mesh"
                castsShadows: false
                materials: [
                    model69_c1a4tnnl1_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            shape: MeshShape { source: "meshes/c1a4tnnl1_mesh321.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4tnnl1_mesh321.mesh"
                castsShadows: false
                materials: [
                    model70_c1a4tnnl1_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            shape: MeshShape { source: "meshes/generic101b2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic101b2_mesh.mesh"
                castsShadows: false
                materials: [
                    generic101b2_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            shape: MeshShape { source: "meshes/generic101b2_mesh327.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic101b2_mesh327.mesh"
                castsShadows: false
                materials: [
                    generic101b2_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            shape: MeshShape { source: "meshes/generic101b2_mesh329.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic101b2_mesh329.mesh"
                castsShadows: false
                materials: [
                    generic101b2_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            shape: MeshShape { source: "meshes/c3a1_w5b_mesh331.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_w5b_mesh331.mesh"
                castsShadows: false
                materials: [
                    model74_c3a1_w5b_material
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
            shape: MeshShape { source: "meshes/_76_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_76_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a3_gar3_material,
                    generic101b2_material
                ]
            }
        }
        Body {
            id: _77
            objectName: "_77"
            userData: world
            shape: MeshShape { source: "meshes/_77_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_77_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a3_gar3_material,
                    generic101b2_material
                ]
            }
        }
        Body {
            id: _78
            objectName: "_78"
            userData: world
            shape: MeshShape { source: "meshes/_78_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_78_mesh.mesh"
                castsShadows: false
                materials: [
                    model78_c2a3_gar3_material,
                    model78__ladder2_material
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
            shape: MeshShape { source: "meshes/generic101b2_mesh345.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic101b2_mesh345.mesh"
                castsShadows: false
                materials: [
                    generic101b2_material
                ]
            }
        }
        Body {
            id: _81
            objectName: "_81"
            userData: world
            shape: MeshShape { source: "meshes/generic101b2_mesh347.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic101b2_mesh347.mesh"
                castsShadows: false
                materials: [
                    generic101b2_material
                ]
            }
        }
        Body {
            id: _82
            objectName: "_82"
            userData: world
            shape: MeshShape { source: "meshes/generic101b2_mesh349.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic101b2_mesh349.mesh"
                castsShadows: false
                materials: [
                    model82_generic101b2_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
            userData: world
            shape: MeshShape { source: "meshes/c2a5mound_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a5mound_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a5mound_material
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
            shape: MeshShape { source: "meshes/lab1_brd3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_brd3_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_brd3_material
                ]
            }
        }
        Body {
            id: _86
            objectName: "_86"
            userData: world
            shape: MeshShape { source: "meshes/lab1_brd3_mesh359.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_brd3_mesh359.mesh"
                castsShadows: false
                materials: [
                    lab1_brd3_material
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
            shape: MeshShape { source: "meshes/_88_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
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
            shape: MeshShape { source: "meshes/c2a5mound_mesh365.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a5mound_mesh365.mesh"
                castsShadows: false
                materials: [
                    c2a5mound_material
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
            shape: ConvexHullShape { source: "meshes/_91_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_91_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _92
            objectName: "_92"
            userData: world
            shape: MeshShape { source: "meshes/_92_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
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
            shape: MeshShape { source: "meshes/_93_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_93_mesh.mesh"
                castsShadows: false
                materials: [
                    generic012_material,
                    tnnl_lgtbrd2_material,
                    trk2_back_material,
                    trk2_front_material,
                    trk2_hood_material,
                    trk2_roof_material,
                    trk2_side_material,
                    trk_seat_material,
                    trk_tread_material,
                    black_material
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
            position: Qt.vector3d(29.09, -17.56, -5.45)
            shape: MeshShape { source: "meshes/_95_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_95_mesh.mesh"
                castsShadows: false
                materials: [
                    generic012_material,
                    tnnl_lgtbrd2_material,
                    trk2_back_material,
                    trk2_front_material,
                    trk2_hood_material,
                    trk2_roof_material,
                    trk2_side_material,
                    trk_seat_material,
                    trk_tread_material,
                    black_material
                ]
            }
        }
        Body {
            id: _96
            objectName: "_96"
            userData: world
            position: Qt.vector3d(16.32, -18.24, -13.04)
            shape: MeshShape { source: "meshes/_96_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_96_mesh.mesh"
                castsShadows: false
                materials: [
                    generic012_material,
                    tnnl_lgtbrd2_material,
                    trk2_back_material,
                    trk2_front_material,
                    trk2_hood_material,
                    trk2_roof_material,
                    trk2_side_material,
                    trk_seat_material,
                    trk_tread_material,
                    black_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
                ]
            }
        }
        Body {
            id: _99
            objectName: "_99"
            userData: world
            shape: MeshShape { source: "meshes/crete4_flr01_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crete4_flr01_mesh.mesh"
                castsShadows: false
                materials: [
                    crete4_flr01_material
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
            shape: MeshShape { source: "meshes/_101_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_101_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_tnnl_lgt4_material,
                    generic014h_material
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
                    _0_tnnl_lgt4_material,
                    generic014h_material
                ]
            }
        }
        Body {
            id: _103
            objectName: "_103"
            userData: world
            shape: MeshShape { source: "meshes/_103_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_103_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_tnnl_lgt4_material,
                    generic014h_material
                ]
            }
        }
        Body {
            id: _104
            objectName: "_104"
            userData: world
            shape: MeshShape { source: "meshes/_104_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_104_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_tnnl_lgt4_material,
                    generic014h_material
                ]
            }
        }
        Body {
            id: _105
            objectName: "_105"
            userData: world
            shape: MeshShape { source: "meshes/_105_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_105_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_tnnl_lgt4_material,
                    generic014h_material
                ]
            }
        }
        Body {
            id: _106
            objectName: "_106"
            userData: world
            shape: MeshShape { source: "meshes/_106_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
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
            shape: MeshShape { source: "meshes/_108_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_108_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a5g_sign1_material,
                    out_wall6c2_material,
                    out_wall6d_material
                ]
            }
        }
        Body {
            id: _109
            objectName: "_109"
            userData: world
            shape: MeshShape { source: "meshes/_109_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_109_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a5g_sign1_material,
                    out_wall6c2_material,
                    out_wall6d_material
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
            shape: MeshShape { source: "meshes/_111_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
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
            shape: MeshShape { source: "meshes/_112_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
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
            shape: MeshShape { source: "meshes/_113_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_113_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
    }

    // Animations:
}
