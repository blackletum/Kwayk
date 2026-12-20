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
    // Resources
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_xeno_7wa_png_texture
        objectName: "images/xeno_7wa.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_7wa.png"
    }
    Texture {
        id: images_xeno_20d_png_texture
        objectName: "images/xeno_20d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_20d.png"
    }
    Texture {
        id: images_xeno_20b_png_texture
        objectName: "images/xeno_20b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_20b.png"
    }
    Texture {
        id: images_xeno_16g_png_texture
        objectName: "images/xeno_16g.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_16g.png"
    }
    Texture {
        id: images_xeno_16e_png_texture
        objectName: "images/xeno_16e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_16e.png"
    }
    Texture {
        id: images_xeno_16b_png_texture
        objectName: "images/xeno_16b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_16b.png"
    }
    Texture {
        id: images_xeno_16a_png_texture
        objectName: "images/xeno_16a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_16a.png"
    }
    Texture {
        id: images_tech_gen_png_texture
        objectName: "images/tech_gen.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_gen.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images_c4a1a_swmpwl_png_texture
        objectName: "images/c4a1a_swmpwl.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a1a_swmpwl.png"
    }
    Texture {
        id: images_c4a1a_swmpflr_png_texture
        objectName: "images/c4a1a_swmpflr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a1a_swmpflr.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model1_tech_gen_material
        objectName: "tech_gen"
        frameMaps: [{ colorMap: images_tech_gen_png_texture }]
    }
    BrushMaterial {
        id: model2_tech_gen_material
        objectName: "tech_gen"
        frameMaps: [{ colorMap: images_tech_gen_png_texture }]
    }
    BrushMaterial {
        id: model3_tech_gen_material
        objectName: "tech_gen"
        frameMaps: [{ colorMap: images_tech_gen_png_texture }]
    }
    BrushMaterial {
        id: model4_tech_gen_material
        objectName: "tech_gen"
        frameMaps: [{ colorMap: images_tech_gen_png_texture }]
    }
    BrushMaterial {
        id: model5_tech_gen_material
        objectName: "tech_gen"
        frameMaps: [{ colorMap: images_tech_gen_png_texture }]
    }
    BrushMaterial {
        id: model6_tech_gen_material
        objectName: "tech_gen"
        frameMaps: [{ colorMap: images_tech_gen_png_texture }]
    }
    BrushMaterial {
        id: model7_tech_gen_material
        objectName: "tech_gen"
        frameMaps: [{ colorMap: images_tech_gen_png_texture }]
    }
    BrushMaterial {
        id: model8_tech_gen_material
        objectName: "tech_gen"
        frameMaps: [{ colorMap: images_tech_gen_png_texture }]
    }
    BrushMaterial {
        id: model12_xeno_7wa_material
        objectName: "xeno_7wa"
        frameMaps: [{ colorMap: images_xeno_7wa_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: xeno_7wa_material
        objectName: "xeno_7wa"
        frameMaps: [{ colorMap: images_xeno_7wa_png_texture }]
    }
    BrushMaterial {
        id: xeno_20d_material
        objectName: "xeno_20d"
        frameMaps: [{ colorMap: images_xeno_20d_png_texture }]
    }
    BrushMaterial {
        id: xeno_20b_material
        objectName: "xeno_20b"
        frameMaps: [{ colorMap: images_xeno_20b_png_texture }]
    }
    BrushMaterial {
        id: xeno_16g_material
        objectName: "xeno_16g"
        frameMaps: [{ colorMap: images_xeno_16g_png_texture }]
    }
    BrushMaterial {
        id: xeno_16e_material
        objectName: "xeno_16e"
        frameMaps: [{ colorMap: images_xeno_16e_png_texture }]
    }
    BrushMaterial {
        id: xeno_16b_material
        objectName: "xeno_16b"
        frameMaps: [{ colorMap: images_xeno_16b_png_texture }]
    }
    BrushMaterial {
        id: xeno_16a_material
        objectName: "xeno_16a"
        frameMaps: [{ colorMap: images_xeno_16a_png_texture }]
    }
    BrushMaterial {
        id: tech_gen_material
        objectName: "tech_gen"
        frameMaps: [{ colorMap: images_tech_gen_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: c4a1a_swmpwl_material
        objectName: "c4a1a_swmpwl"
        frameMaps: [{ colorMap: images_c4a1a_swmpwl_png_texture }]
    }
    BrushMaterial {
        id: c4a1a_swmpflr_material
        objectName: "c4a1a_swmpflr"
        frameMaps: [{ colorMap: images_c4a1a_swmpflr_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c4a1f_root
        objectName: "c4a1f_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c4a1f_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c4a1f
                castsShadows: false
                objectName: "c4a1f"
                source: "meshes/c4a1f_mesh.mesh"
                materials: [
                    black_material,
                    c4a1a_swmpflr_material,
                    c4a1a_swmpwl_material,
                    sky_material,
                    tech_gen_material,
                    xeno_16a_material,
                    xeno_16b_material,
                    xeno_16e_material,
                    xeno_16g_material,
                    xeno_20b_material,
                    xeno_20d_material,
                    xeno_7wa_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            position: Qt.vector3d(-14, 4.5, -23.96)
            shape: MeshShape { source: "meshes/tech_gen_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_gen_mesh.mesh"
                castsShadows: false
                materials: [
                    model1_tech_gen_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            position: Qt.vector3d(-14, 4.5, -24.16)
            shape: MeshShape { source: "meshes/tech_gen_mesh31.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_gen_mesh31.mesh"
                castsShadows: false
                materials: [
                    model2_tech_gen_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            position: Qt.vector3d(-14, 4.5, -24.36)
            shape: MeshShape { source: "meshes/tech_gen_mesh33.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_gen_mesh33.mesh"
                castsShadows: false
                materials: [
                    model3_tech_gen_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            position: Qt.vector3d(-14, 4.5, -24.56)
            shape: MeshShape { source: "meshes/tech_gen_mesh35.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_gen_mesh35.mesh"
                castsShadows: false
                materials: [
                    model4_tech_gen_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            position: Qt.vector3d(-14, 4.5, -24.76)
            shape: MeshShape { source: "meshes/tech_gen_mesh37.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_gen_mesh37.mesh"
                castsShadows: false
                materials: [
                    model5_tech_gen_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            position: Qt.vector3d(-14, 4.5, -24.96)
            shape: MeshShape { source: "meshes/tech_gen_mesh39.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_gen_mesh39.mesh"
                castsShadows: false
                materials: [
                    model6_tech_gen_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            position: Qt.vector3d(-14, 4.5, -25.16)
            shape: MeshShape { source: "meshes/tech_gen_mesh41.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_gen_mesh41.mesh"
                castsShadows: false
                materials: [
                    model7_tech_gen_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            position: Qt.vector3d(-14, 4.5, -25.36)
            shape: MeshShape { source: "meshes/tech_gen_mesh43.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_gen_mesh43.mesh"
                castsShadows: false
                materials: [
                    model8_tech_gen_material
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
            shape: MeshShape { source: "meshes/xeno_7wa_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_7wa_mesh.mesh"
                castsShadows: false
                materials: [
                    model12_xeno_7wa_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: ConvexHullShape { source: "meshes/_13_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_13_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    c4a1a_swmpwl_material,
                    xeno_7wa_material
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
                    c4a1a_swmpwl_material,
                    xeno_7wa_material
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
                    c4a1a_swmpwl_material,
                    xeno_7wa_material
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
                    c4a1a_swmpwl_material,
                    xeno_7wa_material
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
                    c4a1a_swmpwl_material,
                    xeno_7wa_material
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
                    c4a1a_swmpwl_material,
                    xeno_7wa_material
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
                    c4a1a_swmpwl_material,
                    xeno_7wa_material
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
    }

    // Animations:
}
