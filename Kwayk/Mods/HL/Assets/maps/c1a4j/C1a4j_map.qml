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
    // Resources
    Texture {
        id: images_crate23_png_texture
        objectName: "images/crate23.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate23.png"
    }
    Texture {
        id: images_crate06_png_texture
        objectName: "images/crate06.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate06.png"
    }
    Texture {
        id: images_fifties_ceil01_png_texture
        objectName: "images/fifties_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_ceil01.png"
    }
    Texture {
        id: images_generic031_png_texture
        objectName: "images/generic031.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic031.png"
    }
    Texture {
        id: images_crate03_png_texture
        objectName: "images/crate03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate03.png"
    }
    Texture {
        id: images_generic86d_png_texture
        objectName: "images/generic86d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic86d.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_tnnl_brd1_png_texture
        objectName: "images/tnnl_brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1.png"
    }
    Texture {
        id: images_tnnl_flr5c_png_texture
        objectName: "images/tnnl_flr5c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr5c.png"
    }
    Texture {
        id: images_tnnl_lgtbrd2_png_texture
        objectName: "images/tnnl_lgtbrd2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_lgtbrd2.png"
    }
    Texture {
        id: images__0_fifts_lght01_png_texture
        objectName: "images/+0~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght01.png"
    }
    Texture {
        id: images_tnnl_w12d4_png_texture
        objectName: "images/tnnl_w12d4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12d4.png"
    }
    Texture {
        id: images_crate21_png_texture
        objectName: "images/crate21.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate21.png"
    }
    Texture {
        id: images_crate08b_png_texture
        objectName: "images/crate08b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate08b.png"
    }
    Texture {
        id: images__grate4a_png_texture
        objectName: "images/_grate4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate4a.png"
    }
    Texture {
        id: images_crate08_png_texture
        objectName: "images/crate08.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate08.png"
    }
    Texture {
        id: images_fifties_dr1_png_texture
        objectName: "images/fifties_dr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr1.png"
    }
    Texture {
        id: images_crate02b_png_texture
        objectName: "images/crate02b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate02b.png"
    }
    Texture {
        id: images_crate13_png_texture
        objectName: "images/crate13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate13.png"
    }
    Texture {
        id: images_crate12_png_texture
        objectName: "images/crate12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate12.png"
    }
    Texture {
        id: images_crate09c_png_texture
        objectName: "images/crate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09c.png"
    }
    Texture {
        id: images__a_fifts_lght01_png_texture
        objectName: "images/+a~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght01.png"
    }
    Texture {
        id: images_crete3_flr05_png_texture
        objectName: "images/crete3_flr05.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr05.png"
    }
    Texture {
        id: images_crate09_png_texture
        objectName: "images/crate09.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09.png"
    }
    Texture {
        id: images_crete3_flr04_png_texture
        objectName: "images/crete3_flr04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr04.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images__0silo2_p2b_png_texture
        objectName: "images/-0silo2_p2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p2b.png"
    }
    Texture {
        id: images_generic014h_png_texture
        objectName: "images/generic014h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic014h.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_crete3_wall01_png_texture
        objectName: "images/crete3_wall01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_wall01.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images__0_fifts_lght3_png_texture
        objectName: "images/+0~fifts_lght3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght3.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images__a_fifts_lght3_png_texture
        objectName: "images/+a~fifts_lght3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght3.png"
    }
    Texture {
        id: images__a_generic86r_png_texture
        objectName: "images/+a~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86r.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model3_stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: model4_stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: model6__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model14_fifties_dr1_material
        objectName: "fifties_dr1"
        frameMaps: [{ colorMap: images_fifties_dr1_png_texture }]
    }
    BrushMaterial {
        id: crate08b_material
        objectName: "crate08b"
        frameMaps: [{ colorMap: images_crate08b_png_texture }]
    }
    BrushMaterial {
        id: crate08_material
        objectName: "crate08"
        frameMaps: [{ colorMap: images_crate08_png_texture }]
    }
    BrushMaterial {
        id: crate21_material
        objectName: "crate21"
        frameMaps: [{ colorMap: images_crate21_png_texture }]
    }
    BrushMaterial {
        id: crate02b_material
        objectName: "crate02b"
        frameMaps: [{ colorMap: images_crate02b_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght01_material
        objectName: "+0~fifts_lght01"
        frameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: crate13_material
        objectName: "crate13"
        frameMaps: [{ colorMap: images_crate13_png_texture }]
    }
    BrushMaterial {
        id: generic014h_material
        objectName: "generic014h"
        frameMaps: [{ colorMap: images_generic014h_png_texture }]
    }
    BrushMaterial {
        id: crate23_material
        objectName: "crate23"
        frameMaps: [{ colorMap: images_crate23_png_texture }]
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
        id: crate03_material
        objectName: "crate03"
        frameMaps: [{ colorMap: images_crate03_png_texture }]
    }
    BrushMaterial {
        id: crate06_material
        objectName: "crate06"
        frameMaps: [{ colorMap: images_crate06_png_texture }]
    }
    BrushMaterial {
        id: crate09_material
        objectName: "crate09"
        frameMaps: [{ colorMap: images_crate09_png_texture }]
    }
    BrushMaterial {
        id: crete3_wall01_material
        objectName: "crete3_wall01"
        frameMaps: [{ colorMap: images_crete3_wall01_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12d4_material
        objectName: "tnnl_w12d4"
        frameMaps: [{ colorMap: images_tnnl_w12d4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_lgtbrd2_material
        objectName: "tnnl_lgtbrd2"
        frameMaps: [{ colorMap: images_tnnl_lgtbrd2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr5c_material
        objectName: "tnnl_flr5c"
        frameMaps: [{ colorMap: images_tnnl_flr5c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_brd1_material
        objectName: "tnnl_brd1"
        frameMaps: [{ colorMap: images_tnnl_brd1_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: generic86d_material
        objectName: "generic86d"
        frameMaps: [{ colorMap: images_generic86d_png_texture }]
    }
    BrushMaterial {
        id: generic031_material
        objectName: "generic031"
        frameMaps: [{ colorMap: images_generic031_png_texture }]
    }
    BrushMaterial {
        id: fifties_ceil01_material
        objectName: "fifties_ceil01"
        frameMaps: [{ colorMap: images_fifties_ceil01_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr05_material
        objectName: "crete3_flr05"
        frameMaps: [{ colorMap: images_crete3_flr05_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p2b_material
        objectName: "-0silo2_p2b"
        frameMaps: [{ colorMap: images__0silo2_p2b_png_texture }]
    }
    BrushMaterial {
        id: _a_fifts_lght01_material
        objectName: "+a~fifts_lght01"
        frameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght3_material
        objectName: "+0~fifts_lght3"
        frameMaps: [{ colorMap: images__0_fifts_lght3_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght3_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr1_material
        objectName: "fifties_dr1"
        frameMaps: [{ colorMap: images_fifties_dr1_png_texture }]
    }
    BrushMaterial {
        id: crate12_material
        objectName: "crate12"
        frameMaps: [{ colorMap: images_crate12_png_texture }]
    }
    BrushMaterial {
        id: _grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c1a4j_root
        objectName: "c1a4j_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c1a4j_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c1a4j
                castsShadows: false
                objectName: "c1a4j"
                source: "meshes/c1a4j_mesh.mesh"
                materials: [
                    _0_fifts_lght01_material,
                    _0_fifts_lght3_material,
                    _0_generic86r_material,
                    _a_fifts_lght01_material,
                    _0silo2_p2b_material,
                    babtech_ceil01_material,
                    black_material,
                    crete3_flr04_material,
                    crete3_flr05_material,
                    crete3_wall01_material,
                    fifties_ceil01_material,
                    generic031_material,
                    generic86d_material,
                    stripes2_material,
                    tnnl_brd1_material,
                    tnnl_flr5c_material,
                    tnnl_lgtbrd2_material,
                    tnnl_w12d4_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            position: Qt.vector3d(15.08, 6.42, -9.81)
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
            shape: MeshShape { source: "meshes/stripes2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/stripes2_mesh.mesh"
                castsShadows: false
                materials: [
                    model3_stripes2_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/stripes2_mesh49.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/stripes2_mesh49.mesh"
                castsShadows: false
                materials: [
                    model4_stripes2_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/fifties_ceil01_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_ceil01_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_ceil01_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh.mesh"
                castsShadows: false
                materials: [
                    model6__grate4a_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: ConvexHullShape { source: "meshes/_0silo2_p2b_mesh57.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_0silo2_p2b_mesh57.mesh"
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
            shape: MeshShape { source: "meshes/fifties_ceil01_mesh59.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_ceil01_mesh59.mesh"
                castsShadows: false
                materials: [
                    fifties_ceil01_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: ConvexHullShape { source: "meshes/fifties_ceil01_mesh61.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/fifties_ceil01_mesh61.mesh"
                castsShadows: false
                materials: [
                    fifties_ceil01_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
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
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/fifties_dr1_mesh67.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_dr1_mesh67.mesh"
                castsShadows: false
                materials: [
                    fifties_dr1_material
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
            shape: ConvexHullShape { source: "meshes/fifties_dr1_mesh71.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/fifties_dr1_mesh71.mesh"
                castsShadows: false
                materials: [
                    fifties_dr1_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/fifties_dr1_mesh73.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_dr1_mesh73.mesh"
                castsShadows: false
                materials: [
                    model14_fifties_dr1_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/fifties_dr1_mesh75.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_dr1_mesh75.mesh"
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
            shape: ConvexHullShape { source: "meshes/tnnl_w12d4_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/tnnl_w12d4_mesh.mesh"
                castsShadows: false
                materials: [
                    tnnl_w12d4_material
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
                    crate12_material,
                    crate13_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            position: Qt.vector3d(14.08, 0.33, -9.36)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-14.08, -0.33, 9.36)
                shape: ConvexHullShape { source: "meshes/crate02b_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-14.08, -0.33, 9.36)
                source: "meshes/crate02b_mesh.mesh"
                castsShadows: false
                materials: [
                    crate02b_material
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
                    crate12_material,
                    crate13_material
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
                    crate12_material,
                    crate13_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            position: Qt.vector3d(14.8, 0.25, -10.48)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-14.8, -0.25, 10.48)
                shape: ConvexHullShape { source: "meshes/_21_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-14.8, -0.25, 10.48)
                source: "meshes/_21_mesh.mesh"
                castsShadows: false
                materials: [
                    crate08_material,
                    crate08b_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            position: Qt.vector3d(15.29, 0.25, -10.32)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-15.29, -0.25, 10.32)
                shape: ConvexHullShape { source: "meshes/_22_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-15.29, -0.25, 10.32)
                source: "meshes/_22_mesh.mesh"
                castsShadows: false
                materials: [
                    crate08_material,
                    crate08b_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            position: Qt.vector3d(16.24, 0.26, -10.48)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-16.24, -0.26, 10.48)
                shape: ConvexHullShape { source: "meshes/_23_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-16.24, -0.26, 10.48)
                source: "meshes/_23_mesh.mesh"
                castsShadows: false
                materials: [
                    crate08_material,
                    crate08b_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            position: Qt.vector3d(14.96, 0.25, -8.88)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-14.96, -0.25, 8.88)
                shape: ConvexHullShape { source: "meshes/_24_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-14.96, -0.25, 8.88)
                source: "meshes/_24_mesh.mesh"
                castsShadows: false
                materials: [
                    crate21_material,
                    crate23_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            position: Qt.vector3d(15.28, 0.25, -9.68)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-15.28, -0.25, 9.68)
                shape: ConvexHullShape { source: "meshes/_25_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-15.28, -0.25, 9.68)
                source: "meshes/_25_mesh.mesh"
                castsShadows: false
                materials: [
                    crate21_material,
                    crate23_material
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
                    crate12_material,
                    crate13_material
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
    }

    // Animations:
}
