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
    // Resources
    Texture {
        id: images_tnnl_w1b_png_texture
        objectName: "images/tnnl_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w1b.png"
    }
    Texture {
        id: images_metal_wall05d_png_texture
        objectName: "images/metal_wall05d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/metal_wall05d.png"
    }
    Texture {
        id: images_out_grvl2b_png_texture
        objectName: "images/out_grvl2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_grvl2b.png"
    }
    Texture {
        id: images_out_grvl3_png_texture
        objectName: "images/out_grvl3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_grvl3.png"
    }
    Texture {
        id: images_out_mud1_png_texture
        objectName: "images/out_mud1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_mud1.png"
    }
    Texture {
        id: images_out_snd1_png_texture
        objectName: "images/out_snd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snd1.png"
    }
    Texture {
        id: images_out_wall2c_png_texture
        objectName: "images/out_wall2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall2c.png"
    }
    Texture {
        id: images_sign80_png_texture
        objectName: "images/sign80.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign80.png"
    }
    Texture {
        id: images_silo2_c1b_png_texture
        objectName: "images/silo2_c1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_c1b.png"
    }
    Texture {
        id: images_tnnl_w12c3_png_texture
        objectName: "images/tnnl_w12c3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12c3.png"
    }
    Texture {
        id: images_tnnl_w12c3b_png_texture
        objectName: "images/tnnl_w12c3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12c3b.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images__ladder3b_png_texture
        objectName: "images/_ladder3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder3b.png"
    }
    Texture {
        id: images__watergreen_png_texture
        objectName: "images/!watergreen.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!watergreen.png"
    }
    Texture {
        id: images_fifties_dr6a_png_texture
        objectName: "images/fifties_dr6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr6a.png"
    }
    Texture {
        id: images_generic46_png_texture
        objectName: "images/generic46.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic46.png"
    }
    Texture {
        id: images_xcrate6_png_texture
        objectName: "images/xcrate6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate6.png"
    }
    Texture {
        id: images_xcrate6b_png_texture
        objectName: "images/xcrate6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate6b.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_c3a2a_tnk1b_png_texture
        objectName: "images/c3a2a_tnk1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_tnk1b.png"
    }
    Texture {
        id: images__0out_crt2a_png_texture
        objectName: "images/-0out_crt2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_crt2a.png"
    }
    Texture {
        id: images__0out_wter_png_texture
        objectName: "images/-0out_wter.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_wter.png"
    }
    Texture {
        id: images_c2a3turbine2_png_texture
        objectName: "images/c2a3turbine2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine2.png"
    }
    Texture {
        id: images_generic034_png_texture
        objectName: "images/generic034.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic034.png"
    }
    Texture {
        id: images_generic034a_png_texture
        objectName: "images/generic034a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic034a.png"
    }
    Texture {
        id: images__0out_rk3_png_texture
        objectName: "images/-0out_rk3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_rk3.png"
    }
    Texture {
        id: images_c2a3turbine4_png_texture
        objectName: "images/c2a3turbine4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine4.png"
    }
    Texture {
        id: images_c2a4_sign5_png_texture
        objectName: "images/c2a4_sign5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_sign5.png"
    }
    Texture {
        id: images__0silo2_p1_png_texture
        objectName: "images/-0silo2_p1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p1.png"
    }
    Texture {
        id: images_c2a4_brd1_png_texture
        objectName: "images/c2a4_brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_brd1.png"
    }
    Texture {
        id: images__a_generic86_png_texture
        objectName: "images/+a~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model17__ladder3b_material
        objectName: "_ladder3b"
        frameMaps: [{ colorMap: images__ladder3b_png_texture }]
    }
    BrushMaterial {
        id: xcrate6b_material
        objectName: "xcrate6b"
        frameMaps: [{ colorMap: images_xcrate6b_png_texture }]
    }
    BrushMaterial {
        id: _0out_rk3_material
        objectName: "-0out_rk3"
        frameMaps: [{ colorMap: images__0out_rk3_png_texture }]
    }
    BrushMaterial {
        id: xcrate6_material
        objectName: "xcrate6"
        frameMaps: [{ colorMap: images_xcrate6_png_texture }]
    }
    BrushMaterial {
        id: _0out_wter_material
        objectName: "-0out_wter"
        frameMaps: [{ colorMap: images__0out_wter_png_texture }]
    }
    BrushMaterial {
        id: generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: _0out_crt2a_material
        objectName: "-0out_crt2a"
        frameMaps: [{ colorMap: images__0out_crt2a_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_tnk1b_material
        objectName: "c3a2a_tnk1b"
        frameMaps: [{ colorMap: images_c3a2a_tnk1b_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12c3_material
        objectName: "tnnl_w12c3"
        frameMaps: [{ colorMap: images_tnnl_w12c3_png_texture }]
    }
    BrushMaterial {
        id: metal_wall05d_material
        objectName: "metal_wall05d"
        frameMaps: [{ colorMap: images_metal_wall05d_png_texture }]
    }
    BrushMaterial {
        id: generic034a_material
        objectName: "generic034a"
        frameMaps: [{ colorMap: images_generic034a_png_texture }]
    }
    BrushMaterial {
        id: out_grvl2b_material
        objectName: "out_grvl2b"
        frameMaps: [{ colorMap: images_out_grvl2b_png_texture }]
    }
    BrushMaterial {
        id: out_grvl3_material
        objectName: "out_grvl3"
        frameMaps: [{ colorMap: images_out_grvl3_png_texture }]
    }
    BrushMaterial {
        id: generic034_material
        objectName: "generic034"
        frameMaps: [{ colorMap: images_generic034_png_texture }]
    }
    BrushMaterial {
        id: out_mud1_material
        objectName: "out_mud1"
        frameMaps: [{ colorMap: images_out_mud1_png_texture }]
    }
    BrushMaterial {
        id: out_snd1_material
        objectName: "out_snd1"
        frameMaps: [{ colorMap: images_out_snd1_png_texture }]
    }
    BrushMaterial {
        id: c2a4_sign5_material
        objectName: "c2a4_sign5"
        frameMaps: [{ colorMap: images_c2a4_sign5_png_texture }]
    }
    BrushMaterial {
        id: out_wall2c_material
        objectName: "out_wall2c"
        frameMaps: [{ colorMap: images_out_wall2c_png_texture }]
    }
    BrushMaterial {
        id: sign80_material
        objectName: "sign80"
        frameMaps: [{ colorMap: images_sign80_png_texture }]
    }
    BrushMaterial {
        id: c2a4_brd1_material
        objectName: "c2a4_brd1"
        frameMaps: [{ colorMap: images_c2a4_brd1_png_texture }]
    }
    BrushMaterial {
        id: silo2_c1b_material
        objectName: "silo2_c1b"
        frameMaps: [{ colorMap: images_silo2_c1b_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr6a_material
        objectName: "fifties_dr6a"
        frameMaps: [{ colorMap: images_fifties_dr6a_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine4_material
        objectName: "c2a3turbine4"
        frameMaps: [{ colorMap: images_c2a3turbine4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12c3b_material
        objectName: "tnnl_w12c3b"
        frameMaps: [{ colorMap: images_tnnl_w12c3b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w1b_material
        objectName: "tnnl_w1b"
        frameMaps: [{ colorMap: images_tnnl_w1b_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: _ladder3b_material
        objectName: "_ladder3b"
        frameMaps: [{ colorMap: images__ladder3b_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p1_material
        objectName: "-0silo2_p1"
        frameMaps: [{ colorMap: images__0silo2_p1_png_texture }]
    }
    WaterMaterial {
        id: _watergreen_material
        objectName: "!watergreen"
        colorMap: images__watergreen_png_texture
        waterColor: "#212910"
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a4_root
        objectName: "c2a4_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a4_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a4
                castsShadows: false
                objectName: "c2a4"
                source: "meshes/c2a4_mesh.mesh"
                materials: [
                    _0_generic86_material,
                    _0out_crt2a_material,
                    _0out_rk3_material,
                    _0out_wter_material,
                    _0silo2_p1_material,
                    c2a3turbine2_material,
                    c2a3turbine4_material,
                    c2a4_brd1_material,
                    c2a4_sign5_material,
                    generic034_material,
                    generic034a_material,
                    metal_wall05d_material,
                    out_grvl2b_material,
                    out_grvl3_material,
                    out_mud1_material,
                    out_snd1_material,
                    out_wall2c_material,
                    sign80_material,
                    silo2_c1b_material,
                    tnnl_w12c3_material,
                    tnnl_w12c3b_material,
                    tnnl_w1b_material,
                    sky_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder3b_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder3b_mesh.mesh"
                castsShadows: false
                materials: [
                    _ladder3b_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/_watergreen_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_watergreen_mesh.mesh"
                castsShadows: false
                materials: [
                    _watergreen_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/fifties_dr6a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_dr6a_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_dr6a_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            position: Qt.vector3d(-4.66, 1, -3.75)
            shape: MeshShape { source: "meshes/_4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_4_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a4_brd1_material,
                    generic46_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: ConvexHullShape { source: "meshes/_watergreen_mesh67.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_watergreen_mesh67.mesh"
                castsShadows: false
                materials: [
                    _watergreen_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: ConvexHullShape { source: "meshes/c2a3turbine2_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c2a3turbine2_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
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
                    xcrate6_material,
                    xcrate6b_material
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
                    xcrate6_material,
                    xcrate6b_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: ConvexHullShape { source: "meshes/_9_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_9_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: ConvexHullShape { source: "meshes/_watergreen_mesh83.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_watergreen_mesh83.mesh"
                castsShadows: false
                materials: [
                    _watergreen_material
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
                    c2a3turbine2_material,
                    black_material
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
                    c2a3turbine2_material,
                    black_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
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
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/black_mesh93.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/black_mesh93.mesh"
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
            shape: MeshShape { source: "meshes/c3a2a_tnk1b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a2a_tnk1b_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a2a_tnk1b_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: ConvexHullShape { source: "meshes/c2a3turbine2_mesh99.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c2a3turbine2_mesh99.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: MeshShape { source: "meshes/_ladder3b_mesh101.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder3b_mesh101.mesh"
                castsShadows: false
                materials: [
                    model17__ladder3b_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: ConvexHullShape { source: "meshes/_18_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_18_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
    }

    // Animations:
}
