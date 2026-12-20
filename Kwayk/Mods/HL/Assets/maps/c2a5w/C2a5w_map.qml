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
        id: images_out_wall10_png_texture
        objectName: "images/out_wall10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall10.png"
    }
    Texture {
        id: images_crate06_png_texture
        objectName: "images/crate06.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate06.png"
    }
    Texture {
        id: images_crete3_flr04_png_texture
        objectName: "images/crete3_flr04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr04.png"
    }
    Texture {
        id: images_crete4_flr01_png_texture
        objectName: "images/crete4_flr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr01.png"
    }
    Texture {
        id: images_crate03_png_texture
        objectName: "images/crate03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate03.png"
    }
    Texture {
        id: images_fifties_dsk2_png_texture
        objectName: "images/fifties_dsk2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk2.png"
    }
    Texture {
        id: images_out_roof2a_png_texture
        objectName: "images/out_roof2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_roof2a.png"
    }
    Texture {
        id: images_out_roof2b_png_texture
        objectName: "images/out_roof2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_roof2b.png"
    }
    Texture {
        id: images_out_roof4_png_texture
        objectName: "images/out_roof4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_roof4.png"
    }
    Texture {
        id: images_out_snd2_png_texture
        objectName: "images/out_snd2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snd2.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images_out_snd2c_png_texture
        objectName: "images/out_snd2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snd2c.png"
    }
    Texture {
        id: images_out_w6b_png_texture
        objectName: "images/out_w6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w6b.png"
    }
    Texture {
        id: images__razor1_png_texture
        objectName: "images/_razor1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_razor1.png"
    }
    Texture {
        id: images_generic011_png_texture
        objectName: "images/generic011.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic011.png"
    }
    Texture {
        id: images_xcrate10a_png_texture
        objectName: "images/xcrate10a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10a.png"
    }
    Texture {
        id: images_xcrate10b_png_texture
        objectName: "images/xcrate10b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10b.png"
    }
    Texture {
        id: images__rustyrungs_png_texture
        objectName: "images/_rustyrungs.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rustyrungs.png"
    }
    Texture {
        id: images_xcrate10c_png_texture
        objectName: "images/xcrate10c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10c.png"
    }
    Texture {
        id: images_xcrate10d_png_texture
        objectName: "images/xcrate10d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10d.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images__out_net1b_png_texture
        objectName: "images/_out_net1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_out_net1b.png"
    }
    Texture {
        id: images__ladder3a_png_texture
        objectName: "images/_ladder3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder3a.png"
    }
    Texture {
        id: images_generic68_png_texture
        objectName: "images/generic68.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic68.png"
    }
    Texture {
        id: images_out_cac2_png_texture
        objectName: "images/out_cac2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_cac2.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_out_cac1_png_texture
        objectName: "images/out_cac1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_cac1.png"
    }
    Texture {
        id: images_ammo02_png_texture
        objectName: "images/ammo02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo02.png"
    }
    Texture {
        id: images__0_light4a_png_texture
        objectName: "images/+0~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light4a.png"
    }
    Texture {
        id: images__0_light6a_png_texture
        objectName: "images/+0~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light6a.png"
    }
    Texture {
        id: images__0out_rk3_png_texture
        objectName: "images/-0out_rk3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_rk3.png"
    }
    Texture {
        id: images__0out_rk4_png_texture
        objectName: "images/-0out_rk4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_rk4.png"
    }
    Texture {
        id: images_ammo01_png_texture
        objectName: "images/ammo01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo01.png"
    }
    Texture {
        id: images_crete2_flr03c_png_texture
        objectName: "images/crete2_flr03c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete2_flr03c.png"
    }
    Texture {
        id: images_generic014h_png_texture
        objectName: "images/generic014h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic014h.png"
    }
    Texture {
        id: images_ammo03_png_texture
        objectName: "images/ammo03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo03.png"
    }
    Texture {
        id: images_ammo04_png_texture
        objectName: "images/ammo04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo04.png"
    }
    Texture {
        id: images_crate09c_png_texture
        objectName: "images/crate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09c.png"
    }
    Texture {
        id: images_c1a4b_w3b_png_texture
        objectName: "images/c1a4b_w3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w3b.png"
    }
    Texture {
        id: images_c1a4i_w1c_png_texture
        objectName: "images/c1a4i_w1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4i_w1c.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images_crate09_png_texture
        objectName: "images/crate09.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09.png"
    }
    Texture {
        id: images_crete1_wall01_png_texture
        objectName: "images/crete1_wall01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete1_wall01.png"
    }
    Texture {
        id: images_c2a5w_sign_png_texture
        objectName: "images/c2a5w_sign.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a5w_sign.png"
    }
    Texture {
        id: images_con1_wall01p_png_texture
        objectName: "images/con1_wall01p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_wall01p.png"
    }
    Texture {
        id: images__a_light4a_png_texture
        objectName: "images/+a~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light4a.png"
    }
    Texture {
        id: images__a_light6a_png_texture
        objectName: "images/+a~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light6a.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model3__ladder3a_material
        objectName: "_ladder3a"
        frameMaps: [{ colorMap: images__ladder3a_png_texture }]
    }
    BrushMaterial {
        id: model6__ladder3a_material
        objectName: "_ladder3a"
        frameMaps: [{ colorMap: images__ladder3a_png_texture }]
    }
    BrushMaterial {
        id: model24__out_net1b_material
        objectName: "_out_net1b"
        frameMaps: [{ colorMap: images__out_net1b_png_texture }]
    }
    BrushMaterial {
        id: model25__out_net1b_material
        objectName: "_out_net1b"
        frameMaps: [{ colorMap: images__out_net1b_png_texture }]
    }
    BrushMaterial {
        id: model26__rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: model27__razor1_material
        objectName: "_razor1"
        frameMaps: [{ colorMap: images__razor1_png_texture }]
    }
    BrushMaterial {
        id: _out_net1b_material
        objectName: "_out_net1b"
        frameMaps: [{ colorMap: images__out_net1b_png_texture }]
    }
    BrushMaterial {
        id: crate09_material
        objectName: "crate09"
        frameMaps: [{ colorMap: images_crate09_png_texture }]
    }
    BrushMaterial {
        id: crate06_material
        objectName: "crate06"
        frameMaps: [{ colorMap: images_crate06_png_texture }]
    }
    BrushMaterial {
        id: _0_light4a_material
        objectName: "+0~light4a"
        frameMaps: [{ colorMap: images__0_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light4a_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: _rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: crate03_material
        objectName: "crate03"
        frameMaps: [{ colorMap: images_crate03_png_texture }]
    }
    BrushMaterial {
        id: _razor1_material
        objectName: "_razor1"
        frameMaps: [{ colorMap: images__razor1_png_texture }]
    }
    BrushMaterial {
        id: generic014h_material
        objectName: "generic014h"
        frameMaps: [{ colorMap: images_generic014h_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: crate09c_material
        objectName: "crate09c"
        frameMaps: [{ colorMap: images_crate09c_png_texture }]
    }
    BrushMaterial {
        id: generic011_material
        objectName: "generic011"
        frameMaps: [{ colorMap: images_generic011_png_texture }]
    }
    BrushMaterial {
        id: con1_wall01p_material
        objectName: "con1_wall01p"
        frameMaps: [{ colorMap: images_con1_wall01p_png_texture }]
    }
    BrushMaterial {
        id: out_snd2c_material
        objectName: "out_snd2c"
        frameMaps: [{ colorMap: images_out_snd2c_png_texture }]
    }
    BrushMaterial {
        id: out_snd2_material
        objectName: "out_snd2"
        frameMaps: [{ colorMap: images_out_snd2_png_texture }]
    }
    BrushMaterial {
        id: out_roof4_material
        objectName: "out_roof4"
        frameMaps: [{ colorMap: images_out_roof4_png_texture }]
    }
    BrushMaterial {
        id: out_roof2b_material
        objectName: "out_roof2b"
        frameMaps: [{ colorMap: images_out_roof2b_png_texture }]
    }
    BrushMaterial {
        id: out_roof2a_material
        objectName: "out_roof2a"
        frameMaps: [{ colorMap: images_out_roof2a_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk2_material
        objectName: "fifties_dsk2"
        frameMaps: [{ colorMap: images_fifties_dsk2_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr01_material
        objectName: "crete4_flr01"
        frameMaps: [{ colorMap: images_crete4_flr01_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: crete2_flr03c_material
        objectName: "crete2_flr03c"
        frameMaps: [{ colorMap: images_crete2_flr03c_png_texture }]
    }
    BrushMaterial {
        id: crete1_wall01_material
        objectName: "crete1_wall01"
        frameMaps: [{ colorMap: images_crete1_wall01_png_texture }]
    }
    BrushMaterial {
        id: out_w6b_material
        objectName: "out_w6b"
        frameMaps: [{ colorMap: images_out_w6b_png_texture }]
    }
    BrushMaterial {
        id: c2a5w_sign_material
        objectName: "c2a5w_sign"
        frameMaps: [{ colorMap: images_c2a5w_sign_png_texture }]
    }
    BrushMaterial {
        id: c1a4i_w1c_material
        objectName: "c1a4i_w1c"
        frameMaps: [{ colorMap: images_c1a4i_w1c_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w3b_material
        objectName: "c1a4b_w3b"
        frameMaps: [{ colorMap: images_c1a4b_w3b_png_texture }]
    }
    BrushMaterial {
        id: ammo04_material
        objectName: "ammo04"
        frameMaps: [{ colorMap: images_ammo04_png_texture }]
    }
    BrushMaterial {
        id: ammo03_material
        objectName: "ammo03"
        frameMaps: [{ colorMap: images_ammo03_png_texture }]
    }
    BrushMaterial {
        id: ammo02_material
        objectName: "ammo02"
        frameMaps: [{ colorMap: images_ammo02_png_texture }]
    }
    BrushMaterial {
        id: ammo01_material
        objectName: "ammo01"
        frameMaps: [{ colorMap: images_ammo01_png_texture }]
    }
    BrushMaterial {
        id: _0out_rk4_material
        objectName: "-0out_rk4"
        frameMaps: [{ colorMap: images__0out_rk4_png_texture }]
    }
    BrushMaterial {
        id: _0out_rk3_material
        objectName: "-0out_rk3"
        frameMaps: [{ colorMap: images__0out_rk3_png_texture }]
    }
    BrushMaterial {
        id: _0_light6a_material
        objectName: "+0~light6a"
        frameMaps: [{ colorMap: images__0_light6a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light6a_png_texture }]
    }
    BrushMaterial {
        id: out_cac2_material
        objectName: "out_cac2"
        frameMaps: [{ colorMap: images_out_cac2_png_texture }]
    }
    BrushMaterial {
        id: generic68_material
        objectName: "generic68"
        frameMaps: [{ colorMap: images_generic68_png_texture }]
    }
    BrushMaterial {
        id: out_cac1_material
        objectName: "out_cac1"
        frameMaps: [{ colorMap: images_out_cac1_png_texture }]
    }
    BrushMaterial {
        id: _ladder3a_material
        objectName: "_ladder3a"
        frameMaps: [{ colorMap: images__ladder3a_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: xcrate10d_material
        objectName: "xcrate10d"
        frameMaps: [{ colorMap: images_xcrate10d_png_texture }]
    }
    BrushMaterial {
        id: xcrate10c_material
        objectName: "xcrate10c"
        frameMaps: [{ colorMap: images_xcrate10c_png_texture }]
    }
    BrushMaterial {
        id: xcrate10b_material
        objectName: "xcrate10b"
        frameMaps: [{ colorMap: images_xcrate10b_png_texture }]
    }
    BrushMaterial {
        id: xcrate10a_material
        objectName: "xcrate10a"
        frameMaps: [{ colorMap: images_xcrate10a_png_texture }]
    }
    BrushMaterial {
        id: out_wall10_material
        objectName: "out_wall10"
        frameMaps: [{ colorMap: images_out_wall10_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a5w_root
        objectName: "c2a5w_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a5w_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a5w
                castsShadows: false
                objectName: "c2a5w"
                source: "meshes/c2a5w_mesh.mesh"
                materials: [
                    _0_light4a_material,
                    _0_light6a_material,
                    _0out_rk3_material,
                    _0out_rk4_material,
                    ammo01_material,
                    ammo02_material,
                    ammo03_material,
                    ammo04_material,
                    c1a4b_w3b_material,
                    c1a4i_w1c_material,
                    c2a5w_sign_material,
                    con1_wall01p_material,
                    crete1_wall01_material,
                    crete2_flr03c_material,
                    crete3_flr04_material,
                    crete4_flr01_material,
                    fifties_dsk2_material,
                    out_roof2a_material,
                    out_roof2b_material,
                    out_roof4_material,
                    out_snd2_material,
                    out_snd2c_material,
                    out_w6b_material,
                    out_wall10_material,
                    xcrate10a_material,
                    xcrate10b_material,
                    xcrate10c_material,
                    xcrate10d_material,
                    sky_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: ConvexHullShape { source: "meshes/_1_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_1_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/_ladder3a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder3a_mesh.mesh"
                castsShadows: false
                materials: [
                    model3__ladder3a_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4b_w3b_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4b_w3b_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3b_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: ConvexHullShape { source: "meshes/out_snd2_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/out_snd2_mesh.mesh"
                castsShadows: false
                materials: [
                    out_snd2_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/_ladder3a_mesh77.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder3a_mesh77.mesh"
                castsShadows: false
                materials: [
                    model6__ladder3a_material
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
                    fifties_dsk2_material,
                    generic68_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/out_cac2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_cac2_mesh.mesh"
                castsShadows: false
                materials: [
                    out_cac2_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/out_cac2_mesh87.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_cac2_mesh87.mesh"
                castsShadows: false
                materials: [
                    out_cac2_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/out_cac2_mesh89.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_cac2_mesh89.mesh"
                castsShadows: false
                materials: [
                    out_cac2_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/out_cac2_mesh91.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_cac2_mesh91.mesh"
                castsShadows: false
                materials: [
                    out_cac2_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/out_cac2_mesh93.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_cac2_mesh93.mesh"
                castsShadows: false
                materials: [
                    out_cac2_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/out_cac1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_cac1_mesh.mesh"
                castsShadows: false
                materials: [
                    out_cac1_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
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
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/out_cac2_mesh103.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_cac2_mesh103.mesh"
                castsShadows: false
                materials: [
                    out_cac2_material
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
            shape: MeshShape { source: "meshes/out_cac2_mesh109.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_cac2_mesh109.mesh"
                castsShadows: false
                materials: [
                    out_cac2_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/out_cac2_mesh111.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_cac2_mesh111.mesh"
                castsShadows: false
                materials: [
                    out_cac2_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: MeshShape { source: "meshes/out_cac2_mesh113.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_cac2_mesh113.mesh"
                castsShadows: false
                materials: [
                    out_cac2_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: MeshShape { source: "meshes/out_cac2_mesh115.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_cac2_mesh115.mesh"
                castsShadows: false
                materials: [
                    out_cac2_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/black_mesh117.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/black_mesh117.mesh"
                castsShadows: false
                materials: [
                    black_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/black_mesh119.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/black_mesh119.mesh"
                castsShadows: false
                materials: [
                    black_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/_out_net1b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_out_net1b_mesh.mesh"
                castsShadows: false
                materials: [
                    model24__out_net1b_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/_out_net1b_mesh125.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_out_net1b_mesh125.mesh"
                castsShadows: false
                materials: [
                    model25__out_net1b_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: MeshShape { source: "meshes/_rustyrungs_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rustyrungs_mesh.mesh"
                castsShadows: false
                materials: [
                    model26__rustyrungs_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            shape: MeshShape { source: "meshes/_razor1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_razor1_mesh.mesh"
                castsShadows: false
                materials: [
                    model27__razor1_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            position: Qt.vector3d(4.8, 9.55, -14.88)
            shape: MeshShape { source: "meshes/_28_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_28_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    generic011_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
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
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/out_cac2_mesh163.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_cac2_mesh163.mesh"
                castsShadows: false
                materials: [
                    out_cac2_material
                ]
            }
        }
    }

    // Animations:
}
