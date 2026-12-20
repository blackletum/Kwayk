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
    // Resources
    Texture {
        id: images__0_gymlight_png_texture
        objectName: "images/+0~gymlight.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~gymlight.png"
    }
    Texture {
        id: images_crate12_png_texture
        objectName: "images/crate12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate12.png"
    }
    Texture {
        id: images_crate13_png_texture
        objectName: "images/crate13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate13.png"
    }
    Texture {
        id: images_crate24_png_texture
        objectName: "images/crate24.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate24.png"
    }
    Texture {
        id: images__spotgreen_png_texture
        objectName: "images/~spotgreen.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotgreen.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images_c3a2b_reac1b_png_texture
        objectName: "images/c3a2b_reac1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac1b.png"
    }
    Texture {
        id: images_c2a3compactor1_png_texture
        objectName: "images/c2a3compactor1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3compactor1.png"
    }
    Texture {
        id: images_c1a4_fuel3_png_texture
        objectName: "images/c1a4_fuel3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_fuel3.png"
    }
    Texture {
        id: images_generic025_png_texture
        objectName: "images/generic025.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic025.png"
    }
    Texture {
        id: images__0c2a4e_w1_png_texture
        objectName: "images/-0c2a4e_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c2a4e_w1.png"
    }
    Texture {
        id: images_fifties_cmp1a_png_texture
        objectName: "images/fifties_cmp1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp1a.png"
    }
    Texture {
        id: images_fifties_cmp1b_png_texture
        objectName: "images/fifties_cmp1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp1b.png"
    }
    Texture {
        id: images__0c1a4_oxy_png_texture
        objectName: "images/-0c1a4_oxy.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c1a4_oxy.png"
    }
    Texture {
        id: images_fifties_cmp4c_png_texture
        objectName: "images/fifties_cmp4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp4c.png"
    }
    Texture {
        id: images_crate27_png_texture
        objectName: "images/crate27.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate27.png"
    }
    Texture {
        id: images_crate03_png_texture
        objectName: "images/crate03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate03.png"
    }
    Texture {
        id: images_crate06_png_texture
        objectName: "images/crate06.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate06.png"
    }
    Texture {
        id: images_crete4_flr03_png_texture
        objectName: "images/crete4_flr03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr03.png"
    }
    Texture {
        id: images_crate09_png_texture
        objectName: "images/crate09.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images_crate09c_png_texture
        objectName: "images/crate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09c.png"
    }
    Texture {
        id: images_bcrate18_png_texture
        objectName: "images/bcrate18.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate18.png"
    }
    Texture {
        id: images_generic014h_png_texture
        objectName: "images/generic014h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic014h.png"
    }
    Texture {
        id: images_fifties_dr3b_png_texture
        objectName: "images/fifties_dr3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr3b.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
    }
    Texture {
        id: images_fifties_cch2_png_texture
        objectName: "images/fifties_cch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cch2.png"
    }
    Texture {
        id: images_fifties_cch1_png_texture
        objectName: "images/fifties_cch1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cch1.png"
    }
    Texture {
        id: images_fifties_dr1_png_texture
        objectName: "images/fifties_dr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr1.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images_c2a3turbine4_png_texture
        objectName: "images/c2a3turbine4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine4.png"
    }
    Texture {
        id: images_generic012_png_texture
        objectName: "images/generic012.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic012.png"
    }
    Texture {
        id: images_bcrate16_png_texture
        objectName: "images/bcrate16.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate16.png"
    }
    Texture {
        id: images_generic011_png_texture
        objectName: "images/generic011.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic011.png"
    }
    Texture {
        id: images_silo2_wet1_png_texture
        objectName: "images/silo2_wet1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wet1.png"
    }
    Texture {
        id: images_c2a3turbine2_png_texture
        objectName: "images/c2a3turbine2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine2.png"
    }
    Texture {
        id: images_silo2_wet3_png_texture
        objectName: "images/silo2_wet3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wet3.png"
    }
    Texture {
        id: images_silo2_wet4_png_texture
        objectName: "images/silo2_wet4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wet4.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_bcrate26_png_texture
        objectName: "images/bcrate26.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate26.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images__grate3b_png_texture
        objectName: "images/_grate3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate3b.png"
    }
    Texture {
        id: images__0out_rk3_png_texture
        objectName: "images/-0out_rk3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_rk3.png"
    }
    Texture {
        id: images__spotblue_png_texture
        objectName: "images/~spotblue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotblue.png"
    }
    Texture {
        id: images__0baseblue_png_texture
        objectName: "images/-0baseblue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0baseblue.png"
    }
    Texture {
        id: images__a_generic86_png_texture
        objectName: "images/+a~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86.png"
    }
    Texture {
        id: images__a_gymlight_png_texture
        objectName: "images/+a~gymlight.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~gymlight.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model1__grate3b_material
        objectName: "_grate3b"
        frameMaps: [{ colorMap: images__grate3b_png_texture }]
    }
    BrushMaterial {
        id: model9_fifties_dr3b_material
        objectName: "fifties_dr3b"
        frameMaps: [{ colorMap: images_fifties_dr3b_png_texture }]
    }
    BrushMaterial {
        id: model9__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model12_fifties_dr3b_material
        objectName: "fifties_dr3b"
        frameMaps: [{ colorMap: images_fifties_dr3b_png_texture }]
    }
    BrushMaterial {
        id: model12__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model18_crete4_flr03_material
        objectName: "crete4_flr03"
        frameMaps: [{ colorMap: images_crete4_flr03_png_texture }]
    }
    BrushMaterial {
        id: model27_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model38_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model39_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model40_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr03_material
        objectName: "crete4_flr03"
        frameMaps: [{ colorMap: images_crete4_flr03_png_texture }]
    }
    BrushMaterial {
        id: fifties_cch1_material
        objectName: "fifties_cch1"
        frameMaps: [{ colorMap: images_fifties_cch1_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
    }
    BrushMaterial {
        id: fifties_cch2_material
        objectName: "fifties_cch2"
        frameMaps: [{ colorMap: images_fifties_cch2_png_texture }]
    }
    BrushMaterial {
        id: _0c1a4_oxy_material
        objectName: "-0c1a4_oxy"
        frameMaps: [{ colorMap: images__0c1a4_oxy_png_texture }]
    }
    BrushMaterial {
        id: bcrate18_material
        objectName: "bcrate18"
        frameMaps: [{ colorMap: images_bcrate18_png_texture }]
    }
    BrushMaterial {
        id: generic011_material
        objectName: "generic011"
        frameMaps: [{ colorMap: images_generic011_png_texture }]
    }
    BrushMaterial {
        id: _spotgreen_material
        objectName: "~spotgreen"
        frameMaps: [{ colorMap: images__spotgreen_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac1b_material
        objectName: "c3a2b_reac1b"
        frameMaps: [{ colorMap: images_c3a2b_reac1b_png_texture }]
    }
    BrushMaterial {
        id: bcrate26_material
        objectName: "bcrate26"
        frameMaps: [{ colorMap: images_bcrate26_png_texture }]
    }
    BrushMaterial {
        id: c1a4_fuel3_material
        objectName: "c1a4_fuel3"
        frameMaps: [{ colorMap: images_c1a4_fuel3_png_texture }]
    }
    BrushMaterial {
        id: _0c2a4e_w1_material
        objectName: "-0c2a4e_w1"
        frameMaps: [{ colorMap: images__0c2a4e_w1_png_texture }]
    }
    BrushMaterial {
        id: bcrate16_material
        objectName: "bcrate16"
        frameMaps: [{ colorMap: images_bcrate16_png_texture }]
    }
    BrushMaterial {
        id: _0_gymlight_material
        objectName: "+0~gymlight"
        frameMaps: [{ colorMap: images__0_gymlight_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_gymlight_png_texture }]
    }
    BrushMaterial {
        id: _spotblue_material
        objectName: "~spotblue"
        frameMaps: [{ colorMap: images__spotblue_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: crate27_material
        objectName: "crate27"
        frameMaps: [{ colorMap: images_crate27_png_texture }]
    }
    BrushMaterial {
        id: crate24_material
        objectName: "crate24"
        frameMaps: [{ colorMap: images_crate24_png_texture }]
    }
    BrushMaterial {
        id: crate13_material
        objectName: "crate13"
        frameMaps: [{ colorMap: images_crate13_png_texture }]
    }
    BrushMaterial {
        id: crate12_material
        objectName: "crate12"
        frameMaps: [{ colorMap: images_crate12_png_texture }]
    }
    BrushMaterial {
        id: _grate3b_material
        objectName: "_grate3b"
        frameMaps: [{ colorMap: images__grate3b_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: silo2_wet4_material
        objectName: "silo2_wet4"
        frameMaps: [{ colorMap: images_silo2_wet4_png_texture }]
    }
    BrushMaterial {
        id: silo2_wet3_material
        objectName: "silo2_wet3"
        frameMaps: [{ colorMap: images_silo2_wet3_png_texture }]
    }
    BrushMaterial {
        id: silo2_wet1_material
        objectName: "silo2_wet1"
        frameMaps: [{ colorMap: images_silo2_wet1_png_texture }]
    }
    BrushMaterial {
        id: generic012_material
        objectName: "generic012"
        frameMaps: [{ colorMap: images_generic012_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine4_material
        objectName: "c2a3turbine4"
        frameMaps: [{ colorMap: images_c2a3turbine4_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: _0out_rk3_material
        objectName: "-0out_rk3"
        frameMaps: [{ colorMap: images__0out_rk3_png_texture }]
    }
    BrushMaterial {
        id: _0baseblue_material
        objectName: "-0baseblue"
        frameMaps: [{ colorMap: images__0baseblue_png_texture }]
    }
    BrushMaterial {
        id: crate09_material
        objectName: "crate09"
        frameMaps: [{ colorMap: images_crate09_png_texture }]
    }
    BrushMaterial {
        id: _ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr3b_material
        objectName: "fifties_dr3b"
        frameMaps: [{ colorMap: images_fifties_dr3b_png_texture }]
    }
    BrushMaterial {
        id: generic014h_material
        objectName: "generic014h"
        frameMaps: [{ colorMap: images_generic014h_png_texture }]
    }
    BrushMaterial {
        id: crate09c_material
        objectName: "crate09c"
        frameMaps: [{ colorMap: images_crate09c_png_texture }]
    }
    BrushMaterial {
        id: crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr1_material
        objectName: "fifties_dr1"
        frameMaps: [{ colorMap: images_fifties_dr1_png_texture }]
    }
    BrushMaterial {
        id: crate06_material
        objectName: "crate06"
        frameMaps: [{ colorMap: images_crate06_png_texture }]
    }
    BrushMaterial {
        id: crate03_material
        objectName: "crate03"
        frameMaps: [{ colorMap: images_crate03_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp4c_material
        objectName: "fifties_cmp4c"
        frameMaps: [{ colorMap: images_fifties_cmp4c_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp1b_material
        objectName: "fifties_cmp1b"
        frameMaps: [{ colorMap: images_fifties_cmp1b_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp1a_material
        objectName: "fifties_cmp1a"
        frameMaps: [{ colorMap: images_fifties_cmp1a_png_texture }]
    }
    BrushMaterial {
        id: generic025_material
        objectName: "generic025"
        frameMaps: [{ colorMap: images_generic025_png_texture }]
    }
    BrushMaterial {
        id: c2a3compactor1_material
        objectName: "c2a3compactor1"
        frameMaps: [{ colorMap: images_c2a3compactor1_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a3e_root
        objectName: "c2a3e_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a3e_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a3e
                castsShadows: false
                objectName: "c2a3e"
                source: "meshes/c2a3e_mesh.mesh"
                materials: [
                    _0_generic86_material,
                    _0baseblue_material,
                    _0out_rk3_material,
                    black_material,
                    c2a3turbine2_material,
                    c2a3turbine4_material,
                    generic012_material,
                    silo2_wet1_material,
                    silo2_wet3_material,
                    silo2_wet4_material,
                    sky_material,
                    _spotblue_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/_grate3b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate3b_mesh.mesh"
                castsShadows: false
                materials: [
                    model1__grate3b_material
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
                    crate12_material,
                    crate13_material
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
                    crate12_material,
                    crate13_material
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
                    crate12_material,
                    crate24_material,
                    crate27_material,
                    drkmtlt_bord11_material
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
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            position: Qt.vector3d(-10.64, 14, -1.52)
            shape: MeshShape { source: "meshes/_6_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_6_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a3compactor1_material,
                    generic012_material,
                    generic025_material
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
                    fifties_cmp1a_material,
                    fifties_cmp1b_material,
                    fifties_cmp4c_material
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
                    crate03_material,
                    crate06_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material,
                    generic014h_material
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
                    model9_fifties_dr3b_material,
                    model9__ladder1_material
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
                    model12_fifties_dr3b_material,
                    model12__ladder1_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            position: Qt.vector3d(-18.48, 14, -0.96)
            shape: MeshShape { source: "meshes/_13_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_13_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a3compactor1_material,
                    generic012_material,
                    generic025_material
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
            shape: MeshShape { source: "meshes/fifties_dr1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_dr1_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_dr1_material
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
                    fifties_cch1_material,
                    fifties_cch2_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: MeshShape { source: "meshes/bcrate18_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate18_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate18_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            position: Qt.vector3d(18.48, 27.92, -13.6)
            shape: MeshShape { source: "meshes/crete4_flr03_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crete4_flr03_mesh.mesh"
                castsShadows: false
                materials: [
                    model18_crete4_flr03_material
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
                    _0_gymlight_material,
                    _0c1a4_oxy_material,
                    _0c2a4e_w1_material,
                    black_material,
                    c1a4_fuel3_material,
                    c3a2b_reac1b_material,
                    crete4_flr03_material,
                    generic012_material,
                    _spotgreen_material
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
            shape: MeshShape { source: "meshes/_22_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_22_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate18_material,
                    crate03_material,
                    crate06_material,
                    crate09_material,
                    crate09c_material,
                    generic014h_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/generic011_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic011_mesh.mesh"
                castsShadows: false
                materials: [
                    generic011_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/black_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/black_mesh.mesh"
                castsShadows: false
                materials: [
                    black_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/crete4_flr03_mesh141.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crete4_flr03_mesh141.mesh"
                castsShadows: false
                materials: [
                    crete4_flr03_material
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
            shape: MeshShape { source: "meshes/_27_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_27_mesh.mesh"
                castsShadows: false
                materials: [
                    model27_aaatrigger_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/bcrate26_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate26_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate26_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/bcrate16_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate16_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate16_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/bcrate16_mesh155.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate16_mesh155.mesh"
                castsShadows: false
                materials: [
                    bcrate16_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/bcrate26_mesh157.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate26_mesh157.mesh"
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
            shape: MeshShape { source: "meshes/bcrate18_mesh159.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate18_mesh159.mesh"
                castsShadows: false
                materials: [
                    bcrate18_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/bcrate16_mesh161.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate16_mesh161.mesh"
                castsShadows: false
                materials: [
                    bcrate16_material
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
            shape: ConvexHullShape { source: "meshes/_35_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_35_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: MeshShape { source: "meshes/crate13_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crate13_mesh.mesh"
                castsShadows: false
                materials: [
                    crate13_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: MeshShape { source: "meshes/crate13_mesh169.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crate13_mesh169.mesh"
                castsShadows: false
                materials: [
                    crate13_material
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
                    model38_aaatrigger_material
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
                    model39_aaatrigger_material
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
                    model40_aaatrigger_material
                ]
            }
        }
    }

    // Animations:
}
