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

    // Resources
    Texture {
        id: images_c1a0_c1_png_texture
        objectName: "images/c1a0_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_c1.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    Texture {
        id: images__a_lab1_sw1_png_texture
        objectName: "images/+a~lab1_sw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~lab1_sw1.png"
    }
    Texture {
        id: images_ca1x_monside_png_texture
        objectName: "images/ca1x_monside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_monside.png"
    }
    Texture {
        id: images_lab1_b4_png_texture
        objectName: "images/lab1_b4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_b4.png"
    }
    Texture {
        id: images_drkmtl_scrn3_png_texture
        objectName: "images/drkmtl_scrn3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtl_scrn3.png"
    }
    Texture {
        id: images_out_dmplid_png_texture
        objectName: "images/out_dmplid.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_dmplid.png"
    }
    Texture {
        id: images_c1a1sign3_png_texture
        objectName: "images/c1a1sign3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1sign3.png"
    }
    Texture {
        id: images_glass_bright_png_texture
        objectName: "images/glass_bright.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glass_bright.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_c1a0_labw7_png_texture
        objectName: "images/c1a0_labw7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labw7.png"
    }
    Texture {
        id: images__gratestep2_png_texture
        objectName: "images/_gratestep2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_gratestep2.png"
    }
    Texture {
        id: images__spotblue_png_texture
        objectName: "images/~spotblue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotblue.png"
    }
    Texture {
        id: images_c1a0b_dr3a_png_texture
        objectName: "images/c1a0b_dr3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0b_dr3a.png"
    }
    Texture {
        id: images_c2a4x_c1_png_texture
        objectName: "images/c2a4x_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_c1.png"
    }
    Texture {
        id: images__spotyellow_png_texture
        objectName: "images/~spotyellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotyellow.png"
    }
    Texture {
        id: images_c1a0_labw8_png_texture
        objectName: "images/c1a0_labw8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labw8.png"
    }
    Texture {
        id: images_fifties_dr4b_png_texture
        objectName: "images/fifties_dr4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr4b.png"
    }
    Texture {
        id: images_c1a0b_dr4b_png_texture
        objectName: "images/c1a0b_dr4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0b_dr4b.png"
    }
    Texture {
        id: images_c1a0b_dr4_png_texture
        objectName: "images/c1a0b_dr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0b_dr4.png"
    }
    Texture {
        id: images_lab5_c2b_png_texture
        objectName: "images/lab5_c2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab5_c2b.png"
    }
    Texture {
        id: images__a_light3a_png_texture
        objectName: "images/+a~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light3a.png"
    }
    Texture {
        id: images_litepanel1_png_texture
        objectName: "images/litepanel1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/litepanel1.png"
    }
    Texture {
        id: images_c1a1_w1b_png_texture
        objectName: "images/c1a1_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1b.png"
    }
    Texture {
        id: images__0_fifts_lght01_png_texture
        objectName: "images/+0~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght01.png"
    }
    Texture {
        id: images_generic46_png_texture
        objectName: "images/generic46.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic46.png"
    }
    Texture {
        id: images_generic69_png_texture
        objectName: "images/generic69.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic69.png"
    }
    Texture {
        id: images_c1a0_w1d1_png_texture
        objectName: "images/c1a0_w1d1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_w1d1.png"
    }
    Texture {
        id: images__a_fifts_lght4_png_texture
        objectName: "images/+a~fifts_lght4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght4.png"
    }
    Texture {
        id: images_generic108a_png_texture
        objectName: "images/generic108a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic108a.png"
    }
    Texture {
        id: images_drkmtlt_ceil01b_png_texture
        objectName: "images/drkmtlt_ceil01b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_ceil01b.png"
    }
    Texture {
        id: images_c1a0b_dr4a_png_texture
        objectName: "images/c1a0b_dr4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0b_dr4a.png"
    }
    Texture {
        id: images_prefab_pot1_png_texture
        objectName: "images/prefab_pot1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/prefab_pot1.png"
    }
    Texture {
        id: images_table2_png_texture
        objectName: "images/table2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/table2.png"
    }
    Texture {
        id: images_fifties_cmp3c_png_texture
        objectName: "images/fifties_cmp3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3c.png"
    }
    Texture {
        id: images_pfab_bks1b_png_texture
        objectName: "images/pfab_bks1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_bks1b.png"
    }
    Texture {
        id: images_pfab_bks1a_png_texture
        objectName: "images/pfab_bks1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_bks1a.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_c1a1_flr1_png_texture
        objectName: "images/c1a1_flr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr1.png"
    }
    Texture {
        id: images_flatbed_bumper_png_texture
        objectName: "images/flatbed_bumper.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_bumper.png"
    }
    Texture {
        id: images_generic015v2_png_texture
        objectName: "images/generic015v2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v2.png"
    }
    Texture {
        id: images_lab1_w1_png_texture
        objectName: "images/lab1_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w1.png"
    }
    Texture {
        id: images__0_fifts_lght4_png_texture
        objectName: "images/+0~fifts_lght4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght4.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_c1a0_wdsign_png_texture
        objectName: "images/c1a0_wdsign.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_wdsign.png"
    }
    Texture {
        id: images_signc1a1_1_png_texture
        objectName: "images/signc1a1_1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/signc1a1_1.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images_c2a4c2_png_texture
        objectName: "images/c2a4c2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4c2.png"
    }
    Texture {
        id: images_fifties_wall12d_png_texture
        objectName: "images/fifties_wall12d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_wall12d.png"
    }
    Texture {
        id: images_fiftsfile1_png_texture
        objectName: "images/fiftsfile1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fiftsfile1.png"
    }
    Texture {
        id: images_paper1_png_texture
        objectName: "images/paper1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/paper1.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images_lab1_w3_png_texture
        objectName: "images/lab1_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w3.png"
    }
    Texture {
        id: images__0_metalstch2_png_texture
        objectName: "images/+0~metalstch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~metalstch2.png"
    }
    Texture {
        id: images_c1a1_w1_png_texture
        objectName: "images/c1a1_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1.png"
    }
    Texture {
        id: images__0_light5a_png_texture
        objectName: "images/+0~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light5a.png"
    }
    Texture {
        id: images__0_lab_crt2_png_texture
        objectName: "images/+0~lab_crt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab_crt2.png"
    }
    Texture {
        id: images_lab1_door2a_png_texture
        objectName: "images/lab1_door2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_door2a.png"
    }
    Texture {
        id: images_c1a1_flr2a_png_texture
        objectName: "images/c1a1_flr2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr2a.png"
    }
    Texture {
        id: images_c1a1dooredge_png_texture
        objectName: "images/c1a1dooredge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1dooredge.png"
    }
    Texture {
        id: images_generic67_png_texture
        objectName: "images/generic67.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic67.png"
    }
    Texture {
        id: images_lab1_gear3_png_texture
        objectName: "images/lab1_gear3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gear3.png"
    }
    Texture {
        id: images__a_fifts_lght01_png_texture
        objectName: "images/+a~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght01.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images__1c2a4e_w1_png_texture
        objectName: "images/-1c2a4e_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-1c2a4e_w1.png"
    }
    Texture {
        id: images_lab1_comp10a_png_texture
        objectName: "images/lab1_comp10a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp10a.png"
    }
    Texture {
        id: images__0lab1_comp10c_png_texture
        objectName: "images/+0lab1_comp10c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_comp10c.png"
    }
    Texture {
        id: images_lab1_gear2_png_texture
        objectName: "images/lab1_gear2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gear2.png"
    }
    Texture {
        id: images__0lab1_comp10b_png_texture
        objectName: "images/+0lab1_comp10b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_comp10b.png"
    }
    Texture {
        id: images_c2a4x_c3_png_texture
        objectName: "images/c2a4x_c3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_c3.png"
    }
    Texture {
        id: images_c2a4e_w1b_png_texture
        objectName: "images/c2a4e_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4e_w1b.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images_c1a1sign2a_png_texture
        objectName: "images/c1a1sign2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1sign2a.png"
    }
    Texture {
        id: images_lab1_map1_png_texture
        objectName: "images/lab1_map1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_map1.png"
    }
    Texture {
        id: images_c1a1sign2b_png_texture
        objectName: "images/c1a1sign2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1sign2b.png"
    }
    Texture {
        id: images_lab1_map2_png_texture
        objectName: "images/lab1_map2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_map2.png"
    }
    Texture {
        id: images__0drkmtl_scrn_png_texture
        objectName: "images/+0drkmtl_scrn.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0drkmtl_scrn.png"
    }
    Texture {
        id: images__0_lab_crt8_png_texture
        objectName: "images/+0~lab_crt8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab_crt8.png"
    }
    Texture {
        id: images_duct_wall02_png_texture
        objectName: "images/duct_wall02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_wall02.png"
    }
    Texture {
        id: images_c1a0_labw6_png_texture
        objectName: "images/c1a0_labw6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labw6.png"
    }
    Texture {
        id: images_c1a0_w1d5_png_texture
        objectName: "images/c1a0_w1d5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_w1d5.png"
    }
    Texture {
        id: images_c1a1w1d_png_texture
        objectName: "images/c1a1w1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1d.png"
    }
    Texture {
        id: images_generic028_png_texture
        objectName: "images/generic028.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028.png"
    }
    Texture {
        id: images_lab1_comp3d_png_texture
        objectName: "images/lab1_comp3d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3d.png"
    }
    Texture {
        id: images__0_c2a4_wav_png_texture
        objectName: "images/+0~c2a4_wav.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~c2a4_wav.png"
    }
    Texture {
        id: images__0fiftsstch4_png_texture
        objectName: "images/+0fiftsstch4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0fiftsstch4.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images_c1a0_labglu_png_texture
        objectName: "images/c1a0_labglu.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labglu.png"
    }
    Texture {
        id: images__lab_crt9a_png_texture
        objectName: "images/~lab_crt9a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab_crt9a.png"
    }
    Texture {
        id: images_c1a0_labw4_png_texture
        objectName: "images/c1a0_labw4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labw4.png"
    }
    Texture {
        id: images__lab_crt9b_png_texture
        objectName: "images/~lab_crt9b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab_crt9b.png"
    }
    Texture {
        id: images_picture4_png_texture
        objectName: "images/picture4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/picture4.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images__lab_crt9c_png_texture
        objectName: "images/~lab_crt9c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab_crt9c.png"
    }
    Texture {
        id: images_fifties_mon1b_png_texture
        objectName: "images/fifties_mon1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_mon1b.png"
    }
    Texture {
        id: images_lab1_panel1d_png_texture
        objectName: "images/lab1_panel1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel1d.png"
    }
    Texture {
        id: images_duct_vnt_png_texture
        objectName: "images/duct_vnt.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_vnt.png"
    }
    Texture {
        id: images_picture5_png_texture
        objectName: "images/picture5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/picture5.png"
    }
    Texture {
        id: images_generic015v_png_texture
        objectName: "images/generic015v.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v.png"
    }
    Texture {
        id: images__lab1_comp3f_png_texture
        objectName: "images/~lab1_comp3f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp3f.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images_paper8_png_texture
        objectName: "images/paper8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/paper8.png"
    }
    Texture {
        id: images_lab1_comp10f_png_texture
        objectName: "images/lab1_comp10f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp10f.png"
    }
    Texture {
        id: images_lab1_comp3e_png_texture
        objectName: "images/lab1_comp3e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3e.png"
    }
    Texture {
        id: images_lab1_comp7_png_texture
        objectName: "images/lab1_comp7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp7.png"
    }
    Texture {
        id: images_poster13_png_texture
        objectName: "images/poster13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/poster13.png"
    }
    Texture {
        id: images_c1a0_labw5_png_texture
        objectName: "images/c1a0_labw5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labw5.png"
    }
    Texture {
        id: images__0_lab1_cmp1_png_texture
        objectName: "images/+0~lab1_cmp1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab1_cmp1.png"
    }
    Texture {
        id: images__lab1_comp8b_png_texture
        objectName: "images/~lab1_comp8b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp8b.png"
    }
    Texture {
        id: images_lab1_comp3a_png_texture
        objectName: "images/lab1_comp3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3a.png"
    }
    Texture {
        id: images_poster15_png_texture
        objectName: "images/poster15.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/poster15.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images_c1a1_flr2c_png_texture
        objectName: "images/c1a1_flr2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr2c.png"
    }
    Texture {
        id: images_c1a0_labflre_png_texture
        objectName: "images/c1a0_labflre.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labflre.png"
    }
    Texture {
        id: images__0c2a4e_w1_png_texture
        objectName: "images/-0c2a4e_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c2a4e_w1.png"
    }
    Texture {
        id: images_c1a0_wx_png_texture
        objectName: "images/c1a0_wx.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_wx.png"
    }
    Texture {
        id: images__a_generic85_png_texture
        objectName: "images/+a~generic85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic85.png"
    }
    Texture {
        id: images__0_lab1_cmp2_png_texture
        objectName: "images/+0~lab1_cmp2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab1_cmp2.png"
    }
    Texture {
        id: images_tnnl_flr1a_png_texture
        objectName: "images/tnnl_flr1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr1a.png"
    }
    Texture {
        id: images_lab1_c4d2_png_texture
        objectName: "images/lab1_c4d2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_c4d2.png"
    }
    Texture {
        id: images_basetrim02_png_texture
        objectName: "images/basetrim02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim02.png"
    }
    Texture {
        id: images_c1a0_w1d2_png_texture
        objectName: "images/c1a0_w1d2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_w1d2.png"
    }
    Texture {
        id: images__afiftsstch4_png_texture
        objectName: "images/+afiftsstch4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+afiftsstch4.png"
    }
    Texture {
        id: images__0_generic85_png_texture
        objectName: "images/+0~generic85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic85.png"
    }
    Texture {
        id: images_glass_med_png_texture
        objectName: "images/glass_med.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glass_med.png"
    }
    Texture {
        id: images_poster12_png_texture
        objectName: "images/poster12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/poster12.png"
    }
    Texture {
        id: images_c1a1_flr2b_png_texture
        objectName: "images/c1a1_flr2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr2b.png"
    }
    Texture {
        id: images_lab1_panel2_png_texture
        objectName: "images/lab1_panel2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel2.png"
    }
    Texture {
        id: images__0_light3a_png_texture
        objectName: "images/+0~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light3a.png"
    }
    Texture {
        id: images__0_lab1_sw1_png_texture
        objectName: "images/+0~lab1_sw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab1_sw1.png"
    }
    Texture {
        id: images__a_generic86r_png_texture
        objectName: "images/+a~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86r.png"
    }
    Texture {
        id: images__a_metalstch2_png_texture
        objectName: "images/+a~metalstch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~metalstch2.png"
    }
    Texture {
        id: images__a_light5a_png_texture
        objectName: "images/+a~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light5a.png"
    }
    Texture {
        id: images__amedkit_png_texture
        objectName: "images/+amedkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+amedkit.png"
    }
    BrushMaterial {
        id: model43_glass_bright_material
        objectName: "glass_bright"
        alphaBlend: true
        frameMaps: [{ colorMap: images_glass_bright_png_texture }]
    }
    BrushMaterial {
        id: model44_glass_bright_material
        objectName: "glass_bright"
        alphaBlend: true
        frameMaps: [{ colorMap: images_glass_bright_png_texture }]
    }
    BrushMaterial {
        id: model45_glass_bright_material
        objectName: "glass_bright"
        alphaBlend: true
        frameMaps: [{ colorMap: images_glass_bright_png_texture }]
    }
    BrushMaterial {
        id: model46_glass_bright_material
        objectName: "glass_bright"
        alphaBlend: true
        frameMaps: [{ colorMap: images_glass_bright_png_texture }]
    }
    BrushMaterial {
        id: model47__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model48__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model49__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model50__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model51__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model52__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model53__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model72_glass_med_material
        objectName: "glass_med"
        alphaBlend: true
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model73_glass_med_material
        objectName: "glass_med"
        alphaBlend: true
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: lab1_door2a_material
        objectName: "lab1_door2a"
        frameMaps: [{ colorMap: images_lab1_door2a_png_texture }]
    }
    BrushMaterial {
        id: picture5_material
        objectName: "picture5"
        frameMaps: [{ colorMap: images_picture5_png_texture }]
    }
    BrushMaterial {
        id: c2a4e_w1b_material
        objectName: "c2a4e_w1b"
        frameMaps: [{ colorMap: images_c2a4e_w1b_png_texture }]
    }
    BrushMaterial {
        id: c1a1dooredge_material
        objectName: "c1a1dooredge"
        frameMaps: [{ colorMap: images_c1a1dooredge_png_texture }]
    }
    BrushMaterial {
        id: lab1_gear3_material
        objectName: "lab1_gear3"
        frameMaps: [{ colorMap: images_lab1_gear3_png_texture }]
    }
    BrushMaterial {
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
    }
    BrushMaterial {
        id: picture4_material
        objectName: "picture4"
        frameMaps: [{ colorMap: images_picture4_png_texture }]
    }
    BrushMaterial {
        id: _0_lab_crt2_material
        objectName: "+0~lab_crt2"
        interpolateFrames: false
        frameMaps: [{ colorMap: images__0_lab_crt2_png_texture }]
        frameCount: 4
        frameDuration: 100
    }
    BrushMaterial {
        id: prefab_pot1_material
        objectName: "prefab_pot1"
        frameMaps: [{ colorMap: images_prefab_pot1_png_texture }]
    }
    BrushMaterial {
        id: _0fiftsstch4_material
        objectName: "+0fiftsstch4"
        frameMaps: [{ colorMap: images__0fiftsstch4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__afiftsstch4_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1d_material
        objectName: "c1a1w1d"
        frameMaps: [{ colorMap: images_c1a1w1d_png_texture }]
    }
    BrushMaterial {
        id: _afiftsstch4_material
        objectName: "+afiftsstch4"
        frameMaps: [{ colorMap: images__afiftsstch4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0fiftsstch4_png_texture }]
    }
    BrushMaterial {
        id: c1a1_w1b_material
        objectName: "c1a1_w1b"
        frameMaps: [{ colorMap: images_c1a1_w1b_png_texture }]
    }
    BrushMaterial {
        id: poster12_material
        objectName: "poster12"
        frameMaps: [{ colorMap: images_poster12_png_texture }]
    }
    BrushMaterial {
        id: lab1_gear2_material
        objectName: "lab1_gear2"
        frameMaps: [{ colorMap: images_lab1_gear2_png_texture }]
    }
    BrushMaterial {
        id: poster13_material
        objectName: "poster13"
        frameMaps: [{ colorMap: images_poster13_png_texture }]
    }
    BrushMaterial {
        id: c1a0b_dr4a_material
        objectName: "c1a0b_dr4a"
        frameMaps: [{ colorMap: images_c1a0b_dr4a_png_texture }]
    }
    BrushMaterial {
        id: paper8_material
        objectName: "paper8"
        frameMaps: [{ colorMap: images_paper8_png_texture }]
    }
    BrushMaterial {
        id: c1a0b_dr4b_material
        objectName: "c1a0b_dr4b"
        frameMaps: [{ colorMap: images_c1a0b_dr4b_png_texture }]
    }
    BrushMaterial {
        id: poster15_material
        objectName: "poster15"
        frameMaps: [{ colorMap: images_poster15_png_texture }]
    }
    BrushMaterial {
        id: c1a0b_dr3a_material
        objectName: "c1a0b_dr3a"
        frameMaps: [{ colorMap: images_c1a0b_dr3a_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght01_material
        objectName: "+0~fifts_lght01"
        frameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    BrushMaterial {
        id: c1a0_w1d5_material
        objectName: "c1a0_w1d5"
        frameMaps: [{ colorMap: images_c1a0_w1d5_png_texture }]
    }
    BrushMaterial {
        id: c1a1_flr2b_material
        objectName: "c1a1_flr2b"
        frameMaps: [{ colorMap: images_c1a1_flr2b_png_texture }]
    }
    BrushMaterial {
        id: lab1_c4d2_material
        objectName: "lab1_c4d2"
        frameMaps: [{ colorMap: images_lab1_c4d2_png_texture }]
    }
    BrushMaterial {
        id: c1a0_wx_material
        objectName: "c1a0_wx"
        frameMaps: [{ colorMap: images_c1a0_wx_png_texture }]
    }
    BrushMaterial {
        id: c1a1_flr2c_material
        objectName: "c1a1_flr2c"
        frameMaps: [{ colorMap: images_c1a1_flr2c_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel2_material
        objectName: "lab1_panel2"
        frameMaps: [{ colorMap: images_lab1_panel2_png_texture }]
    }
    BrushMaterial {
        id: basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: _a_generic85_material
        objectName: "+a~generic85"
        frameMaps: [{ colorMap: images__a_generic85_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_generic85_png_texture }]
    }
    BrushMaterial {
        id: _0_generic85_material
        objectName: "+0~generic85"
        frameMaps: [{ colorMap: images__0_generic85_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic85_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel1d_material
        objectName: "lab1_panel1d"
        frameMaps: [{ colorMap: images_lab1_panel1d_png_texture }]
    }
    BrushMaterial {
        id: litepanel1_material
        objectName: "litepanel1"
        frameMaps: [{ colorMap: images_litepanel1_png_texture }]
    }
    BrushMaterial {
        id: _0_c2a4_wav_material
        objectName: "+0~c2a4_wav"
        frameMaps: [{ colorMap: images__0_c2a4_wav_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: generic69_material
        objectName: "generic69"
        frameMaps: [{ colorMap: images_generic69_png_texture }]
    }
    BrushMaterial {
        id: c1a0_w1d1_material
        objectName: "c1a0_w1d1"
        frameMaps: [{ colorMap: images_c1a0_w1d1_png_texture }]
    }
    BrushMaterial {
        id: generic108a_material
        objectName: "generic108a"
        frameMaps: [{ colorMap: images_generic108a_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_ceil01b_material
        objectName: "drkmtlt_ceil01b"
        frameMaps: [{ colorMap: images_drkmtlt_ceil01b_png_texture }]
    }
    BrushMaterial {
        id: _a_light3a_material
        objectName: "+a~light3a"
        frameMaps: [{ colorMap: images__a_light3a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_light3a_png_texture }]
    }
    BrushMaterial {
        id: table2_material
        objectName: "table2"
        frameMaps: [{ colorMap: images_table2_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: pfab_bks1b_material
        objectName: "pfab_bks1b"
        frameMaps: [{ colorMap: images_pfab_bks1b_png_texture }]
    }
    BrushMaterial {
        id: pfab_bks1a_material
        objectName: "pfab_bks1a"
        frameMaps: [{ colorMap: images_pfab_bks1a_png_texture }]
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
    BrushMaterial {
        id: c1a1_flr1_material
        objectName: "c1a1_flr1"
        frameMaps: [{ colorMap: images_c1a1_flr1_png_texture }]
    }
    BrushMaterial {
        id: flatbed_bumper_material
        objectName: "flatbed_bumper"
        frameMaps: [{ colorMap: images_flatbed_bumper_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3a_material
        objectName: "lab1_comp3a"
        frameMaps: [{ colorMap: images_lab1_comp3a_png_texture }]
    }
    BrushMaterial {
        id: _0c2a4e_w1_material
        objectName: "-0c2a4e_w1"
        frameMaps: [{ colorMap: images__0c2a4e_w1_png_texture }]
    }
    BrushMaterial {
        id: c1a0_w1d2_material
        objectName: "c1a0_w1d2"
        frameMaps: [{ colorMap: images_c1a0_w1d2_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labflre_material
        objectName: "c1a0_labflre"
        frameMaps: [{ colorMap: images_c1a0_labflre_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr1a_material
        objectName: "tnnl_flr1a"
        frameMaps: [{ colorMap: images_tnnl_flr1a_png_texture }]
    }
    BrushMaterial {
        id: _0_lab1_cmp2_material
        objectName: "+0~lab1_cmp2"
        frameMaps: [{ colorMap: images__0_lab1_cmp2_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: lab1_comp3d_material
        objectName: "lab1_comp3d"
        frameMaps: [{ colorMap: images_lab1_comp3d_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labglu_material
        objectName: "c1a0_labglu"
        frameMaps: [{ colorMap: images_c1a0_labglu_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labw4_material
        objectName: "c1a0_labw4"
        frameMaps: [{ colorMap: images_c1a0_labw4_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labw6_material
        objectName: "c1a0_labw6"
        frameMaps: [{ colorMap: images_c1a0_labw6_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp3f_material
        objectName: "~lab1_comp3f"
        frameMaps: [{ colorMap: images__lab1_comp3f_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3e_material
        objectName: "lab1_comp3e"
        frameMaps: [{ colorMap: images_lab1_comp3e_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp8b_material
        objectName: "~lab1_comp8b"
        frameMaps: [{ colorMap: images__lab1_comp8b_png_texture }]
    }
    BrushMaterial {
        id: generic015v2_material
        objectName: "generic015v2"
        frameMaps: [{ colorMap: images_generic015v2_png_texture }]
    }
    BrushMaterial {
        id: _0_lab1_cmp1_material
        objectName: "+0~lab1_cmp1"
        frameMaps: [{ colorMap: images__0_lab1_cmp1_png_texture }]
        frameCount: 8
        frameDuration: 100
    }
    BrushMaterial {
        id: c1a0_labw5_material
        objectName: "c1a0_labw5"
        frameMaps: [{ colorMap: images_c1a0_labw5_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp7_material
        objectName: "lab1_comp7"
        frameMaps: [{ colorMap: images_lab1_comp7_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp10f_material
        objectName: "lab1_comp10f"
        frameMaps: [{ colorMap: images_lab1_comp10f_png_texture }]
    }
    BrushMaterial {
        id: _light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: generic015v_material
        objectName: "generic015v"
        frameMaps: [{ colorMap: images_generic015v_png_texture }]
    }
    BrushMaterial {
        id: duct_vnt_material
        objectName: "duct_vnt"
        frameMaps: [{ colorMap: images_duct_vnt_png_texture }]
    }
    BrushMaterial {
        id: fifties_mon1b_material
        objectName: "fifties_mon1b"
        frameMaps: [{ colorMap: images_fifties_mon1b_png_texture }]
    }
    BrushMaterial {
        id: _lab_crt9c_material
        objectName: "~lab_crt9c"
        frameMaps: [{ colorMap: images__lab_crt9c_png_texture }]
    }
    BrushMaterial {
        id: _lab_crt9b_material
        objectName: "~lab_crt9b"
        frameMaps: [{ colorMap: images__lab_crt9b_png_texture }]
    }
    BrushMaterial {
        id: _lab_crt9a_material
        objectName: "~lab_crt9a"
        frameMaps: [{ colorMap: images__lab_crt9a_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: lab1_w1_material
        objectName: "lab1_w1"
        frameMaps: [{ colorMap: images_lab1_w1_png_texture }]
    }
    BrushMaterial {
        id: c1a1sign2b_material
        objectName: "c1a1sign2b"
        frameMaps: [{ colorMap: images_c1a1sign2b_png_texture }]
    }
    BrushMaterial {
        id: lab1_map2_material
        objectName: "lab1_map2"
        frameMaps: [{ colorMap: images_lab1_map2_png_texture }]
    }
    BrushMaterial {
        id: _0drkmtl_scrn_material
        objectName: "+0drkmtl_scrn"
        interpolateFrames: false
        frameMaps: [{ colorMap: images__0drkmtl_scrn_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: _0_lab_crt8_material
        objectName: "+0~lab_crt8"
        interpolateFrames: false
        frameMaps: [{ colorMap: images__0_lab_crt8_png_texture }]
        frameCount: 2
        frameDuration: 100
    }
    BrushMaterial {
        id: duct_wall02_material
        objectName: "duct_wall02"
        frameMaps: [{ colorMap: images_duct_wall02_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght4_material
        objectName: "+0~fifts_lght4"
        frameMaps: [{ colorMap: images__0_fifts_lght4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght4_png_texture }]
    }
    BrushMaterial {
        id: c1a0_wdsign_material
        objectName: "c1a0_wdsign"
        frameMaps: [{ colorMap: images_c1a0_wdsign_png_texture }]
    }
    BrushMaterial {
        id: signc1a1_1_material
        objectName: "signc1a1_1"
        frameMaps: [{ colorMap: images_signc1a1_1_png_texture }]
    }
    BrushMaterial {
        id: c2a4c2_material
        objectName: "c2a4c2"
        frameMaps: [{ colorMap: images_c2a4c2_png_texture }]
    }
    BrushMaterial {
        id: fifties_wall12d_material
        objectName: "fifties_wall12d"
        frameMaps: [{ colorMap: images_fifties_wall12d_png_texture }]
    }
    BrushMaterial {
        id: fiftsfile1_material
        objectName: "fiftsfile1"
        frameMaps: [{ colorMap: images_fiftsfile1_png_texture }]
    }
    BrushMaterial {
        id: paper1_material
        objectName: "paper1"
        frameMaps: [{ colorMap: images_paper1_png_texture }]
    }
    BrushMaterial {
        id: lab1_map1_material
        objectName: "lab1_map1"
        frameMaps: [{ colorMap: images_lab1_map1_png_texture }]
    }
    BrushMaterial {
        id: lab1_w3_material
        objectName: "lab1_w3"
        frameMaps: [{ colorMap: images_lab1_w3_png_texture }]
    }
    BrushMaterial {
        id: _0_metalstch2_material
        objectName: "+0~metalstch2"
        frameMaps: [{ colorMap: images__0_metalstch2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_metalstch2_png_texture }]
    }
    BrushMaterial {
        id: c1a1_w1_material
        objectName: "c1a1_w1"
        frameMaps: [{ colorMap: images_c1a1_w1_png_texture }]
    }
    BrushMaterial {
        id: _0_light5a_material
        objectName: "+0~light5a"
        frameMaps: [{ colorMap: images__0_light5a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light5a_png_texture }]
    }
    BrushMaterial {
        id: c1a1_flr2a_material
        objectName: "c1a1_flr2a"
        frameMaps: [{ colorMap: images_c1a1_flr2a_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr4b_material
        objectName: "fifties_dr4b"
        frameMaps: [{ colorMap: images_fifties_dr4b_png_texture }]
    }
    BrushMaterial {
        id: _a_lab1_sw1_material
        objectName: "+a~lab1_sw1"
        frameMaps: [{ colorMap: images__a_lab1_sw1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_lab1_sw1_png_texture }]
    }
    BrushMaterial {
        id: ca1x_monside_material
        objectName: "ca1x_monside"
        frameMaps: [{ colorMap: images_ca1x_monside_png_texture }]
    }
    BrushMaterial {
        id: lab1_b4_material
        objectName: "lab1_b4"
        frameMaps: [{ colorMap: images_lab1_b4_png_texture }]
    }
    BrushMaterial {
        id: drkmtl_scrn3_material
        objectName: "drkmtl_scrn3"
        frameMaps: [{ colorMap: images_drkmtl_scrn3_png_texture }]
    }
    BrushMaterial {
        id: out_dmplid_material
        objectName: "out_dmplid"
        frameMaps: [{ colorMap: images_out_dmplid_png_texture }]
    }
    BrushMaterial {
        id: c1a1sign3_material
        objectName: "c1a1sign3"
        frameMaps: [{ colorMap: images_c1a1sign3_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labw7_material
        objectName: "c1a0_labw7"
        frameMaps: [{ colorMap: images_c1a0_labw7_png_texture }]
    }
    BrushMaterial {
        id: c1a0_c1_material
        objectName: "c1a0_c1"
        frameMaps: [{ colorMap: images_c1a0_c1_png_texture }]
    }
    BrushMaterial {
        id: _spotblue_material
        objectName: "~spotblue"
        frameMaps: [{ colorMap: images__spotblue_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_c1_material
        objectName: "c2a4x_c1"
        frameMaps: [{ colorMap: images_c2a4x_c1_png_texture }]
    }
    BrushMaterial {
        id: _spotyellow_material
        objectName: "~spotyellow"
        frameMaps: [{ colorMap: images__spotyellow_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labw8_material
        objectName: "c1a0_labw8"
        frameMaps: [{ colorMap: images_c1a0_labw8_png_texture }]
    }
    BrushMaterial {
        id: generic67_material
        objectName: "generic67"
        frameMaps: [{ colorMap: images_generic67_png_texture }]
    }
    BrushMaterial {
        id: c1a0b_dr4_material
        objectName: "c1a0b_dr4"
        frameMaps: [{ colorMap: images_c1a0b_dr4_png_texture }]
    }
    BrushMaterial {
        id: lab5_c2b_material
        objectName: "lab5_c2b"
        frameMaps: [{ colorMap: images_lab5_c2b_png_texture }]
    }
    BrushMaterial {
        id: _a_fifts_lght01_material
        objectName: "+a~fifts_lght01"
        frameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: _a_fifties_lgt2_material
        objectName: "+a~fifties_lgt2"
        frameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: _1c2a4e_w1_material
        objectName: "-1c2a4e_w1"
        frameMaps: [{ colorMap: images__1c2a4e_w1_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp10a_material
        objectName: "lab1_comp10a"
        frameMaps: [{ colorMap: images_lab1_comp10a_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_comp10c_material
        objectName: "+0lab1_comp10c"
        frameMaps: [{ colorMap: images__0lab1_comp10c_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: _0lab1_comp10b_material
        objectName: "+0lab1_comp10b"
        frameMaps: [{ colorMap: images__0lab1_comp10b_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: c2a4x_c3_material
        objectName: "c2a4x_c3"
        frameMaps: [{ colorMap: images_c2a4x_c3_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: c1a1sign2a_material
        objectName: "c1a1sign2a"
        frameMaps: [{ colorMap: images_c1a1sign2a_png_texture }]
    }
    BrushMaterial {
        id: _0medkit_material
        objectName: "+0medkit"
        frameMaps: [{ colorMap: images__0medkit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__amedkit_png_texture }]
    }
    BrushMaterial {
        id: _a_fifts_lght4_material
        objectName: "+a~fifts_lght4"
        frameMaps: [{ colorMap: images__a_fifts_lght4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifts_lght4_png_texture }]
    }

    // Nodes:
    Node {
        id: c1a0_root
        objectName: "c1a0_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c1a0_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c1a0
                castsShadows: false
                objectName: "c1a0"
                source: "meshes/c1a0_mesh.mesh"
                materials: [
                    c2a4e_w1b_material,
                    _0c2a4e_w1_material,
                    c1a0_w1d2_material,
                    c1a0_labflre_material,
                    tnnl_flr1a_material,
                    _0_lab1_cmp2_material,
                    lab1_comp3d_material,
                    c1a0_labglu_material,
                    c1a0_labw4_material,
                    lab1_stair2b_material,
                    c1a0_labw6_material,
                    _lab1_comp3f_material,
                    lab1_comp3e_material,
                    _lab1_comp8b_material,
                    lab1_comp3a_material,
                    _0_lab1_cmp1_material,
                    c1a0_labw5_material,
                    lab1_comp7_material,
                    lab1_comp10f_material,
                    _light3c_material,
                    generic015v_material,
                    duct_vnt_material,
                    fifties_mon1b_material,
                    _lab_crt9c_material,
                    _lab_crt9b_material,
                    _lab_crt9a_material,
                    drkmtlt_bord11_material,
                    _0_c2a4_wav_material,
                    generic028_material,
                    c1a0_w1d5_material,
                    c1a1_flr2b_material,
                    lab1_c4d2_material,
                    c1a0_wx_material,
                    c1a1_flr2c_material,
                    fifties_cmp3b_material,
                    lab1_panel2_material,
                    basetrim02_material,
                    _a_generic85_material,
                    _0_generic85_material,
                    lab1_panel1d_material,
                    litepanel1_material,
                    _0_fifts_lght01_material,
                    generic46_material,
                    generic69_material,
                    c1a0_w1d1_material,
                    generic108a_material,
                    drkmtlt_ceil01b_material,
                    _a_light3a_material,
                    table2_material,
                    fifties_cmp3c_material,
                    pfab_bks1b_material,
                    pfab_bks1a_material,
                    black_material,
                    c1a1_flr1_material,
                    flatbed_bumper_material,
                    generic015v2_material,
                    _a_lab1_sw1_material,
                    ca1x_monside_material,
                    lab1_b4_material,
                    drkmtl_scrn3_material,
                    out_dmplid_material,
                    c1a1sign3_material,
                    stripes2_material,
                    c1a0_labw7_material,
                    c1a0_c1_material,
                    _spotblue_material,
                    c2a4x_c1_material,
                    _spotyellow_material,
                    c1a0_labw8_material,
                    fifties_dr4b_material,
                    c1a0b_dr4_material,
                    lab5_c2b_material,
                    _a_fifts_lght01_material,
                    _a_fifties_lgt2_material,
                    _0_fifties_lgt2_material,
                    _1c2a4e_w1_material,
                    lab1_comp10a_material,
                    _0lab1_comp10c_material,
                    _0lab1_comp10b_material,
                    c2a4x_c3_material,
                    babtech_ceil01_material,
                    c1a1sign2a_material,
                    lab1_map1_material,
                    c1a1sign2b_material,
                    lab1_map2_material,
                    _0drkmtl_scrn_material,
                    _0_lab_crt8_material,
                    duct_wall02_material,
                    _0_generic86r_material,
                    _0_fifts_lght4_material,
                    c1a0_wdsign_material,
                    signc1a1_1_material,
                    c2a4c2_material,
                    fifties_wall12d_material,
                    fiftsfile1_material,
                    paper1_material,
                    lab1_w1_material,
                    lab1_w3_material,
                    _0_metalstch2_material,
                    c1a1_w1_material,
                    _0_light5a_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/_1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_1_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    generic028_material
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
                    drkmtlt_bord11_material,
                    generic028_material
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
                    drkmtlt_bord11_material,
                    generic028_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            position: Qt.vector3d(-3.18, -1.84, 12.56)
            shape: BoxShape {
                extents: Qt.vector3d(1.08, 0.64, 0.16)
                convexRadius: 0.001
            }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            position: Qt.vector3d(-3.11, -2.12, 8.77)
            shape: BoxShape {
                extents: Qt.vector3d(1.58, 0.12, 0.58)
                convexRadius: 0.001
            }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            position: Qt.vector3d(1.44, -1.96, 9.72)
            shape: BoxShape {
                extents: Qt.vector3d(2.24, 0.71, 0.24)
                convexRadius: 0.001
            }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            position: Qt.vector3d(4.24, -1.68, 6.16)
            shape: BoxShape {
                extents: Qt.vector3d(0.32, 0.64, 2.4)
                convexRadius: 0.001
            }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/_8_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_8_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    duct_vnt_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/_a_light3a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_a_light3a_mesh.mesh"
                castsShadows: false
                materials: [
                    _a_light3a_material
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
                    generic46_material,
                    generic67_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: ConvexHullShape { source: "meshes/_12_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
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
            shape: MeshShape { source: "meshes/_13_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_13_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3c_material,
                    c1a1dooredge_material,
                    lab1_door2a_material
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
                    fifties_cmp3c_material,
                    _0_lab_crt2_material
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
                    fifties_cmp3c_material,
                    _a_lab1_sw1_material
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
                    _a_lab1_sw1_material,
                    lab1_b4_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            position: Qt.vector3d(-3.23, -2.2, 0.74)
            shape: MeshShape { source: "meshes/_17_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_17_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    generic028_material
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
                    _a_lab1_sw1_material,
                    lab1_b4_material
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
                    lab1_b4_material,
                    drkmtl_scrn3_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            position: Qt.vector3d(-0.47, -1.92, -2.09)
            shape: MeshShape { source: "meshes/_20_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_20_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_comp3e_material,
                    drkmtlt_bord11_material,
                    lab1_b4_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            position: Qt.vector3d(-8.12, -1.9, 5.3)
            shape: BoxShape {
                extents: Qt.vector3d(2, 1.96, 0.48)
                convexRadius: 0.001
            }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            position: Qt.vector3d(11.04, -1.39, 0.12)
            shape: BoxShape {
                extents: Qt.vector3d(1.28, 1.58, 0.4)
                convexRadius: 0.001
            }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            position: Qt.vector3d(-5.12, -2.08, 7.8)
            shape: BoxShape {
                extents: Qt.vector3d(0.7, 0.64, 0.9)
                convexRadius: 0.001
            }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            position: Qt.vector3d(-5.12, -2.08, 5.98)
            shape: BoxShape {
                extents: Qt.vector3d(0.7, 0.64, 0.9)
                convexRadius: 0.001
            }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            position: Qt.vector3d(-2.87, -2.08, 3.79)
            shape: BoxShape {
                extents: Qt.vector3d(0.9, 0.64, 0.7)
                convexRadius: 0.001
            }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            position: Qt.vector3d(-2.98, -2.02, -0.09)
            shape: BoxShape {
                extents: Qt.vector3d(5.07, 0.73, 0.4)
                convexRadius: 0.001
            }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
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
                    black_material,
                    medkitedge1_material,
                    _0medkit_material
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
                    black_material,
                    medkitedge1_material,
                    _0medkit_material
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
            shape: MeshShape { source: "meshes/_30_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_30_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1dooredge_material,
                    lab1_door2a_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/lab1_b4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_b4_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_b4_material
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
                    c1a1dooredge_material,
                    lab1_door2a_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/lab1_b4_mesh287.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_b4_mesh287.mesh"
                castsShadows: false
                materials: [
                    lab1_b4_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/lab1_b4_mesh289.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_b4_mesh289.mesh"
                castsShadows: false
                materials: [
                    lab1_b4_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: MeshShape { source: "meshes/lab1_b4_mesh291.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_b4_mesh291.mesh"
                castsShadows: false
                materials: [
                    lab1_b4_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            position: Qt.vector3d(-2.42, -2.34, -3.34)
            shape: MeshShape { source: "meshes/_36_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_36_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_gear3_material,
                    lab1_gear2_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            position: Qt.vector3d(-3.89, -1.17, -3.34)
            shape: MeshShape { source: "meshes/_37_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_37_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_gear3_material,
                    lab1_gear2_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            position: Qt.vector3d(-3.89, -1.17, -2.9)
            shape: MeshShape { source: "meshes/_38_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_38_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_gear3_material,
                    lab1_gear2_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            position: Qt.vector3d(-2.42, -2.34, -2.9)
            shape: MeshShape { source: "meshes/_39_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_39_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_gear3_material,
                    lab1_gear2_material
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
                    fifties_dr4b_material,
                    c1a0b_dr4a_material,
                    c1a0b_dr4b_material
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
                    fifties_dr4b_material,
                    c1a0b_dr4a_material,
                    c1a0b_dr4b_material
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
                    c1a0b_dr4b_material,
                    c1a0b_dr3a_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/glass_bright_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_bright_mesh.mesh"
                castsShadows: false
                materials: [
                    model43_glass_bright_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: MeshShape { source: "meshes/glass_bright_mesh321.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_bright_mesh321.mesh"
                castsShadows: false
                materials: [
                    model44_glass_bright_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            shape: MeshShape { source: "meshes/glass_bright_mesh323.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_bright_mesh323.mesh"
                castsShadows: false
                materials: [
                    model45_glass_bright_material
                ]
            }
        }
        Body {
            id: _46
            objectName: "_46"
            userData: world
            shape: MeshShape { source: "meshes/glass_bright_mesh325.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_bright_mesh325.mesh"
                castsShadows: false
                materials: [
                    model46_glass_bright_material
                ]
            }
        }
        Body {
            id: _47
            objectName: "_47"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh.mesh"
                castsShadows: false
                materials: [
                    model47__gratestep2_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh331.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh331.mesh"
                castsShadows: false
                materials: [
                    model48__gratestep2_material
                ]
            }
        }
        Body {
            id: _49
            objectName: "_49"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh333.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh333.mesh"
                castsShadows: false
                materials: [
                    model49__gratestep2_material
                ]
            }
        }
        Body {
            id: _50
            objectName: "_50"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh335.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh335.mesh"
                castsShadows: false
                materials: [
                    model50__gratestep2_material
                ]
            }
        }
        Body {
            id: _51
            objectName: "_51"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh337.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh337.mesh"
                castsShadows: false
                materials: [
                    model51__gratestep2_material
                ]
            }
        }
        Body {
            id: _52
            objectName: "_52"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh339.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh339.mesh"
                castsShadows: false
                materials: [
                    model52__gratestep2_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh341.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh341.mesh"
                castsShadows: false
                materials: [
                    model53__gratestep2_material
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
                    c1a1_flr2a_material,
                    prefab_pot1_material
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
                    c1a1_flr2a_material,
                    _a_fifts_lght4_material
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
                    c1a1_flr2a_material,
                    _a_fifts_lght4_material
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
                    c1a1_w1b_material,
                    poster12_material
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
                    c1a1_flr2a_material,
                    _a_fifts_lght4_material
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
                    generic108a_material,
                    pfab_bks1b_material,
                    pfab_bks1a_material,
                    c1a1_w1b_material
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
                    c1a1_flr2a_material,
                    _a_fifts_lght4_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh365.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh365.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            shape: MeshShape { source: "meshes/_a_light3a_mesh367.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_a_light3a_mesh367.mesh"
                castsShadows: false
                materials: [
                    _a_light3a_material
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
                    _afiftsstch4_material,
                    c1a1w1d_material,
                    _0fiftsstch4_material
                ]
            }
        }
        Body {
            id: _64
            objectName: "_64"
            userData: world
            position: Qt.vector3d(8, -1.88, 10.41)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-8, 1.88, -10.41)
                shape: ConvexHullShape { source: "meshes/_64_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-8, 1.88, -10.41)
                source: "meshes/_64_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    generic028_material
                ]
            }
        }
        Body {
            id: _65
            objectName: "_65"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape { source: "meshes/_65_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            Model {
                castsShadows: false
                source: "meshes/_65_mesh.mesh"
                materials: [
                    drkmtlt_bord11_material,
                    generic028_material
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
                    generic108a_material,
                    pfab_bks1b_material,
                    pfab_bks1a_material,
                    c1a1_w1b_material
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
                    c1a1_w1b_material,
                    poster12_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: MeshShape { source: "meshes/_68_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_68_mesh.mesh"
                castsShadows: false
                materials: [
                    generic108a_material,
                    pfab_bks1b_material,
                    pfab_bks1a_material,
                    c1a1_w1b_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: MeshShape { source: "meshes/_69_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_69_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a4e_w1b_material,
                    pfab_bks1b_material,
                    paper8_material,
                    poster13_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            shape: MeshShape { source: "meshes/_70_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_70_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a4e_w1b_material,
                    pfab_bks1b_material,
                    paper8_material,
                    poster15_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            shape: MeshShape { source: "meshes/_71_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_71_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a4e_w1b_material,
                    pfab_bks1b_material,
                    paper8_material,
                    picture5_material,
                    picture4_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh.mesh"
                castsShadows: false
                materials: [
                    model72_glass_med_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh407.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh407.mesh"
                castsShadows: false
                materials: [
                    model73_glass_med_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            position: Qt.vector3d(11.03, -0.81, -1.46)
            shape: MeshShape { source: "meshes/_74_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_74_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _75
            objectName: "_75"
            userData: world
            shape: MeshShape { source: "meshes/_75_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_75_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_comp3e_material,
                    generic108a_material,
                    _0_lab_crt2_material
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
                    lab1_comp3e_material,
                    generic108a_material,
                    _0_lab_crt2_material
                ]
            }
        }
    }

    // Animations:
}
