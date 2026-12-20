import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias model: modelGroup
    readonly property alias muzzle: dummy22

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_grenade3_png_texture
        objectName: "images/grenade3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/grenade3.png"
    }
    Texture {
        id: images_GLOVE_handpak_bmp_png_texture
        objectName: "images/GLOVE_handpak.bmp.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVE_handpak.bmp.png"
    }
    Texture {
        id: images_GLOVED_knuckle_png_texture
        objectName: "images/GLOVED_knuckle.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVED_knuckle.png"
    }
    Texture {
        id: images_rubbergloveCHROME_png_texture
        objectName: "images/rubbergloveCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rubbergloveCHROME.png"
    }
    Texture {
        id: images_xbow_sleeve_png_texture
        objectName: "images/xbow_sleeve.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xbow_sleeve.png"
    }
    Texture {
        id: images_grenCHROME_png_texture
        objectName: "images/grenCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/grenCHROME.png"
    }
    Texture {
        id: images_spoont_png_texture
        objectName: "images/spoont.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/spoont.png"
    }
    Skin {
        id: skin
        joints: [
            dummy22,
            dummy23,
            bone04,
            bip01_R_Arm1,
            bip01_R_Arm2,
            bip01_L_Arm2,
            bip01_R_Hand,
            bip01_L_Hand,
            bip01_L_Finger0,
            bip01_L_Finger01,
            bip01_L_Finger02,
            bip01_L_Finger1,
            bip01_L_Finger11,
            bip01_L_Finger12,
            bip01_L_Finger2,
            bip01_L_Finger21,
            bip01_L_Finger22,
            bip01_L_Finger3,
            bip01_L_Finger31,
            bip01_L_Finger32,
            bip01_L_Finger4,
            bip01_L_Finger41,
            bip01_L_Finger42,
            bip01_R_Finger0,
            bip01_R_Finger01,
            bip01_R_Finger02,
            bip01_R_Finger1,
            bip01_R_Finger11,
            bip01_R_Finger12,
            bip01_R_Finger2,
            bip01_R_Finger21,
            bip01_R_Finger22,
            bip01_R_Finger3,
            bip01_R_Finger31,
            bip01_R_Finger32,
            bip01_R_Finger4,
            bip01_R_Finger41,
            bip01_R_Finger42
        ]
        inverseBindPoses: [
            Qt.matrix4x4(-0.532257, 0.287609, -0.796231, -0.0690985, -0.826837, -0.378554, 0.415978, 0.302534, -0.181778, 0.87976, 0.439294, -0.521419, 0, 0, 0, 1),
            Qt.matrix4x4(-0.532257, 0.287609, -0.796231, -0.0737788, -0.826837, -0.378554, 0.415978, 0.29334, -0.181778, 0.87976, 0.439294, -0.548035, 0, 0, 0, 1),
            Qt.matrix4x4(-0.532257, 0.287609, -0.796231, -0.0726906, -0.826837, -0.378554, 0.415978, 0.293861, -0.181778, 0.87976, 0.439294, -0.548095, 0, 0, 0, 1),
            Qt.matrix4x4(0.257031, -0.951465, 0.169259, 0.566336, -0.96629, -0.255714, 0.0299148, 0.141442, 0.0148191, -0.171242, -0.985117, 0.170841, 0, 0, 0, 1),
            Qt.matrix4x4(0.721131, 0.684312, -0.108106, -0.342871, 0.69264, -0.708797, 0.133629, 0.327626, 0.0148191, -0.171242, -0.985117, 0.170841, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.97517, -0.0978437, 0.463998, -0.980066, -0.197677, -0.0198326, 0.0824008, -1.22189e-06, 0.0998335, -0.995004, -0.126243, 0, 0, 0, 1),
            Qt.matrix4x4(0.707431, 0.400509, -0.582352, -0.256667, -0.683556, 0.178213, -0.707807, 0.0191272, -0.1797, 0.898795, 0.399844, -0.527944, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.97517, -0.0978437, 0.350314, -0.000779161, -0.0999909, 0.994988, 0.126308, -0.980066, -0.197597, -0.0206249, 0.0823002, 0, 0, 0, 1),
            Qt.matrix4x4(0.633819, -0.773358, -0.013786, 0.261873, -0.745024, -0.605614, -0.27959, 0.214177, 0.207874, 0.18748, -0.960021, -0.15935, 0, 0, 0, 1),
            Qt.matrix4x4(0.545453, -0.836915, -0.045332, 0.260841, -0.811954, -0.514222, -0.276235, 0.185857, 0.207874, 0.18748, -0.960021, -0.15935, 0, 0, 0, 1),
            Qt.matrix4x4(0.531207, -0.845757, -0.0501435, 0.253326, -0.821345, -0.499546, -0.275402, 0.181466, 0.207874, 0.18748, -0.960021, -0.15935, 0, 0, 0, 1),
            Qt.matrix4x4(0.348389, -0.937226, -0.0152238, 0.30291, -0.0274038, -0.0264184, 0.999275, 0.102805, -0.936949, -0.347719, -0.0348873, 0.141465, 0, 0, 0, 1),
            Qt.matrix4x4(0.348389, -0.937226, -0.0152238, 0.291542, -0.0274038, -0.0264184, 0.999275, 0.102805, -0.936949, -0.347719, -0.0348873, 0.141465, 0, 0, 0, 1),
            Qt.matrix4x4(0.348389, -0.937226, -0.0152238, 0.280173, -0.0274038, -0.0264184, 0.999275, 0.102805, -0.936949, -0.347719, -0.0348873, 0.141465, 0, 0, 0, 1),
            Qt.matrix4x4(0.274067, -0.961548, -0.0176641, 0.31366, -0.021557, -0.0245051, 0.999467, 0.10196, -0.961469, -0.27354, -0.0274441, 0.110424, 0, 0, 0, 1),
            Qt.matrix4x4(0.274067, -0.961548, -0.0176641, 0.300397, -0.021557, -0.0245051, 0.999467, 0.10196, -0.961469, -0.27354, -0.0274441, 0.110424, 0, 0, 0, 1),
            Qt.matrix4x4(0.273868, -0.961725, -0.00894617, 0.288012, -0.0239466, -0.0161177, 0.999583, 0.0994513, -0.961469, -0.27354, -0.0274441, 0.110424, 0, 0, 0, 1),
            Qt.matrix4x4(0.198057, -0.979996, -0.0195147, 0.321357, -0.0155781, -0.0230538, 0.999613, 0.101354, -0.980067, -0.197676, -0.0198324, 0.0786112, 0, 0, 0, 1),
            Qt.matrix4x4(0.198057, -0.979996, -0.0195147, 0.309989, -0.0155781, -0.0230538, 0.999613, 0.101354, -0.980067, -0.197676, -0.0198324, 0.0786112, 0, 0, 0, 1),
            Qt.matrix4x4(0.198057, -0.979996, -0.0195147, 0.29862, -0.0155781, -0.0230538, 0.999613, 0.101354, -0.980067, -0.197676, -0.0198324, 0.0786112, 0, 0, 0, 1),
            Qt.matrix4x4(0.0515396, -0.998442, -0.0213658, 0.328401, -0.00405268, -0.0216033, 0.999758, 0.1008, -0.998663, -0.0514406, -0.00515976, 0.0240975, 0, 0, 0, 1),
            Qt.matrix4x4(0.0515396, -0.998442, -0.0213658, 0.318927, -0.00405268, -0.0216033, 0.999758, 0.1008, -0.998663, -0.0514406, -0.00515976, 0.0240975, 0, 0, 0, 1),
            Qt.matrix4x4(0.0515396, -0.998442, -0.0213658, 0.309454, -0.00405268, -0.0216033, 0.999758, 0.1008, -0.998663, -0.0514406, -0.00515976, 0.0240975, 0, 0, 0, 1),
            Qt.matrix4x4(0.496288, 0.784982, -0.370813, -0.4885, 0.634556, -0.619491, -0.462137, 0.333504, -0.592484, -0.00594905, -0.80556, 0.12453, 0, 0, 0, 1),
            Qt.matrix4x4(0.564898, 0.709848, -0.420721, -0.471213, 0.574328, -0.70433, -0.417213, 0.38932, -0.592484, -0.00594902, -0.80556, 0.12453, 0, 0, 0, 1),
            Qt.matrix4x4(0.57483, 0.697454, -0.427935, -0.475067, 0.564387, -0.716605, -0.409811, 0.397667, -0.592485, -0.00594902, -0.80556, 0.12453, 0, 0, 0, 1),
            Qt.matrix4x4(0.615037, 0.548473, -0.566486, -0.372644, -0.734191, 0.136338, -0.665114, 0.0480774, -0.287564, 0.824978, 0.486537, -0.486637, 0, 0, 0, 1),
            Qt.matrix4x4(0.615037, 0.548473, -0.566486, -0.384012, -0.734191, 0.136338, -0.665114, 0.0480774, -0.287564, 0.824978, 0.486537, -0.486637, 0, 0, 0, 1),
            Qt.matrix4x4(0.615037, 0.548473, -0.566486, -0.395381, -0.734191, 0.136338, -0.665114, 0.0480774, -0.287564, 0.824978, 0.486537, -0.486637, 0, 0, 0, 1),
            Qt.matrix4x4(0.63546, 0.482332, -0.602949, -0.332854, -0.735798, 0.141541, -0.662245, 0.0449473, -0.23408, 0.864478, 0.444842, -0.507011, 0, 0, 0, 1),
            Qt.matrix4x4(0.63546, 0.482332, -0.602949, -0.346118, -0.735798, 0.141541, -0.662245, 0.0449473, -0.23408, 0.864478, 0.444842, -0.507011, 0, 0, 0, 1),
            Qt.matrix4x4(0.629018, 0.483548, -0.608702, -0.358975, -0.741312, 0.137329, -0.656961, 0.04808, -0.23408, 0.864478, 0.444842, -0.507011, 0, 0, 0, 1),
            Qt.matrix4x4(0.651637, 0.413306, -0.63604, -0.292188, -0.73707, 0.14697, -0.659642, 0.0417485, -0.179155, 0.898653, 0.400407, -0.524169, 0, 0, 0, 1),
            Qt.matrix4x4(0.651637, 0.413306, -0.63604, -0.303556, -0.73707, 0.14697, -0.659642, 0.0417485, -0.179155, 0.898653, 0.400407, -0.524169, 0, 0, 0, 1),
            Qt.matrix4x4(0.651637, 0.413306, -0.63604, -0.314925, -0.73707, 0.14697, -0.659642, 0.0417485, -0.179155, 0.898653, 0.400407, -0.524169, 0, 0, 0, 1),
            Qt.matrix4x4(0.670285, 0.276571, -0.688641, -0.212882, -0.738537, 0.157726, -0.655505, 0.03551, -0.0726772, 0.947961, 0.30998, -0.554439, 0, 0, 0, 1),
            Qt.matrix4x4(0.670285, 0.276571, -0.688641, -0.222356, -0.738537, 0.157726, -0.655505, 0.03551, -0.0726772, 0.947961, 0.30998, -0.554439, 0, 0, 0, 1),
            Qt.matrix4x4(0.670285, 0.276571, -0.688641, -0.231829, -0.738537, 0.157726, -0.655505, 0.03551, -0.0726772, 0.947961, 0.30998, -0.554439, 0, 0, 0, 1)
        ]
    }
    Skin {
        id: skin21
        joints: [
            dummy22,
            dummy23,
            bone04,
            bip01_R_Arm1,
            bip01_R_Arm2,
            bip01_L_Arm2,
            bip01_R_Hand,
            bip01_L_Hand,
            bip01_L_Finger0,
            bip01_L_Finger01,
            bip01_L_Finger02,
            bip01_L_Finger1,
            bip01_L_Finger11,
            bip01_L_Finger12,
            bip01_L_Finger2,
            bip01_L_Finger21,
            bip01_L_Finger22,
            bip01_L_Finger3,
            bip01_L_Finger31,
            bip01_L_Finger32,
            bip01_L_Finger4,
            bip01_L_Finger41,
            bip01_L_Finger42,
            bip01_R_Finger0,
            bip01_R_Finger01,
            bip01_R_Finger02,
            bip01_R_Finger1,
            bip01_R_Finger11,
            bip01_R_Finger12,
            bip01_R_Finger2,
            bip01_R_Finger21,
            bip01_R_Finger22,
            bip01_R_Finger3,
            bip01_R_Finger31,
            bip01_R_Finger32,
            bip01_R_Finger4,
            bip01_R_Finger41,
            bip01_R_Finger42
        ]
        inverseBindPoses: [
            Qt.matrix4x4(-0.532257, 0.287609, -0.796231, -0.0690985, -0.826837, -0.378554, 0.415978, 0.302534, -0.181778, 0.87976, 0.439294, -0.521419, 0, 0, 0, 1),
            Qt.matrix4x4(-0.532257, 0.287609, -0.796231, -0.0737788, -0.826837, -0.378554, 0.415978, 0.29334, -0.181778, 0.87976, 0.439294, -0.548035, 0, 0, 0, 1),
            Qt.matrix4x4(-0.532257, 0.287609, -0.796231, -0.0726906, -0.826837, -0.378554, 0.415978, 0.293861, -0.181778, 0.87976, 0.439294, -0.548095, 0, 0, 0, 1),
            Qt.matrix4x4(0.257031, -0.951465, 0.169259, 0.566336, -0.96629, -0.255714, 0.0299148, 0.141442, 0.0148191, -0.171242, -0.985117, 0.170841, 0, 0, 0, 1),
            Qt.matrix4x4(0.721131, 0.684312, -0.108106, -0.342871, 0.69264, -0.708797, 0.133629, 0.327626, 0.0148191, -0.171242, -0.985117, 0.170841, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.97517, -0.0978437, 0.463998, -0.980066, -0.197677, -0.0198326, 0.0824008, -1.22189e-06, 0.0998335, -0.995004, -0.126243, 0, 0, 0, 1),
            Qt.matrix4x4(0.707431, 0.400509, -0.582352, -0.256667, -0.683556, 0.178213, -0.707807, 0.0191272, -0.1797, 0.898795, 0.399844, -0.527944, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.97517, -0.0978437, 0.350314, -0.000779161, -0.0999909, 0.994988, 0.126308, -0.980066, -0.197597, -0.0206249, 0.0823002, 0, 0, 0, 1),
            Qt.matrix4x4(0.633819, -0.773358, -0.013786, 0.261873, -0.745024, -0.605614, -0.27959, 0.214177, 0.207874, 0.18748, -0.960021, -0.15935, 0, 0, 0, 1),
            Qt.matrix4x4(0.545453, -0.836915, -0.045332, 0.260841, -0.811954, -0.514222, -0.276235, 0.185857, 0.207874, 0.18748, -0.960021, -0.15935, 0, 0, 0, 1),
            Qt.matrix4x4(0.531207, -0.845757, -0.0501435, 0.253326, -0.821345, -0.499546, -0.275402, 0.181466, 0.207874, 0.18748, -0.960021, -0.15935, 0, 0, 0, 1),
            Qt.matrix4x4(0.348389, -0.937226, -0.0152238, 0.30291, -0.0274038, -0.0264184, 0.999275, 0.102805, -0.936949, -0.347719, -0.0348873, 0.141465, 0, 0, 0, 1),
            Qt.matrix4x4(0.348389, -0.937226, -0.0152238, 0.291542, -0.0274038, -0.0264184, 0.999275, 0.102805, -0.936949, -0.347719, -0.0348873, 0.141465, 0, 0, 0, 1),
            Qt.matrix4x4(0.348389, -0.937226, -0.0152238, 0.280173, -0.0274038, -0.0264184, 0.999275, 0.102805, -0.936949, -0.347719, -0.0348873, 0.141465, 0, 0, 0, 1),
            Qt.matrix4x4(0.274067, -0.961548, -0.0176641, 0.31366, -0.021557, -0.0245051, 0.999467, 0.10196, -0.961469, -0.27354, -0.0274441, 0.110424, 0, 0, 0, 1),
            Qt.matrix4x4(0.274067, -0.961548, -0.0176641, 0.300397, -0.021557, -0.0245051, 0.999467, 0.10196, -0.961469, -0.27354, -0.0274441, 0.110424, 0, 0, 0, 1),
            Qt.matrix4x4(0.273868, -0.961725, -0.00894617, 0.288012, -0.0239466, -0.0161177, 0.999583, 0.0994513, -0.961469, -0.27354, -0.0274441, 0.110424, 0, 0, 0, 1),
            Qt.matrix4x4(0.198057, -0.979996, -0.0195147, 0.321357, -0.0155781, -0.0230538, 0.999613, 0.101354, -0.980067, -0.197676, -0.0198324, 0.0786112, 0, 0, 0, 1),
            Qt.matrix4x4(0.198057, -0.979996, -0.0195147, 0.309989, -0.0155781, -0.0230538, 0.999613, 0.101354, -0.980067, -0.197676, -0.0198324, 0.0786112, 0, 0, 0, 1),
            Qt.matrix4x4(0.198057, -0.979996, -0.0195147, 0.29862, -0.0155781, -0.0230538, 0.999613, 0.101354, -0.980067, -0.197676, -0.0198324, 0.0786112, 0, 0, 0, 1),
            Qt.matrix4x4(0.0515396, -0.998442, -0.0213658, 0.328401, -0.00405268, -0.0216033, 0.999758, 0.1008, -0.998663, -0.0514406, -0.00515976, 0.0240975, 0, 0, 0, 1),
            Qt.matrix4x4(0.0515396, -0.998442, -0.0213658, 0.318927, -0.00405268, -0.0216033, 0.999758, 0.1008, -0.998663, -0.0514406, -0.00515976, 0.0240975, 0, 0, 0, 1),
            Qt.matrix4x4(0.0515396, -0.998442, -0.0213658, 0.309454, -0.00405268, -0.0216033, 0.999758, 0.1008, -0.998663, -0.0514406, -0.00515976, 0.0240975, 0, 0, 0, 1),
            Qt.matrix4x4(0.496288, 0.784982, -0.370813, -0.4885, 0.634556, -0.619491, -0.462137, 0.333504, -0.592484, -0.00594905, -0.80556, 0.12453, 0, 0, 0, 1),
            Qt.matrix4x4(0.564898, 0.709848, -0.420721, -0.471213, 0.574328, -0.70433, -0.417213, 0.38932, -0.592484, -0.00594902, -0.80556, 0.12453, 0, 0, 0, 1),
            Qt.matrix4x4(0.57483, 0.697454, -0.427935, -0.475067, 0.564387, -0.716605, -0.409811, 0.397667, -0.592485, -0.00594902, -0.80556, 0.12453, 0, 0, 0, 1),
            Qt.matrix4x4(0.615037, 0.548473, -0.566486, -0.372644, -0.734191, 0.136338, -0.665114, 0.0480774, -0.287564, 0.824978, 0.486537, -0.486637, 0, 0, 0, 1),
            Qt.matrix4x4(0.615037, 0.548473, -0.566486, -0.384012, -0.734191, 0.136338, -0.665114, 0.0480774, -0.287564, 0.824978, 0.486537, -0.486637, 0, 0, 0, 1),
            Qt.matrix4x4(0.615037, 0.548473, -0.566486, -0.395381, -0.734191, 0.136338, -0.665114, 0.0480774, -0.287564, 0.824978, 0.486537, -0.486637, 0, 0, 0, 1),
            Qt.matrix4x4(0.63546, 0.482332, -0.602949, -0.332854, -0.735798, 0.141541, -0.662245, 0.0449473, -0.23408, 0.864478, 0.444842, -0.507011, 0, 0, 0, 1),
            Qt.matrix4x4(0.63546, 0.482332, -0.602949, -0.346118, -0.735798, 0.141541, -0.662245, 0.0449473, -0.23408, 0.864478, 0.444842, -0.507011, 0, 0, 0, 1),
            Qt.matrix4x4(0.629018, 0.483548, -0.608702, -0.358975, -0.741312, 0.137329, -0.656961, 0.04808, -0.23408, 0.864478, 0.444842, -0.507011, 0, 0, 0, 1),
            Qt.matrix4x4(0.651637, 0.413306, -0.63604, -0.292188, -0.73707, 0.14697, -0.659642, 0.0417485, -0.179155, 0.898653, 0.400407, -0.524169, 0, 0, 0, 1),
            Qt.matrix4x4(0.651637, 0.413306, -0.63604, -0.303556, -0.73707, 0.14697, -0.659642, 0.0417485, -0.179155, 0.898653, 0.400407, -0.524169, 0, 0, 0, 1),
            Qt.matrix4x4(0.651637, 0.413306, -0.63604, -0.314925, -0.73707, 0.14697, -0.659642, 0.0417485, -0.179155, 0.898653, 0.400407, -0.524169, 0, 0, 0, 1),
            Qt.matrix4x4(0.670285, 0.276571, -0.688641, -0.212882, -0.738537, 0.157726, -0.655505, 0.03551, -0.0726772, 0.947961, 0.30998, -0.554439, 0, 0, 0, 1),
            Qt.matrix4x4(0.670285, 0.276571, -0.688641, -0.222356, -0.738537, 0.157726, -0.655505, 0.03551, -0.0726772, 0.947961, 0.30998, -0.554439, 0, 0, 0, 1),
            Qt.matrix4x4(0.670285, 0.276571, -0.688641, -0.231829, -0.738537, 0.157726, -0.655505, 0.03551, -0.0726772, 0.947961, 0.30998, -0.554439, 0, 0, 0, 1)
        ]
    }

    StudioMaterial {
        id: body_0_grenade3_material
        objectName: "grenade3"
        colorMap: images_grenade3_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: body_0_spoont_material
        objectName: "spoont"
        colorMap: images_spoont_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: body_0_grenCHROME_material
        objectName: "grenCHROME"
        colorMap: images_grenCHROME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: body_0_node_xbow_sleeve_material
        objectName: "xbow_sleeve"
        colorMap: images_xbow_sleeve_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin21
    }
    StudioMaterial {
        id: body_0_node_rubbergloveCHROME_material
        objectName: "rubbergloveCHROME"
        colorMap: images_rubbergloveCHROME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin21
    }
    StudioMaterial {
        id: body_0_node_gloved_knuckle_material
        objectName: "GLOVED_knuckle"
        colorMap: images_GLOVED_knuckle_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin21
    }
    StudioMaterial {
        id: body_0_node_glove_handpak_bmp_material
        objectName: "GLOVE_handpak.bmp"
        colorMap: images_GLOVE_handpak_bmp_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin21
    }

    // Nodes:
    Node {
        id: modelGroup
        property bool castsShadows: false
        objectName: "modelGroup"
        Model {
            id: body_0
            castsShadows: modelGroup.castsShadows
            objectName: "body_0"
            source: "meshes/body_0_mesh.mesh"
            skin: skin
            materials: [
                body_0_grenade3_material,
                body_0_spoont_material,
                body_0_grenCHROME_material
            ]
        }
        Model {
            id: body_0_node
            castsShadows: modelGroup.castsShadows
            objectName: "body_0_node"
            source: "meshes/body_0_node_mesh.mesh"
            skin: skin21
            materials: [
                body_0_node_xbow_sleeve_material,
                body_0_node_rubbergloveCHROME_material,
                body_0_node_gloved_knuckle_material,
                body_0_node_glove_handpak_bmp_material
            ]
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: hands_biped
                objectName: "Hands biped"
                position: Qt.vector3d(-1.74713e-05, -0.246023, 0.0114066)
                rotation: Qt.quaternion(0.5, -0.5, 0.5, 0.5)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0132632, -3.92096e-05, 1.99998e-08)
                        rotation: Qt.quaternion(1, -1.9998e-06, -5.00796e-07, 0.000398)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0492631, -3.92301e-05, 0)
                            rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0492631, -3.92301e-05, 0)
                                rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0492631, -3.92292e-05, 0)
                                    rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0492632, -1.50902e-05, 0)
                                        rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                                        Node {
                                            id: bip01_R_Arm
                                            objectName: "Bip01 R Arm"
                                            position: Qt.vector3d(3.35276e-08, 1.51396e-05, -0.0189474)
                                            rotation: Qt.quaternion(-0.000281679, 0.707107, -0.000281679, -0.707107)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0492631, 0, 0)
                                                rotation: Qt.quaternion(0.759406, 0.0890602, -0.637533, -0.0944643)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.113684, -3.72529e-09, 7.45058e-09)
                                                    rotation: Qt.quaternion(0.507915, -3.66724e-09, -1.60442e-09, -0.861407)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.113684, 0, -1.86265e-08)
                                                        rotation: Qt.quaternion(0.388057, 0.879205, -0.0472488, 0.272357)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: dummy22
                                                            objectName: "Dummy22"
                                                            position: Qt.vector3d(0.0367104, 0.00965987, 0.00311106)
                                                            rotation: Qt.quaternion(0.775351, 0.00147072, -0.0218765, 0.63115)
                                                            Node {
                                                                id: dummy23
                                                                objectName: "Dummy23"
                                                                position: Qt.vector3d(0.00468037, 0.00919404, 0.0266157)
                                                                rotation: Qt.quaternion(1, -1.11759e-08, 1.11759e-08, 0)
                                                                Node {
                                                                    id: bone03
                                                                    objectName: "Bone03"
                                                                    Node {
                                                                        id: bone04
                                                                        objectName: "Bone04"
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger0
                                                            objectName: "Bip01 R Finger0"
                                                            position: Qt.vector3d(0.0112623, 0.00104085, 0.0135837)
                                                            rotation: Qt.quaternion(-0.415348, 0.735091, 0.358373, 0.398366)
                                                            Node {
                                                                id: bip01_R_Finger01
                                                                objectName: "Bip01 R Finger01"
                                                                position: Qt.vector3d(0.0237362, 7.45058e-09, -1.49012e-08)
                                                                rotation: Qt.quaternion(0.891115, -8.36096e-09, 1.67219e-08, 0.453778)
                                                                Node {
                                                                    id: bip01_R_Finger02
                                                                    objectName: "Bip01 R Finger02"
                                                                    position: Qt.vector3d(0.010719, -7.45058e-09, -7.45058e-09)
                                                                    rotation: Qt.quaternion(0.97817, 1.90421e-09, 1.52337e-08, 0.207807)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger1
                                                            objectName: "Bip01 R Finger1"
                                                            position: Qt.vector3d(0.0378947, -9.045e-06, 0.0113684)
                                                            rotation: Qt.quaternion(0.935974, -0.00102657, -0.144111, 0.321222)
                                                            Node {
                                                                id: bip01_R_Finger11
                                                                objectName: "Bip01 R Finger11"
                                                                position: Qt.vector3d(0.0113684, 0, 3.72529e-09)
                                                                rotation: Qt.quaternion(0.990278, 0, 9.87489e-09, 0.139102)
                                                                Node {
                                                                    id: bip01_R_Finger12
                                                                    objectName: "Bip01 R Finger12"
                                                                    position: Qt.vector3d(0.0113684, 0, 0)
                                                                    rotation: Qt.quaternion(0.777363, -3.14489e-09, 1.31786e-08, 0.629052)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger2
                                                            objectName: "Bip01 R Finger2"
                                                            position: Qt.vector3d(0.0378947, -2.99513e-06, 0.00378947)
                                                            rotation: Qt.quaternion(0.942628, 0.00598205, -0.0908398, 0.321193)
                                                            Node {
                                                                id: bip01_R_Finger21
                                                                objectName: "Bip01 R Finger21"
                                                                position: Qt.vector3d(0.0132632, 1.49012e-08, 7.45058e-09)
                                                                rotation: Qt.quaternion(0.990278, -7.52373e-09, -7.99396e-09, 0.139102)
                                                                Node {
                                                                    id: bip01_R_Finger22
                                                                    objectName: "Bip01 R Finger22"
                                                                    position: Qt.vector3d(0.0132632, -7.45058e-09, 0)
                                                                    rotation: Qt.quaternion(0.774612, 6.76298e-09, 6.01154e-09, 0.632436)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger3
                                                            objectName: "Bip01 R Finger3"
                                                            position: Qt.vector3d(0.0378947, 3.02494e-06, -0.00378947)
                                                            rotation: Qt.quaternion(0.946986, 0.000379525, -0.000125438, 0.321276)
                                                            Node {
                                                                id: bip01_R_Finger31
                                                                objectName: "Bip01 R Finger31"
                                                                position: Qt.vector3d(0.0113684, 0, 3.72529e-09)
                                                                rotation: Qt.quaternion(0.994063, -2.79213e-17, -4.4502e-09, 0.108808)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip01_R_Finger32
                                                                    objectName: "Bip01 R Finger32"
                                                                    position: Qt.vector3d(0.0113684, -7.45058e-09, -7.45058e-09)
                                                                    rotation: Qt.quaternion(0.793567, -2.34718e-09, 2.05378e-09, 0.608483)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger4
                                                            objectName: "Bip01 R Finger4"
                                                            position: Qt.vector3d(0.0378947, 9.045e-06, -0.0113684)
                                                            rotation: Qt.quaternion(0.92141, 0.0286948, 0.068284, 0.381467)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_R_Finger41
                                                                objectName: "Bip01 R Finger41"
                                                                position: Qt.vector3d(0.00947368, 1.49012e-08, 3.72529e-09)
                                                                rotation: Qt.quaternion(0.990278, 1.88093e-09, -4.11454e-10, 0.139102)
                                                                Node {
                                                                    id: bip01_R_Finger42
                                                                    objectName: "Bip01 R Finger42"
                                                                    position: Qt.vector3d(0.00947368, -7.45058e-09, 3.72529e-09)
                                                                    rotation: Qt.quaternion(0.913637, -5.09679e-09, -4.58711e-09, 0.406531)
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(2.23517e-08, 1.50297e-05, 0.0189474)
                                            rotation: Qt.quaternion(0.000307378, 0.632982, -0.000253118, 0.774167)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0492632, 9.31323e-10, -1.86265e-09)
                                                rotation: Qt.quaternion(0.339525, 0.699312, 0.601983, -0.182488)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.113684, -7.45058e-09, -7.45058e-09)
                                                    rotation: Qt.quaternion(0.999999, 9.31323e-10, 7.45059e-09, -0.00116189)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.113684, 0, -3.72529e-09)
                                                        rotation: Qt.quaternion(0.674557, -0.727861, -0.0230165, 0.121086)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_L_Finger0
                                                            objectName: "Bip01 L Finger0"
                                                            position: Qt.vector3d(0.0112623, 0.00104082, -0.0135837)
                                                            rotation: Qt.quaternion(0.506131, 0.815434, 0.249114, -0.129768)
                                                            Node {
                                                                id: bip01_L_Finger01
                                                                objectName: "Bip01 L Finger01"
                                                                position: Qt.vector3d(0.0237362, 0, 1.49012e-08)
                                                                rotation: Qt.quaternion(0.998393, -1.12522e-08, 0, 0.0566641)
                                                                Node {
                                                                    id: bip01_L_Finger02
                                                                    objectName: "Bip01 L Finger02"
                                                                    position: Qt.vector3d(0.010719, -1.49012e-08, -2.23517e-08)
                                                                    rotation: Qt.quaternion(0.999962, 6.22846e-09, 7.45086e-09, 0.00872189)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger1
                                                            objectName: "Bip01 L Finger1"
                                                            position: Qt.vector3d(0.0378947, -9.05246e-06, -0.0113684)
                                                            rotation: Qt.quaternion(0.980251, 0.0138883, 0.0771808, 0.181543)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger11
                                                                objectName: "Bip01 L Finger11"
                                                                position: Qt.vector3d(0.0113684, -1.49012e-08, 0)
                                                                rotation: Qt.quaternion(0.994974, -3.04209e-09, -1.87205e-09, 0.100137)
                                                                Node {
                                                                    id: bip01_L_Finger12
                                                                    objectName: "Bip01 L Finger12"
                                                                    position: Qt.vector3d(0.0113684, 2.98023e-08, 3.72529e-09)
                                                                    rotation: Qt.quaternion(0.963669, -5.04358e-09, 2.41609e-09, 0.267101)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger2
                                                            objectName: "Bip01 L Finger2"
                                                            position: Qt.vector3d(0.0378948, -3.03239e-06, -0.00378947)
                                                            rotation: Qt.quaternion(0.934951, 0.015068, 0.0586028, 0.34958)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger21
                                                                objectName: "Bip01 L Finger21"
                                                                position: Qt.vector3d(0.0132632, 2.98023e-08, -7.45058e-09)
                                                                rotation: Qt.quaternion(0.998631, -5.91618e-09, -9.326e-10, -0.0523079)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip01_L_Finger22
                                                                    objectName: "Bip01 L Finger22"
                                                                    position: Qt.vector3d(0.0132632, -1.49012e-08, -3.72529e-09)
                                                                    rotation: Qt.quaternion(0.895041, -3.86949e-09, 1.04054e-09, 0.445984)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger3
                                                            objectName: "Bip01 L Finger3"
                                                            position: Qt.vector3d(0.0378948, 3.01749e-06, 0.00378947)
                                                            rotation: Qt.quaternion(0.98141, -0.00802144, 0.0204961, 0.190655)
                                                            Node {
                                                                id: bip01_L_Finger31
                                                                objectName: "Bip01 L Finger31"
                                                                position: Qt.vector3d(0.0113684, -1.49012e-08, 1.86265e-09)
                                                                rotation: Qt.quaternion(0.984057, -5.44186e-09, 0, 0.177852)
                                                                Node {
                                                                    id: bip01_L_Finger32
                                                                    objectName: "Bip01 L Finger32"
                                                                    position: Qt.vector3d(0.0113684, -2.98023e-08, -7.45058e-09)
                                                                    rotation: Qt.quaternion(0.896977, 2.8553e-09, -7.26803e-09, 0.442077)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger4
                                                            objectName: "Bip01 L Finger4"
                                                            position: Qt.vector3d(0.0378947, 9.0152e-06, 0.0113684)
                                                            rotation: Qt.quaternion(0.980222, -0.0221246, -0.0522504, 0.189591)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger41
                                                                objectName: "Bip01 L Finger41"
                                                                position: Qt.vector3d(0.00947368, 0, 5.58794e-09)
                                                                rotation: Qt.quaternion(0.889134, 1.04745e-09, 0, 0.457647)
                                                                Node {
                                                                    id: bip01_L_Finger42
                                                                    objectName: "Bip01 L Finger42"
                                                                    position: Qt.vector3d(0.00947368, 2.98023e-08, -1.86265e-09)
                                                                    rotation: Qt.quaternion(0.999392, -3.72756e-09, -4.4436e-16, 0.0348781)
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: idle_timeline
        objectName: "idle"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 3000
        currentFrame: 0
        KeyframeGroup {
            target: bip01_R_Finger42
            property: "position"
            keyframeSource: "animations/bip01_R_Finger42_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger42
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger42_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger41
            property: "position"
            keyframeSource: "animations/bip01_R_Finger41_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger41
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger41_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger4
            property: "position"
            keyframeSource: "animations/bip01_R_Finger4_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger4
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger4_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger32
            property: "position"
            keyframeSource: "animations/bip01_R_Finger32_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger32
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger32_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger31
            property: "position"
            keyframeSource: "animations/bip01_R_Finger31_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger31
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger31_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger3
            property: "position"
            keyframeSource: "animations/bip01_R_Finger3_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger3
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger3_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger22
            property: "position"
            keyframeSource: "animations/bip01_R_Finger22_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger22
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger22_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger21
            property: "position"
            keyframeSource: "animations/bip01_R_Finger21_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger21
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger21_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger2
            property: "position"
            keyframeSource: "animations/bip01_R_Finger2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger2
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger12
            property: "position"
            keyframeSource: "animations/bip01_R_Finger12_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger12
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger12_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger11
            property: "position"
            keyframeSource: "animations/bip01_R_Finger11_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger11
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger11_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger1
            property: "position"
            keyframeSource: "animations/bip01_R_Finger1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger1
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger02
            property: "position"
            keyframeSource: "animations/bip01_R_Finger02_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger02
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger02_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger01
            property: "position"
            keyframeSource: "animations/bip01_R_Finger01_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger01
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger01_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger0
            property: "position"
            keyframeSource: "animations/bip01_R_Finger0_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger0
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger0_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger42
            property: "position"
            keyframeSource: "animations/bip01_L_Finger42_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger42
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger42_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger41
            property: "position"
            keyframeSource: "animations/bip01_L_Finger41_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger41
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger41_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger4
            property: "position"
            keyframeSource: "animations/bip01_L_Finger4_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger4
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger4_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger32
            property: "position"
            keyframeSource: "animations/bip01_L_Finger32_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger32
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger32_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger31
            property: "position"
            keyframeSource: "animations/bip01_L_Finger31_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger31
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger31_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy23
            property: "position"
            keyframeSource: "animations/dummy23_position_0.qad"
        }
        KeyframeGroup {
            target: dummy23
            property: "rotation"
            keyframeSource: "animations/dummy23_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger2
            property: "position"
            keyframeSource: "animations/bip01_L_Finger2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger2
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger2_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy22
            property: "position"
            keyframeSource: "animations/dummy22_position_0.qad"
        }
        KeyframeGroup {
            target: dummy22
            property: "rotation"
            keyframeSource: "animations/dummy22_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Neck
            property: "position"
            keyframeSource: "animations/bip01_Neck_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Neck
            property: "rotation"
            keyframeSource: "animations/bip01_Neck_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine3
            property: "position"
            keyframeSource: "animations/bip01_Spine3_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine3
            property: "rotation"
            keyframeSource: "animations/bip01_Spine3_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine2
            property: "position"
            keyframeSource: "animations/bip01_Spine2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine2
            property: "rotation"
            keyframeSource: "animations/bip01_Spine2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Hand
            property: "position"
            keyframeSource: "animations/bip01_R_Hand_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Hand
            property: "rotation"
            keyframeSource: "animations/bip01_R_Hand_rotation_0.qad"
        }
        KeyframeGroup {
            target: hands_biped
            property: "position"
            keyframeSource: "animations/hands_biped_position_0.qad"
        }
        KeyframeGroup {
            target: hands_biped
            property: "rotation"
            keyframeSource: "animations/hands_biped_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine1
            property: "position"
            keyframeSource: "animations/bip01_Spine1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine1
            property: "rotation"
            keyframeSource: "animations/bip01_Spine1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm2
            property: "position"
            keyframeSource: "animations/bip01_R_Arm2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm2
            property: "rotation"
            keyframeSource: "animations/bip01_R_Arm2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine
            property: "position"
            keyframeSource: "animations/bip01_Spine_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine
            property: "rotation"
            keyframeSource: "animations/bip01_Spine_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm1
            property: "position"
            keyframeSource: "animations/bip01_R_Arm1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm1
            property: "rotation"
            keyframeSource: "animations/bip01_R_Arm1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Pelvis
            property: "position"
            keyframeSource: "animations/bip01_Pelvis_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Pelvis
            property: "rotation"
            keyframeSource: "animations/bip01_Pelvis_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm
            property: "position"
            keyframeSource: "animations/bip01_R_Arm_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm
            property: "rotation"
            keyframeSource: "animations/bip01_R_Arm_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone03
            property: "position"
            keyframeSource: "animations/bone03_position_0.qad"
        }
        KeyframeGroup {
            target: bone03
            property: "rotation"
            keyframeSource: "animations/bone03_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger21
            property: "position"
            keyframeSource: "animations/bip01_L_Finger21_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger21
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger21_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone04
            property: "position"
            keyframeSource: "animations/bone04_position_0.qad"
        }
        KeyframeGroup {
            target: bone04
            property: "rotation"
            keyframeSource: "animations/bone04_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger22
            property: "position"
            keyframeSource: "animations/bip01_L_Finger22_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger22
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger22_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm
            property: "position"
            keyframeSource: "animations/bip01_L_Arm_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm
            property: "rotation"
            keyframeSource: "animations/bip01_L_Arm_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm1
            property: "position"
            keyframeSource: "animations/bip01_L_Arm1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm1
            property: "rotation"
            keyframeSource: "animations/bip01_L_Arm1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm2
            property: "position"
            keyframeSource: "animations/bip01_L_Arm2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm2
            property: "rotation"
            keyframeSource: "animations/bip01_L_Arm2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Hand
            property: "position"
            keyframeSource: "animations/bip01_L_Hand_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Hand
            property: "rotation"
            keyframeSource: "animations/bip01_L_Hand_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger0
            property: "position"
            keyframeSource: "animations/bip01_L_Finger0_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger0
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger0_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger01
            property: "position"
            keyframeSource: "animations/bip01_L_Finger01_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger01
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger01_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger02
            property: "position"
            keyframeSource: "animations/bip01_L_Finger02_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger02
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger02_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger1
            property: "position"
            keyframeSource: "animations/bip01_L_Finger1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger1
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger11
            property: "position"
            keyframeSource: "animations/bip01_L_Finger11_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger11
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger11_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger12
            property: "position"
            keyframeSource: "animations/bip01_L_Finger12_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger12
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger12_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger3
            property: "position"
            keyframeSource: "animations/bip01_L_Finger3_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger3
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger3_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "idle": idle_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        idle_timeline,
    ]
}
