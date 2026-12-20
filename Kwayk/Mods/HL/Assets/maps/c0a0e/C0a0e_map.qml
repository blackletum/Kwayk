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
    // Resources
    Texture {
        id: images__spotblue_png_texture
        objectName: "images/~spotblue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotblue.png"
    }
    Texture {
        id: images_subway_outend_png_texture
        objectName: "images/subway_outend.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_outend.png"
    }
    Texture {
        id: images__grate2a_png_texture
        objectName: "images/_grate2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate2a.png"
    }
    Texture {
        id: images_generic006_png_texture
        objectName: "images/generic006.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic006.png"
    }
    Texture {
        id: images__0_generic86b_png_texture
        objectName: "images/+0~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86b.png"
    }
    Texture {
        id: images_crete2_flr03c_png_texture
        objectName: "images/crete2_flr03c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete2_flr03c.png"
    }
    Texture {
        id: images_crete2_flr03_png_texture
        objectName: "images/crete2_flr03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete2_flr03.png"
    }
    Texture {
        id: images_lab1_door2a_png_texture
        objectName: "images/lab1_door2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_door2a.png"
    }
    Texture {
        id: images_c1a1dooredge_png_texture
        objectName: "images/c1a1dooredge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1dooredge.png"
    }
    Texture {
        id: images__spotyellow_png_texture
        objectName: "images/~spotyellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotyellow.png"
    }
    Texture {
        id: images_c2a4x_c1_png_texture
        objectName: "images/c2a4x_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_c1.png"
    }
    Texture {
        id: images_subway_outside_png_texture
        objectName: "images/subway_outside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_outside.png"
    }
    Texture {
        id: images_c2a4e_w1b_png_texture
        objectName: "images/c2a4e_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4e_w1b.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_generic015v2_png_texture
        objectName: "images/generic015v2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v2.png"
    }
    Texture {
        id: images_basetrim02_png_texture
        objectName: "images/basetrim02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim02.png"
    }
    Texture {
        id: images_fifties_cmp3c_png_texture
        objectName: "images/fifties_cmp3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3c.png"
    }
    Texture {
        id: images_basetrim01_png_texture
        objectName: "images/basetrim01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim01.png"
    }
    Texture {
        id: images_c1a3wall05_png_texture
        objectName: "images/c1a3wall05.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a3wall05.png"
    }
    Texture {
        id: images_c1a1_flr1_png_texture
        objectName: "images/c1a1_flr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr1.png"
    }
    Texture {
        id: images_c1a1_bktb_png_texture
        objectName: "images/c1a1_bktb.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_bktb.png"
    }
    Texture {
        id: images_subway_lights_png_texture
        objectName: "images/subway_lights.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_lights.png"
    }
    Texture {
        id: images__rail1c_png_texture
        objectName: "images/_rail1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1c.png"
    }
    Texture {
        id: images__gratestep2_png_texture
        objectName: "images/_gratestep2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_gratestep2.png"
    }
    Texture {
        id: images_lab1_door2b_png_texture
        objectName: "images/lab1_door2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_door2b.png"
    }
    Texture {
        id: images__0_lab_crt2_png_texture
        objectName: "images/+0~lab_crt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab_crt2.png"
    }
    Texture {
        id: images_lab1_gear2_png_texture
        objectName: "images/lab1_gear2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gear2.png"
    }
    Texture {
        id: images_lab1_gear3_png_texture
        objectName: "images/lab1_gear3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gear3.png"
    }
    Texture {
        id: images_lab1_b4_png_texture
        objectName: "images/lab1_b4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_b4.png"
    }
    Texture {
        id: images_exit1_png_texture
        objectName: "images/exit1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/exit1.png"
    }
    Texture {
        id: images_air_c1_png_texture
        objectName: "images/air_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/air_c1.png"
    }
    Texture {
        id: images_con1_wall01p_png_texture
        objectName: "images/con1_wall01p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_wall01p.png"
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
        id: images_subway_door_png_texture
        objectName: "images/subway_door.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_door.png"
    }
    Texture {
        id: images_subway_floor1_png_texture
        objectName: "images/subway_floor1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_floor1.png"
    }
    Texture {
        id: images_subway_seat2_png_texture
        objectName: "images/subway_seat2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_seat2.png"
    }
    Texture {
        id: images_subway_inpanel_png_texture
        objectName: "images/subway_inpanel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_inpanel.png"
    }
    Texture {
        id: images_subway_seat_png_texture
        objectName: "images/subway_seat.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_seat.png"
    }
    Texture {
        id: images_generic025_png_texture
        objectName: "images/generic025.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic025.png"
    }
    Texture {
        id: images_subway_inend_png_texture
        objectName: "images/subway_inend.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_inend.png"
    }
    Texture {
        id: images__a_lab1_sw1_png_texture
        objectName: "images/+a~lab1_sw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~lab1_sw1.png"
    }
    Texture {
        id: images__0out_w3_png_texture
        objectName: "images/-0out_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_w3.png"
    }
    Texture {
        id: images_generic028_png_texture
        objectName: "images/generic028.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028.png"
    }
    Texture {
        id: images_out_wall8_png_texture
        objectName: "images/out_wall8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall8.png"
    }
    Texture {
        id: images_c1a4_silo2_png_texture
        objectName: "images/c1a4_silo2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_silo2.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images__0_light2a_png_texture
        objectName: "images/+0~light2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light2a.png"
    }
    Texture {
        id: images_tnnl_w4a_png_texture
        objectName: "images/tnnl_w4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4a.png"
    }
    Texture {
        id: images__0lab1_w6_png_texture
        objectName: "images/+0lab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_w6.png"
    }
    Texture {
        id: images_silo2_c1c_png_texture
        objectName: "images/silo2_c1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_c1c.png"
    }
    Texture {
        id: images_out_wall9_png_texture
        objectName: "images/out_wall9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall9.png"
    }
    Texture {
        id: images_tnnl_flr4_png_texture
        objectName: "images/tnnl_flr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4.png"
    }
    Texture {
        id: images_c3a2a_w1l_png_texture
        objectName: "images/c3a2a_w1l.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_w1l.png"
    }
    Texture {
        id: images_drkmtlt_bord12_png_texture
        objectName: "images/drkmtlt_bord12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord12.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_tnnl_flr3b_png_texture
        objectName: "images/tnnl_flr3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr3b.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images_flatbed_bumper_png_texture
        objectName: "images/flatbed_bumper.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_bumper.png"
    }
    Texture {
        id: images__a_light2a_png_texture
        objectName: "images/+a~light2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light2a.png"
    }
    Texture {
        id: images__alab1_w6_png_texture
        objectName: "images/+alab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w6.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__0_lab1_sw1_png_texture
        objectName: "images/+0~lab1_sw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab1_sw1.png"
    }
    Texture {
        id: images__a_generic86b_png_texture
        objectName: "images/+a~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86b.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model18__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model19__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model20__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model25__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model26__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model27__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model28__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model29__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model30__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model31__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model32__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model33__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model34__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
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
        id: tnnl_w4a_material
        objectName: "tnnl_w4a"
        frameMaps: [{ colorMap: images_tnnl_w4a_png_texture }]
    }
    BrushMaterial {
        id: lab1_gear2_material
        objectName: "lab1_gear2"
        frameMaps: [{ colorMap: images_lab1_gear2_png_texture }]
    }
    BrushMaterial {
        id: out_wall8_material
        objectName: "out_wall8"
        frameMaps: [{ colorMap: images_out_wall8_png_texture }]
    }
    BrushMaterial {
        id: lab1_gear3_material
        objectName: "lab1_gear3"
        frameMaps: [{ colorMap: images_lab1_gear3_png_texture }]
    }
    BrushMaterial {
        id: lab1_b4_material
        objectName: "lab1_b4"
        frameMaps: [{ colorMap: images_lab1_b4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr3b_material
        objectName: "tnnl_flr3b"
        frameMaps: [{ colorMap: images_tnnl_flr3b_png_texture }]
    }
    BrushMaterial {
        id: con1_wall01p_material
        objectName: "con1_wall01p"
        frameMaps: [{ colorMap: images_con1_wall01p_png_texture }]
    }
    BrushMaterial {
        id: silo2_c1c_material
        objectName: "silo2_c1c"
        frameMaps: [{ colorMap: images_silo2_c1c_png_texture }]
    }
    BrushMaterial {
        id: subwayfloor2_material
        objectName: "subwayfloor2"
        frameMaps: [{ colorMap: images_subwayfloor2_png_texture }]
    }
    BrushMaterial {
        id: lab1_door2b_material
        objectName: "lab1_door2b"
        frameMaps: [{ colorMap: images_lab1_door2b_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86b_material
        objectName: "+0~generic86b"
        frameMaps: [{ colorMap: images__0_generic86b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86b_png_texture }]
    }
    BrushMaterial {
        id: crete2_flr03c_material
        objectName: "crete2_flr03c"
        frameMaps: [{ colorMap: images_crete2_flr03c_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord12_material
        objectName: "drkmtlt_bord12"
        frameMaps: [{ colorMap: images_drkmtlt_bord12_png_texture }]
    }
    BrushMaterial {
        id: crete2_flr03_material
        objectName: "crete2_flr03"
        frameMaps: [{ colorMap: images_crete2_flr03_png_texture }]
    }
    BrushMaterial {
        id: lab1_door2a_material
        objectName: "lab1_door2a"
        frameMaps: [{ colorMap: images_lab1_door2a_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_w6_material
        objectName: "+0lab1_w6"
        frameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__alab1_w6_png_texture }]
    }
    BrushMaterial {
        id: c1a1dooredge_material
        objectName: "c1a1dooredge"
        frameMaps: [{ colorMap: images_c1a1dooredge_png_texture }]
    }
    BrushMaterial {
        id: _spotyellow_material
        objectName: "~spotyellow"
        frameMaps: [{ colorMap: images__spotyellow_png_texture }]
    }
    BrushMaterial {
        id: generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_c1_material
        objectName: "c2a4x_c1"
        frameMaps: [{ colorMap: images_c2a4x_c1_png_texture }]
    }
    BrushMaterial {
        id: _spotblue_material
        objectName: "~spotblue"
        frameMaps: [{ colorMap: images__spotblue_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: c2a4e_w1b_material
        objectName: "c2a4e_w1b"
        frameMaps: [{ colorMap: images_c2a4e_w1b_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: _a_lab1_sw1_material
        objectName: "+a~lab1_sw1"
        frameMaps: [{ colorMap: images__a_lab1_sw1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_lab1_sw1_png_texture }]
    }
    BrushMaterial {
        id: generic015v2_material
        objectName: "generic015v2"
        frameMaps: [{ colorMap: images_generic015v2_png_texture }]
    }
    BrushMaterial {
        id: basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_w1l_material
        objectName: "c3a2a_w1l"
        frameMaps: [{ colorMap: images_c3a2a_w1l_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: basetrim01_material
        objectName: "basetrim01"
        frameMaps: [{ colorMap: images_basetrim01_png_texture }]
    }
    BrushMaterial {
        id: _light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: c1a3wall05_material
        objectName: "c1a3wall05"
        frameMaps: [{ colorMap: images_c1a3wall05_png_texture }]
    }
    BrushMaterial {
        id: c1a1_flr1_material
        objectName: "c1a1_flr1"
        frameMaps: [{ colorMap: images_c1a1_flr1_png_texture }]
    }
    BrushMaterial {
        id: subway_inpanel_material
        objectName: "subway_inpanel"
        frameMaps: [{ colorMap: images_subway_inpanel_png_texture }]
    }
    BrushMaterial {
        id: air_c1_material
        objectName: "air_c1"
        frameMaps: [{ colorMap: images_air_c1_png_texture }]
    }
    BrushMaterial {
        id: out_wall9_material
        objectName: "out_wall9"
        frameMaps: [{ colorMap: images_out_wall9_png_texture }]
    }
    BrushMaterial {
        id: subway_lights_material
        objectName: "subway_lights"
        frameMaps: [{ colorMap: images_subway_lights_png_texture }]
    }
    BrushMaterial {
        id: subway_ceiling_material
        objectName: "subway_ceiling"
        frameMaps: [{ colorMap: images_subway_ceiling_png_texture }]
    }
    BrushMaterial {
        id: _0_light2a_material
        objectName: "+0~light2a"
        frameMaps: [{ colorMap: images__0_light2a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light2a_png_texture }]
    }
    BrushMaterial {
        id: c1a1_bktb_material
        objectName: "c1a1_bktb"
        frameMaps: [{ colorMap: images_c1a1_bktb_png_texture }]
    }
    BrushMaterial {
        id: subway_door_material
        objectName: "subway_door"
        frameMaps: [{ colorMap: images_subway_door_png_texture }]
    }
    BrushMaterial {
        id: _0out_w3_material
        objectName: "-0out_w3"
        frameMaps: [{ colorMap: images__0out_w3_png_texture }]
    }
    BrushMaterial {
        id: subway_floor1_material
        objectName: "subway_floor1"
        frameMaps: [{ colorMap: images_subway_floor1_png_texture }]
    }
    BrushMaterial {
        id: subway_seat2_material
        objectName: "subway_seat2"
        frameMaps: [{ colorMap: images_subway_seat2_png_texture }]
    }
    BrushMaterial {
        id: flatbed_bumper_material
        objectName: "flatbed_bumper"
        frameMaps: [{ colorMap: images_flatbed_bumper_png_texture }]
    }
    BrushMaterial {
        id: exit1_material
        objectName: "exit1"
        frameMaps: [{ colorMap: images_exit1_png_texture }]
    }
    BrushMaterial {
        id: subway_seat_material
        objectName: "subway_seat"
        frameMaps: [{ colorMap: images_subway_seat_png_texture }]
    }
    BrushMaterial {
        id: c1a4_silo2_material
        objectName: "c1a4_silo2"
        frameMaps: [{ colorMap: images_c1a4_silo2_png_texture }]
    }
    BrushMaterial {
        id: generic025_material
        objectName: "generic025"
        frameMaps: [{ colorMap: images_generic025_png_texture }]
    }
    BrushMaterial {
        id: subway_inend_material
        objectName: "subway_inend"
        frameMaps: [{ colorMap: images_subway_inend_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: subway_outside_material
        objectName: "subway_outside"
        frameMaps: [{ colorMap: images_subway_outside_png_texture }]
    }
    BrushMaterial {
        id: subway_outend_material
        objectName: "subway_outend"
        frameMaps: [{ colorMap: images_subway_outend_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    BrushMaterial {
        id: _grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: generic006_material
        objectName: "generic006"
        frameMaps: [{ colorMap: images_generic006_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c0a0e_root
        objectName: "c0a0e_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c0a0e_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c0a0e
                castsShadows: false
                objectName: "c0a0e"
                source: "meshes/c0a0e_mesh.mesh"
                materials: [
                    con1_wall01p_material,
                    silo2_c1c_material,
                    tnnl_w4a_material,
                    out_wall8_material,
                    tnnl_flr3b_material,
                    out_wall9_material,
                    _0_light2a_material,
                    _0out_w3_material,
                    flatbed_bumper_material,
                    c1a4_silo2_material,
                    black_material,
                    tnnl_flr4_material,
                    fifties_cmp3b_material,
                    drkmtlt_bord12_material,
                    _0lab1_w6_material,
                    generic028_material,
                    _0_fifties_lgt2_material,
                    _a_lab1_sw1_material,
                    c3a2a_w1l_material,
                    _light3c_material,
                    c1a1_bktb_material,
                    c1a1_flr1_material,
                    c1a3wall05_material,
                    basetrim01_material,
                    fifties_cmp3c_material,
                    basetrim02_material,
                    generic015v2_material,
                    stripes2_material,
                    c2a4e_w1b_material,
                    _spotblue_material,
                    c2a4x_c1_material,
                    _spotyellow_material,
                    c1a1dooredge_material,
                    lab1_door2a_material,
                    crete2_flr03_material,
                    crete2_flr03c_material,
                    _0_generic86b_material,
                    generic006_material,
                    _grate2a_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            position: Qt.vector3d(26.37, -25.16, 30.54)
            shape: MeshShape { source: "meshes/_1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_1_mesh.mesh"
                castsShadows: false
                materials: [
                    subway_outend_material,
                    subway_outside_material,
                    subway_inend_material,
                    generic025_material,
                    subway_seat_material,
                    subway_inpanel_material,
                    subway_seat2_material,
                    subway_floor1_material,
                    subway_door_material,
                    subwayfloor2_material,
                    subway_ceiling_material,
                    subway_lights_material,
                    air_c1_material,
                    exit1_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4_silo2_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4_silo2_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4_silo2_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            position: Qt.vector3d(25.64, -24.71, 31.51)
            shape: MeshShape { source: "meshes/_3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_3_mesh.mesh"
                castsShadows: false
                materials: [
                    subway_outside_material,
                    subway_door_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: ConvexHullShape { source: "meshes/_4_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_4_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material,
                    c1a1_flr1_material,
                    c1a3wall05_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: ConvexHullShape { source: "meshes/_5_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_5_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material,
                    c1a1_flr1_material,
                    c1a3wall05_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: ConvexHullShape { source: "meshes/_6_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_6_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: ConvexHullShape { source: "meshes/black_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/black_mesh.mesh"
                castsShadows: false
                materials: [
                    black_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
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
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/lab1_b4_mesh131.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_b4_mesh131.mesh"
                castsShadows: false
                materials: [
                    lab1_b4_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            position: Qt.vector3d(6.64, -2.46, 20.92)
            shape: MeshShape { source: "meshes/_10_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_10_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_gear3_material,
                    lab1_gear2_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            position: Qt.vector3d(5.16, -1.31, 20.92)
            shape: MeshShape { source: "meshes/_11_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_11_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_gear3_material,
                    lab1_gear2_material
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
                    fifties_cmp3b_material,
                    _0_lab_crt2_material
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
                    fifties_cmp3b_material,
                    _a_lab1_sw1_material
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
                    fifties_cmp3b_material,
                    _a_lab1_sw1_material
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
                    c1a1dooredge_material,
                    lab1_door2a_material,
                    lab1_door2b_material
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
                    c1a1dooredge_material,
                    lab1_door2a_material,
                    lab1_door2b_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: ConvexHullShape { source: "meshes/tnnl_flr4_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/tnnl_flr4_mesh.mesh"
                castsShadows: false
                materials: [
                    tnnl_flr4_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh.mesh"
                castsShadows: false
                materials: [
                    model18__gratestep2_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh161.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh161.mesh"
                castsShadows: false
                materials: [
                    model19__gratestep2_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh163.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh163.mesh"
                castsShadows: false
                materials: [
                    model20__gratestep2_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            position: Qt.vector3d(6.64, -2.46, 25.82)
            shape: MeshShape { source: "meshes/_21_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_21_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_gear3_material,
                    lab1_gear2_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            position: Qt.vector3d(5.16, -1.31, 25.82)
            shape: MeshShape { source: "meshes/_22_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_22_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_gear3_material,
                    lab1_gear2_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/lab1_b4_mesh169.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_b4_mesh169.mesh"
                castsShadows: false
                materials: [
                    lab1_b4_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/lab1_b4_mesh171.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_b4_mesh171.mesh"
                castsShadows: false
                materials: [
                    lab1_b4_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh.mesh"
                castsShadows: false
                materials: [
                    model25__rail1c_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh177.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh177.mesh"
                castsShadows: false
                materials: [
                    model26__rail1c_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh179.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh179.mesh"
                castsShadows: false
                materials: [
                    model27__rail1c_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh181.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh181.mesh"
                castsShadows: false
                materials: [
                    model28__rail1c_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh183.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh183.mesh"
                castsShadows: false
                materials: [
                    model29__rail1c_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh185.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh185.mesh"
                castsShadows: false
                materials: [
                    model30__rail1c_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh187.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh187.mesh"
                castsShadows: false
                materials: [
                    model31__rail1c_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh189.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh189.mesh"
                castsShadows: false
                materials: [
                    model32__rail1c_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh191.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh191.mesh"
                castsShadows: false
                materials: [
                    model33__rail1c_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh193.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh193.mesh"
                castsShadows: false
                materials: [
                    model34__rail1c_material
                ]
            }
        }
    }

    // Animations:
}
