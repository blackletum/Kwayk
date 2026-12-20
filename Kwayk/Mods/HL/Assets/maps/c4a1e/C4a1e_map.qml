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
    // Resources
    Texture {
        id: images_tech_w4_png_texture
        objectName: "images/tech_w4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_w4.png"
    }
    Texture {
        id: images_scrollxen1_png_texture
        objectName: "images/scrollxen1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/scrollxen1.png"
    }
    Texture {
        id: images_xeno_gird2_png_texture
        objectName: "images/xeno_gird2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_gird2.png"
    }
    Texture {
        id: images_xeno_bn4_png_texture
        objectName: "images/xeno_bn4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_bn4.png"
    }
    Texture {
        id: images_xeno_8brd1_png_texture
        objectName: "images/xeno_8brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_8brd1.png"
    }
    Texture {
        id: images_tech_supbrd1_png_texture
        objectName: "images/tech_supbrd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_supbrd1.png"
    }
    Texture {
        id: images_xeno_6aw1b_png_texture
        objectName: "images/xeno_6aw1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6aw1b.png"
    }
    Texture {
        id: images_xeno_6aw1_png_texture
        objectName: "images/xeno_6aw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6aw1.png"
    }
    Texture {
        id: images_xeno_14a_png_texture
        objectName: "images/xeno_14a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_14a.png"
    }
    Texture {
        id: images_tech_8bwa_png_texture
        objectName: "images/tech_8bwa.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_8bwa.png"
    }
    Texture {
        id: images_tech_sup4_png_texture
        objectName: "images/tech_sup4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_sup4.png"
    }
    Texture {
        id: images_tech_sup1_png_texture
        objectName: "images/tech_sup1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_sup1.png"
    }
    Texture {
        id: images_tech_lite1_png_texture
        objectName: "images/tech_lite1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_lite1.png"
    }
    Texture {
        id: images__0xeno_4wa_png_texture
        objectName: "images/-0xeno_4wa.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0xeno_4wa.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_c4a1a_spike1b_png_texture
        objectName: "images/c4a1a_spike1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a1a_spike1b.png"
    }
    Texture {
        id: images_c4a1a_swmpflr_png_texture
        objectName: "images/c4a1a_swmpflr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a1a_swmpflr.png"
    }
    Texture {
        id: images_tech_7awa_png_texture
        objectName: "images/tech_7awa.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_7awa.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model3_scrollxen1_material
        objectName: "scrollxen1"
        frameMaps: [{ colorMap: images_scrollxen1_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model7_scrollxen1_material
        objectName: "scrollxen1"
        frameMaps: [{ colorMap: images_scrollxen1_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: _0xeno_4wa_material
        objectName: "-0xeno_4wa"
        frameMaps: [{ colorMap: images__0xeno_4wa_png_texture }]
    }
    BrushMaterial {
        id: tech_supbrd1_material
        objectName: "tech_supbrd1"
        frameMaps: [{ colorMap: images_tech_supbrd1_png_texture }]
    }
    BrushMaterial {
        id: tech_8bwa_material
        objectName: "tech_8bwa"
        frameMaps: [{ colorMap: images_tech_8bwa_png_texture }]
    }
    BrushMaterial {
        id: xeno_14a_material
        objectName: "xeno_14a"
        frameMaps: [{ colorMap: images_xeno_14a_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: c4a1a_spike1b_material
        objectName: "c4a1a_spike1b"
        frameMaps: [{ colorMap: images_c4a1a_spike1b_png_texture }]
    }
    BrushMaterial {
        id: c4a1a_swmpflr_material
        objectName: "c4a1a_swmpflr"
        frameMaps: [{ colorMap: images_c4a1a_swmpflr_png_texture }]
    }
    BrushMaterial {
        id: tech_7awa_material
        objectName: "tech_7awa"
        frameMaps: [{ colorMap: images_tech_7awa_png_texture }]
    }
    BrushMaterial {
        id: tech_lite1_material
        objectName: "tech_lite1"
        frameMaps: [{ colorMap: images_tech_lite1_png_texture }]
    }
    BrushMaterial {
        id: tech_sup1_material
        objectName: "tech_sup1"
        frameMaps: [{ colorMap: images_tech_sup1_png_texture }]
    }
    BrushMaterial {
        id: tech_sup4_material
        objectName: "tech_sup4"
        frameMaps: [{ colorMap: images_tech_sup4_png_texture }]
    }
    BrushMaterial {
        id: tech_w4_material
        objectName: "tech_w4"
        frameMaps: [{ colorMap: images_tech_w4_png_texture }]
    }
    BrushMaterial {
        id: scrollxen1_material
        objectName: "scrollxen1"
        frameMaps: [{ colorMap: images_scrollxen1_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: xeno_6aw1_material
        objectName: "xeno_6aw1"
        frameMaps: [{ colorMap: images_xeno_6aw1_png_texture }]
    }
    BrushMaterial {
        id: xeno_6aw1b_material
        objectName: "xeno_6aw1b"
        frameMaps: [{ colorMap: images_xeno_6aw1b_png_texture }]
    }
    BrushMaterial {
        id: xeno_8brd1_material
        objectName: "xeno_8brd1"
        frameMaps: [{ colorMap: images_xeno_8brd1_png_texture }]
    }
    BrushMaterial {
        id: xeno_bn4_material
        objectName: "xeno_bn4"
        frameMaps: [{ colorMap: images_xeno_bn4_png_texture }]
    }
    BrushMaterial {
        id: xeno_gird2_material
        objectName: "xeno_gird2"
        frameMaps: [{ colorMap: images_xeno_gird2_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c4a1e_root
        objectName: "c4a1e_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c4a1e_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c4a1e
                castsShadows: false
                objectName: "c4a1e"
                source: "meshes/c4a1e_mesh.mesh"
                materials: [
                    _0xeno_4wa_material,
                    black_material,
                    c4a1a_spike1b_material,
                    c4a1a_swmpflr_material,
                    tech_7awa_material,
                    tech_lite1_material,
                    tech_sup1_material,
                    tech_sup4_material,
                    tech_w4_material,
                    xeno_14a_material,
                    xeno_6aw1_material,
                    xeno_6aw1b_material,
                    xeno_8brd1_material,
                    xeno_bn4_material,
                    xeno_gird2_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            position: Qt.vector3d(4.8, 1.28, -6.4)
            shape: MeshShape { source: "meshes/_1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_1_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_14a_material,
                    xeno_gird2_material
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
            shape: MeshShape { source: "meshes/scrollxen1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/scrollxen1_mesh.mesh"
                castsShadows: false
                materials: [
                    model3_scrollxen1_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            position: Qt.vector3d(7.04, -5.11, -12.16)
            shape: MeshShape { source: "meshes/_4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_4_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_14a_material,
                    xeno_gird2_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            position: Qt.vector3d(7.04, 1.28, -12.16)
            shape: MeshShape { source: "meshes/_5_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_5_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_14a_material,
                    xeno_gird2_material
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
            shape: MeshShape { source: "meshes/scrollxen1_mesh51.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/scrollxen1_mesh51.mesh"
                castsShadows: false
                materials: [
                    model7_scrollxen1_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: ConvexHullShape { source: "meshes/_8_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_8_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh61.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh61.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh63.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh63.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            position: Qt.vector3d(5.12, 10.4, -9.12)
            shape: MeshShape { source: "meshes/_13_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_13_mesh.mesh"
                castsShadows: false
                materials: [
                    tech_8bwa_material,
                    tech_w4_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/tech_sup1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_sup1_mesh.mesh"
                castsShadows: false
                materials: [
                    tech_sup1_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh71.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh71.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh73.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh73.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh75.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh75.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh77.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh77.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh79.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh79.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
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
            shape: ConvexHullShape { source: "meshes/_22_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_22_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: ConvexHullShape { source: "meshes/_23_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_23_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
    }

    // Animations:
}
