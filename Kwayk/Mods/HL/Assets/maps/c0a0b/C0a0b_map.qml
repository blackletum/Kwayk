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

    // Resources
    Texture {
        id: images_out_wall4b_png_texture
        objectName: "images/out_wall4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall4b.png"
    }
    Texture {
        id: images_wet_ceil01_png_texture
        objectName: "images/wet_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/wet_ceil01.png"
    }
    Texture {
        id: images_tnnl_w2c_png_texture
        objectName: "images/tnnl_w2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w2c.png"
    }
    Texture {
        id: images_tnnl_c1_png_texture
        objectName: "images/tnnl_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_c1.png"
    }
    Texture {
        id: images_silo2_wetdr_png_texture
        objectName: "images/silo2_wetdr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wetdr.png"
    }
    Texture {
        id: images_silo2_cor_png_texture
        objectName: "images/silo2_cor.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_cor.png"
    }
    Texture {
        id: images_red_png_texture
        objectName: "images/red.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/red.png"
    }
    Texture {
        id: images_out_wd_png_texture
        objectName: "images/out_wd.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wd.png"
    }
    Texture {
        id: images_out_wall8_png_texture
        objectName: "images/out_wall8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall8.png"
    }
    Texture {
        id: images_out_wall6_png_texture
        objectName: "images/out_wall6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall6.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images_out_w4b_png_texture
        objectName: "images/out_w4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w4b.png"
    }
    Texture {
        id: images_out_w4_png_texture
        objectName: "images/out_w4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w4.png"
    }
    Texture {
        id: images_out_roof2_png_texture
        objectName: "images/out_roof2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_roof2.png"
    }
    Texture {
        id: images_out_grnd1_png_texture
        objectName: "images/out_grnd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_grnd1.png"
    }
    Texture {
        id: images_lab1_helpad_png_texture
        objectName: "images/lab1_helpad.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_helpad.png"
    }
    Texture {
        id: images_introdr1a_png_texture
        objectName: "images/introdr1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/introdr1a.png"
    }
    Texture {
        id: images_glassgreen_png_texture
        objectName: "images/glassgreen.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glassgreen.png"
    }
    Texture {
        id: images_frostgrate_png_texture
        objectName: "images/frostgrate.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/frostgrate.png"
    }
    Texture {
        id: images_flatbed_bumper_png_texture
        objectName: "images/flatbed_bumper.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_bumper.png"
    }
    Texture {
        id: images_subway_floor1_png_texture
        objectName: "images/subway_floor1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_floor1.png"
    }
    Texture {
        id: images_trrm_pan6_png_texture
        objectName: "images/trrm_pan6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan6.png"
    }
    Texture {
        id: images_introdr1c_png_texture
        objectName: "images/introdr1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/introdr1c.png"
    }
    Texture {
        id: images_introdr1b_png_texture
        objectName: "images/introdr1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/introdr1b.png"
    }
    Texture {
        id: images__fence_png_texture
        objectName: "images/_fence.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_fence.png"
    }
    Texture {
        id: images_subway_seat2_png_texture
        objectName: "images/subway_seat2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_seat2.png"
    }
    Texture {
        id: images_subway_seat_png_texture
        objectName: "images/subway_seat.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_seat.png"
    }
    Texture {
        id: images_subway_lights_png_texture
        objectName: "images/subway_lights.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_lights.png"
    }
    Texture {
        id: images_subway_inpanel_png_texture
        objectName: "images/subway_inpanel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_inpanel.png"
    }
    Texture {
        id: images_subway_inend_png_texture
        objectName: "images/subway_inend.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_inend.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_subway_door_png_texture
        objectName: "images/subway_door.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_door.png"
    }
    Texture {
        id: images_subway_ceiling_png_texture
        objectName: "images/subway_ceiling.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_ceiling.png"
    }
    Texture {
        id: images_subwayfloor2_png_texture
        objectName: "images/subwayfloor2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subwayfloor2.png"
    }
    Texture {
        id: images_generic025_png_texture
        objectName: "images/generic025.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic025.png"
    }
    Texture {
        id: images_exit1_png_texture
        objectName: "images/exit1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/exit1.png"
    }
    Texture {
        id: images_c0a0yellow_png_texture
        objectName: "images/c0a0yellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c0a0yellow.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images__spotblue_png_texture
        objectName: "images/~spotblue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotblue.png"
    }
    Texture {
        id: images_c1a4_silo5_png_texture
        objectName: "images/c1a4_silo5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_silo5.png"
    }
    Texture {
        id: images_c3a1_w5d_png_texture
        objectName: "images/c3a1_w5d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w5d.png"
    }
    Texture {
        id: images__0out_w3_png_texture
        objectName: "images/-0out_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_w3.png"
    }
    Texture {
        id: images__0_light6a_png_texture
        objectName: "images/+0~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light6a.png"
    }
    Texture {
        id: images_chromebar_png_texture
        objectName: "images/chromebar.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chromebar.png"
    }
    Texture {
        id: images_c1a4b_w3_png_texture
        objectName: "images/c1a4b_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w3.png"
    }
    Texture {
        id: images_c3a1_w1_png_texture
        objectName: "images/c3a1_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w1.png"
    }
    Texture {
        id: images__0out_rk3_png_texture
        objectName: "images/-0out_rk3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_rk3.png"
    }
    Texture {
        id: images_con1_wall01p_png_texture
        objectName: "images/con1_wall01p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_wall01p.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images_crete3_flr05_png_texture
        objectName: "images/crete3_flr05.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr05.png"
    }
    Texture {
        id: images_c3a1_nrc2b_png_texture
        objectName: "images/c3a1_nrc2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_nrc2b.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_c1a4_silo2_png_texture
        objectName: "images/c1a4_silo2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_silo2.png"
    }
    Texture {
        id: images_crete4_flr01_png_texture
        objectName: "images/crete4_flr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr01.png"
    }
    Texture {
        id: images__0_tnnl_lgt4_png_texture
        objectName: "images/+0~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt4.png"
    }
    Texture {
        id: images_c0a0_track_png_texture
        objectName: "images/c0a0_track.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c0a0_track.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__a_light6a_png_texture
        objectName: "images/+a~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light6a.png"
    }
    Texture {
        id: images__a_tnnl_lgt4_png_texture
        objectName: "images/+a~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt4.png"
    }
    BrushMaterial {
        id: model3_c0a0yellow_material
        objectName: "c0a0yellow"
        frameMaps: [{ colorMap: images_c0a0yellow_png_texture }]
    }
    BrushMaterial {
        id: model4_c0a0yellow_material
        objectName: "c0a0yellow"
        frameMaps: [{ colorMap: images_c0a0yellow_png_texture }]
    }
    BrushMaterial {
        id: model6__0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: model6_babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: model8_babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: model8__light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: model9_babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: model9__light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: model10_babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: model10__light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: model11_babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: model11__light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: model12_c0a0yellow_material
        objectName: "c0a0yellow"
        frameMaps: [{ colorMap: images_c0a0yellow_png_texture }]
    }
    BrushMaterial {
        id: model13_c0a0yellow_material
        objectName: "c0a0yellow"
        frameMaps: [{ colorMap: images_c0a0yellow_png_texture }]
    }
    BrushMaterial {
        id: model14_babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: model14__light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: model16__0out_rk3_material
        objectName: "-0out_rk3"
        frameMaps: [{ colorMap: images__0out_rk3_png_texture }]
    }
    BrushMaterial {
        id: model16_flatbed_bumper_material
        objectName: "flatbed_bumper"
        frameMaps: [{ colorMap: images_flatbed_bumper_png_texture }]
    }
    BrushMaterial {
        id: model16__fence_material
        objectName: "_fence"
        frameMaps: [{ colorMap: images__fence_png_texture }]
    }
    BrushMaterial {
        id: model17__0out_rk3_material
        objectName: "-0out_rk3"
        frameMaps: [{ colorMap: images__0out_rk3_png_texture }]
    }
    BrushMaterial {
        id: model17_flatbed_bumper_material
        objectName: "flatbed_bumper"
        frameMaps: [{ colorMap: images_flatbed_bumper_png_texture }]
    }
    BrushMaterial {
        id: model17__fence_material
        objectName: "_fence"
        frameMaps: [{ colorMap: images__fence_png_texture }]
    }
    BrushMaterial {
        id: _0out_rk3_material
        objectName: "-0out_rk3"
        frameMaps: [{ colorMap: images__0out_rk3_png_texture }]
    }
    BrushMaterial {
        id: subway_seat_material
        objectName: "subway_seat"
        frameMaps: [{ colorMap: images_subway_seat_png_texture }]
    }
    BrushMaterial {
        id: subway_seat2_material
        objectName: "subway_seat2"
        frameMaps: [{ colorMap: images_subway_seat2_png_texture }]
    }
    BrushMaterial {
        id: subway_lights_material
        objectName: "subway_lights"
        frameMaps: [{ colorMap: images_subway_lights_png_texture }]
    }
    BrushMaterial {
        id: subway_inend_material
        objectName: "subway_inend"
        frameMaps: [{ colorMap: images_subway_inend_png_texture }]
    }
    BrushMaterial {
        id: _0out_w3_material
        objectName: "-0out_w3"
        frameMaps: [{ colorMap: images__0out_w3_png_texture }]
    }
    BrushMaterial {
        id: subway_inpanel_material
        objectName: "subway_inpanel"
        frameMaps: [{ colorMap: images_subway_inpanel_png_texture }]
    }
    BrushMaterial {
        id: exit1_material
        objectName: "exit1"
        frameMaps: [{ colorMap: images_exit1_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: subway_floor1_material
        objectName: "subway_floor1"
        frameMaps: [{ colorMap: images_subway_floor1_png_texture }]
    }
    BrushMaterial {
        id: subway_door_material
        objectName: "subway_door"
        frameMaps: [{ colorMap: images_subway_door_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: subway_ceiling_material
        objectName: "subway_ceiling"
        frameMaps: [{ colorMap: images_subway_ceiling_png_texture }]
    }
    BrushMaterial {
        id: subwayfloor2_material
        objectName: "subwayfloor2"
        frameMaps: [{ colorMap: images_subwayfloor2_png_texture }]
    }
    BrushMaterial {
        id: c0a0_track_material
        objectName: "c0a0_track"
        frameMaps: [{ colorMap: images_c0a0_track_png_texture }]
    }
    BrushMaterial {
        id: generic025_material
        objectName: "generic025"
        frameMaps: [{ colorMap: images_generic025_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan6_material
        objectName: "trrm_pan6"
        frameMaps: [{ colorMap: images_trrm_pan6_png_texture }]
    }
    BrushMaterial {
        id: _0_light6a_material
        objectName: "+0~light6a"
        frameMaps: [{ colorMap: images__0_light6a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light6a_png_texture }]
    }
    BrushMaterial {
        id: introdr1c_material
        objectName: "introdr1c"
        frameMaps: [{ colorMap: images_introdr1c_png_texture }]
    }
    BrushMaterial {
        id: introdr1b_material
        objectName: "introdr1b"
        frameMaps: [{ colorMap: images_introdr1b_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt4_material
        objectName: "+0~tnnl_lgt4"
        frameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
    }
    BrushMaterial {
        id: con1_wall01p_material
        objectName: "con1_wall01p"
        frameMaps: [{ colorMap: images_con1_wall01p_png_texture }]
    }
    BrushMaterial {
        id: tnnl_c1_material
        objectName: "tnnl_c1"
        frameMaps: [{ colorMap: images_tnnl_c1_png_texture }]
    }
    BrushMaterial {
        id: silo2_wetdr_material
        objectName: "silo2_wetdr"
        frameMaps: [{ colorMap: images_silo2_wetdr_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w1_material
        objectName: "c3a1_w1"
        frameMaps: [{ colorMap: images_c3a1_w1_png_texture }]
    }
    BrushMaterial {
        id: silo2_cor_material
        objectName: "silo2_cor"
        frameMaps: [{ colorMap: images_silo2_cor_png_texture }]
    }
    BrushMaterial {
        id: red_material
        objectName: "red"
        frameMaps: [{ colorMap: images_red_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w5d_material
        objectName: "c3a1_w5d"
        frameMaps: [{ colorMap: images_c3a1_w5d_png_texture }]
    }
    BrushMaterial {
        id: out_wd_material
        objectName: "out_wd"
        frameMaps: [{ colorMap: images_out_wd_png_texture }]
    }
    BrushMaterial {
        id: out_wall8_material
        objectName: "out_wall8"
        frameMaps: [{ colorMap: images_out_wall8_png_texture }]
    }
    BrushMaterial {
        id: chromebar_material
        objectName: "chromebar"
        frameMaps: [{ colorMap: images_chromebar_png_texture }]
    }
    BrushMaterial {
        id: out_wall6_material
        objectName: "out_wall6"
        frameMaps: [{ colorMap: images_out_wall6_png_texture }]
    }
    BrushMaterial {
        id: out_wall4b_material
        objectName: "out_wall4b"
        frameMaps: [{ colorMap: images_out_wall4b_png_texture }]
    }
    BrushMaterial {
        id: c3a1_nrc2b_material
        objectName: "c3a1_nrc2b"
        frameMaps: [{ colorMap: images_c3a1_nrc2b_png_texture }]
    }
    BrushMaterial {
        id: out_w4b_material
        objectName: "out_w4b"
        frameMaps: [{ colorMap: images_out_w4b_png_texture }]
    }
    BrushMaterial {
        id: out_w4_material
        objectName: "out_w4"
        frameMaps: [{ colorMap: images_out_w4_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr05_material
        objectName: "crete3_flr05"
        frameMaps: [{ colorMap: images_crete3_flr05_png_texture }]
    }
    BrushMaterial {
        id: out_roof2_material
        objectName: "out_roof2"
        frameMaps: [{ colorMap: images_out_roof2_png_texture }]
    }
    BrushMaterial {
        id: out_grnd1_material
        objectName: "out_grnd1"
        frameMaps: [{ colorMap: images_out_grnd1_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr01_material
        objectName: "crete4_flr01"
        frameMaps: [{ colorMap: images_crete4_flr01_png_texture }]
    }
    BrushMaterial {
        id: lab1_helpad_material
        objectName: "lab1_helpad"
        frameMaps: [{ colorMap: images_lab1_helpad_png_texture }]
    }
    BrushMaterial {
        id: introdr1a_material
        objectName: "introdr1a"
        frameMaps: [{ colorMap: images_introdr1a_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: glassgreen_material
        objectName: "glassgreen"
        frameMaps: [{ colorMap: images_glassgreen_png_texture }]
    }
    BrushMaterial {
        id: frostgrate_material
        objectName: "frostgrate"
        frameMaps: [{ colorMap: images_frostgrate_png_texture }]
    }
    BrushMaterial {
        id: flatbed_bumper_material
        objectName: "flatbed_bumper"
        frameMaps: [{ colorMap: images_flatbed_bumper_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w3_material
        objectName: "c1a4b_w3"
        frameMaps: [{ colorMap: images_c1a4b_w3_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: c1a4_silo2_material
        objectName: "c1a4_silo2"
        frameMaps: [{ colorMap: images_c1a4_silo2_png_texture }]
    }
    BrushMaterial {
        id: _spotblue_material
        objectName: "~spotblue"
        frameMaps: [{ colorMap: images__spotblue_png_texture }]
    }
    BrushMaterial {
        id: _light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: c1a4_silo5_material
        objectName: "c1a4_silo5"
        frameMaps: [{ colorMap: images_c1a4_silo5_png_texture }]
    }
    BrushMaterial {
        id: wet_ceil01_material
        objectName: "wet_ceil01"
        frameMaps: [{ colorMap: images_wet_ceil01_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w2c_material
        objectName: "tnnl_w2c"
        frameMaps: [{ colorMap: images_tnnl_w2c_png_texture }]
    }

    // Nodes:
    Node {
        id: c0a0b_root
        objectName: "c0a0b_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c0a0b_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c0a0b
                castsShadows: false
                objectName: "c0a0b"
                source: "meshes/c0a0b_mesh.mesh"
                materials: [
                    _0_fifties_lgt2_material,
                    _0_light6a_material,
                    _0_tnnl_lgt4_material,
                    _0out_rk3_material,
                    _0out_w3_material,
                    babtech_ceil01_material,
                    black_material,
                    c0a0_track_material,
                    c1a4b_w3_material,
                    c1a4_silo2_material,
                    c1a4_silo5_material,
                    c3a1_nrc2b_material,
                    c3a1_w1_material,
                    c3a1_w5d_material,
                    chromebar_material,
                    con1_wall01p_material,
                    crete3_flr05_material,
                    crete4_flr01_material,
                    fifties_cmp3b_material,
                    flatbed_bumper_material,
                    frostgrate_material,
                    glassgreen_material,
                    introdr1a_material,
                    lab1_helpad_material,
                    out_grnd1_material,
                    out_roof2_material,
                    out_w4_material,
                    out_w4b_material,
                    out_wall4b_material,
                    out_wall6_material,
                    out_wall8_material,
                    out_wd_material,
                    red_material,
                    silo2_cor_material,
                    silo2_wetdr_material,
                    tnnl_c1_material,
                    tnnl_w2c_material,
                    wet_ceil01_material,
                    _light3c_material,
                    _spotblue_material,
                    sky_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/_0out_rk3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_rk3_mesh.mesh"
                castsShadows: false
                materials: [
                    _0out_rk3_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/_0out_rk3_mesh89.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_rk3_mesh89.mesh"
                castsShadows: false
                materials: [
                    _0out_rk3_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/c0a0yellow_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c0a0yellow_mesh.mesh"
                castsShadows: false
                materials: [
                    model3_c0a0yellow_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/c0a0yellow_mesh95.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c0a0yellow_mesh95.mesh"
                castsShadows: false
                materials: [
                    model4_c0a0yellow_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            position: Qt.vector3d(-31.38, -4.89, 35.43)
            shape: MeshShape { source: "meshes/_5_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_5_mesh.mesh"
                castsShadows: false
                materials: [
                    con1_wall01p_material,
                    flatbed_bumper_material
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
                    model6__0_fifties_lgt2_material,
                    model6_babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4_silo5_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4_silo5_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4_silo5_material
                ]
            }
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
                    model8_babtech_ceil01_material,
                    model8__light3c_material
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
                    model9_babtech_ceil01_material,
                    model9__light3c_material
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
                    model10_babtech_ceil01_material,
                    model10__light3c_material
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
                    model11_babtech_ceil01_material,
                    model11__light3c_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/c0a0yellow_mesh111.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c0a0yellow_mesh111.mesh"
                castsShadows: false
                materials: [
                    model12_c0a0yellow_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/c0a0yellow_mesh113.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c0a0yellow_mesh113.mesh"
                castsShadows: false
                materials: [
                    model13_c0a0yellow_material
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
                    model14_babtech_ceil01_material,
                    model14__light3c_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            position: Qt.vector3d(26.37, -25.16, 30.54)
            shape: MeshShape { source: "meshes/_15_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_15_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_ceil01_material,
                    exit1_material,
                    generic025_material,
                    subwayfloor2_material,
                    subway_ceiling_material,
                    subway_door_material,
                    subway_floor1_material,
                    subway_inend_material,
                    subway_inpanel_material,
                    subway_lights_material,
                    subway_seat_material,
                    subway_seat2_material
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
                    model16__0out_rk3_material,
                    model16_flatbed_bumper_material,
                    model16__fence_material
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
                    model17__0out_rk3_material,
                    model17_flatbed_bumper_material,
                    model17__fence_material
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
                    con1_wall01p_material,
                    introdr1a_material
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
                    crete4_flr01_material,
                    _light3c_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: MeshShape { source: "meshes/_20_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_20_mesh.mesh"
                castsShadows: false
                materials: [
                    crete4_flr01_material,
                    _light3c_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: MeshShape { source: "meshes/_21_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_21_mesh.mesh"
                castsShadows: false
                materials: [
                    crete4_flr01_material,
                    _light3c_material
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
                    crete4_flr01_material,
                    _light3c_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: ConvexHullShape { source: "meshes/c3a1_w1_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c3a1_w1_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_w1_material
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
                    c3a1_w1_material,
                    introdr1b_material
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
                    c3a1_w1_material,
                    introdr1a_material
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
                    c3a1_w1_material,
                    introdr1b_material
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
                    c3a1_w1_material,
                    introdr1a_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            position: Qt.vector3d(26.21, -19.66, -4.53)
            shape: MeshShape { source: "meshes/_28_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_28_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_w1_material,
                    crete4_flr01_material,
                    introdr1c_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            position: Qt.vector3d(23.48, -16.81, -4.53)
            shape: MeshShape { source: "meshes/_29_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_29_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_w1_material,
                    crete4_flr01_material,
                    introdr1c_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            position: Qt.vector3d(28.94, -16.81, -4.53)
            shape: MeshShape { source: "meshes/_30_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_30_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_w1_material,
                    crete4_flr01_material,
                    introdr1c_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/con1_wall01p_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/con1_wall01p_mesh.mesh"
                castsShadows: false
                materials: [
                    con1_wall01p_material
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
                    c1a4b_w3_material,
                    flatbed_bumper_material,
                    trrm_pan6_material
                ]
            }
        }
    }

    // Animations:
}
