import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Lambda Core"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c3a2b/maps/lightmap.png")
    }

    Assets.C3a2b_map {
        id: map
    }

    Assets.C3a2b_map_hull0 {
        id: hull
    }

    Assets.C3a2b_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c3a2b/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(0.32, -3.56, 9.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Water {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#3d626e"
        fogDensity: 0.1425
        rendermode: 2
        renderamt: 128
        rendercolor: "#003296"
        mins: Qt.vector3d(-1.6, -5.12, 7.2)
        maxs: Qt.vector3d(1.6, -4.08, 10.08)
    }

    InfoLandmark {
        targetname: "c3a2_ab"
        position: Qt.vector3d(0, -5.04, 8.56)
    }

    Water {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#3d626e"
        fogDensity: 0.1425
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-0.48, -5.12, 10.08)
        maxs: Qt.vector3d(0.48, -4.08, 14.56)
    }

    ChangeLevelTrigger {
        body: map.model_3
        nextMap: "c3a2a"
        landmark: "c3a2_ab"
    }

    Ladder {
        brush: map.model_4
        mins: Qt.vector3d(-0.16, -0.5, 2.28)
        maxs: Qt.vector3d(0.16, 1.28, 2.32)
    }

    Ladder {
        brush: map.model_5
        mins: Qt.vector3d(-3.1, 1.28, 0.24)
        maxs: Qt.vector3d(-3.02, 4.48, 0.56)
    }

    Ladder {
        brush: map.model_6
        mins: Qt.vector3d(3.02, 1.28, -0.56)
        maxs: Qt.vector3d(3.1, 4.48, -0.24)
    }

    Ladder {
        brush: map.model_7
        mins: Qt.vector3d(-0.56, 3.84, -3.1)
        maxs: Qt.vector3d(-0.24, 7.04, -3.02)
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_13
        mins: Qt.vector3d(0.24, 3.84, 3.02)
        maxs: Qt.vector3d(0.56, 7.04, 3.1)
    }

    MultiSource {
        targetname: "ms1"
        target: "mm3"
        position: Qt.vector3d(-2.68, -4.56, -0.86)
        globalstate: "c3a2global1"
    }

    MultiManager {
        targetname: "mm3"
        position: Qt.vector3d(-2.46, -4.56, -0.86)
        targets: [{ name: "reactorsound1", delay: 0 }, { name: "water1", delay: 0 }, { name: "reactorspin1", delay: 1 }, { name: "reactorlight1", delay: 2 }, { name: "c3a2global1", delay: 0 }, { name: "c3a2global3", delay: 0 }, { name: "reactorwater", delay: 0 }]
    }

    MultiSource {
        targetname: "ms2"
        target: "mm4"
        position: Qt.vector3d(2.68, -4.56, 0.88)
        globalstate: "c3a2global2"
    }

    MultiManager {
        targetname: "mm4"
        position: Qt.vector3d(2.68, -4.56, 0.7)
        targets: [{ name: "reactorsound2", delay: 0 }, { name: "water2", delay: 0 }, { name: "reactorspin2", delay: 1 }, { name: "reactorlight2", delay: 2 }, { name: "c3a2global2", delay: 0 }, { name: "c3a2global4", delay: 0 }, { name: "reactorwater", delay: 0 }]
    }

    Train {
        body: map.model_14
        targetname: "reactorwater"
        target: "core0"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.6
        skin: -3
        fogColor: "#3d626e"
        fogDensity: 0.1425
        spawnflags: 8
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-4, -5.12, -4)
        maxs: Qt.vector3d(4, -0.32, 3.2)
    }

    PathCorner {
        targetname: "core2"
        position: Qt.vector3d(0, -2.72, 0)
        spawnflags: 1
    }

    PathCorner {
        targetname: "core1"
        target: "core2"
        position: Qt.vector3d(0, -4.4, 0)
        spawnflags: 1
    }

    PathCorner {
        targetname: "core0"
        target: "core1"
        position: Qt.vector3d(0, -6.56, 0)
        spawnflags: 1
    }

    Light {
        targetname: "reactorlight1"
        position: Qt.vector3d(0, 4.56, 0)
        style: 32
        spawnflags: 1
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Light {
        targetname: "reactorlight1"
        position: Qt.vector3d(0, -3.36, 0)
        style: 32
        spawnflags: 1
    }

    ChangeLevelTrigger {
        body: map.model_17
        nextMap: "c3a2c"
        landmark: "c3a2_bc"
    }

    Door {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        lip: 0.04
        wait: 5
        movesnd: 5
        stopsnd: 5
        mins: Qt.vector3d(-4.08, 6.4, -0.48)
        maxs: Qt.vector3d(-3.92, 7.36, 0.48)
    }

    Light {
        targetname: "reactorlight2"
        position: Qt.vector3d(0, -4, 0)
        style: 33
        spawnflags: 1
    }

    Light {
        targetname: "reactorlight2"
        position: Qt.vector3d(0, 4.4, 0)
        style: 33
        spawnflags: 1
    }

    Rotating {
        body: map.model_19
        targetname: "reactorspin2"
        position: Qt.vector3d(0, -3.52, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        fanfriction: 20
        dmg: 1000
        volume: 10
        spawnflags: 34
    }

    Rotating {
        body: map.model_20
        targetname: "reactorspin1"
        position: Qt.vector3d(0, -3.52, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 15
        fanfriction: 20
        dmg: 1000
        volume: 10
        spawnflags: 32
    }

    AmbientGeneric {
        targetname: "water1"
        position: Qt.vector3d(-3.6, -4.57, 0)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 4
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "water2"
        position: Qt.vector3d(3.6, -4.57, 0)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 4
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "reactorsound1"
        position: Qt.vector3d(0, -3.52, 0)
        message: "ambience/industrial2.wav"
        looped: true
        health: 8
        volstart: 2
        fadein: 2
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "reactorsound2"
        position: Qt.vector3d(0, 4.4, 0)
        message: "ambience/zapmachine.wav"
        looped: true
        health: 7
        volstart: 1
        fadein: 2
        spawnflags: 24
    }

    EnvSound {
        position: Qt.vector3d(2.52, -4.28, 2.72)
    }

    EnvSound {
        position: Qt.vector3d(0, -4.8, 2.76)
        radius: 1.28
        roomtype: 7
    }

    AmbientGeneric {
        targetname: "reactorsound2"
        position: Qt.vector3d(0, -3.68, 0)
        message: "ambience/industrial2.wav"
        looped: true
        health: 6
        volstart: 2
        fadein: 2
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "reactorsound1"
        position: Qt.vector3d(0, 4.8, 0)
        message: "ambience/zapmachine.wav"
        looped: true
        health: 4
        volstart: 1
        fadein: 2
        spawnflags: 24
    }

    EnvSound {
        position: Qt.vector3d(-3.36, 6.88, 0)
        radius: 1.28
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(-5.28, 6.88, 0)
        radius: 1.28
        roomtype: 3
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 128
        rendercolor: "#ff910d"
        renderfx: 1
    }

    RotatingButton {
        body: map.model_22
        target: "ms2"
        position: Qt.vector3d(2.97, -4.55, 0.45)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 3
        sounds: 23
        spawnflags: 128
        mins: Qt.vector3d(-0.01, -0.11, -0.11)
        maxs: Qt.vector3d(0.01, 0.11, 0.11)
    }

    RotatingButton {
        body: map.model_23
        target: "ms1"
        position: Qt.vector3d(-2.97, -4.55, 0.45)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 3
        sounds: 21
        spawnflags: 128
        mins: Qt.vector3d(-0.01, -0.11, -0.11)
        maxs: Qt.vector3d(0.01, 0.11, 0.11)
    }

    Train {
        body: map.model_24
        targetname: "zap01b"
        target: "zappath01"
        position: Qt.vector3d(-1.52, 1.6, 1.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.4, -0.16, -0.4)
        maxs: Qt.vector3d(0.4, 0.16, 0.4)
    }

    Train {
        body: map.model_25
        targetname: "zap03b"
        target: "zappath03"
        position: Qt.vector3d(-1.52, 6.72, -0.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 4
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.4, -0.16, -0.4)
        maxs: Qt.vector3d(0.4, 0.16, 0.4)
    }

    PathCorner {
        targetname: "zappath01"
        target: "zappath0101"
        position: Qt.vector3d(-3.18, 1.6, 0)
    }

    PathCorner {
        targetname: "zappath0101"
        target: "zappath0102"
        position: Qt.vector3d(-3.06, 1.6, -0.82)
    }

    PathCorner {
        targetname: "zappath0102"
        target: "zappath0103"
        position: Qt.vector3d(-2.74, 1.6, -1.6)
    }

    PathCorner {
        targetname: "zappath0103"
        target: "zappath0104"
        position: Qt.vector3d(-2.24, 1.6, -2.26)
    }

    PathCorner {
        targetname: "zappath0104"
        target: "zappath0105"
        position: Qt.vector3d(-1.58, 1.6, -2.76)
    }

    PathCorner {
        targetname: "zappath0105"
        target: "zappath0106"
        position: Qt.vector3d(-0.82, 1.6, -3.08)
    }

    PathCorner {
        targetname: "zappath0106"
        target: "zappath0107"
        position: Qt.vector3d(0, 1.6, -3.18)
    }

    PathCorner {
        targetname: "zappath0107"
        target: "zappath0108"
        position: Qt.vector3d(0.82, 1.6, -3.08)
    }

    PathCorner {
        targetname: "zappath0108"
        target: "zappath0109"
        position: Qt.vector3d(1.58, 1.6, -2.76)
    }

    PathCorner {
        targetname: "zappath0109"
        target: "zappath0110"
        position: Qt.vector3d(2.24, 1.6, -2.24)
    }

    PathCorner {
        targetname: "zappath0110"
        target: "zappath0111"
        position: Qt.vector3d(2.76, 1.6, -1.58)
    }

    PathCorner {
        targetname: "zappath0111"
        target: "zappath0112"
        position: Qt.vector3d(3.08, 1.6, -0.82)
    }

    PathCorner {
        targetname: "zappath0112"
        target: "zappath0113"
        position: Qt.vector3d(3.18, 1.6, 0)
    }

    PathCorner {
        targetname: "zappath0113"
        target: "zappath0114"
        position: Qt.vector3d(3.08, 1.6, 0.82)
    }

    PathCorner {
        targetname: "zappath0114"
        target: "zappath0115"
        position: Qt.vector3d(2.76, 1.6, 1.58)
    }

    PathCorner {
        targetname: "zappath0115"
        target: "zappath0116"
        position: Qt.vector3d(2.24, 1.6, 2.24)
    }

    PathCorner {
        targetname: "zappath0116"
        target: "zappath0117"
        position: Qt.vector3d(1.6, 1.6, 2.74)
    }

    PathCorner {
        targetname: "zappath0117"
        target: "zappath0118"
        position: Qt.vector3d(0.82, 1.6, 3.08)
    }

    PathCorner {
        targetname: "zappath0118"
        target: "zappath0119"
        position: Qt.vector3d(0, 1.6, 3.18)
    }

    PathCorner {
        targetname: "zappath0119"
        target: "zappath0120"
        position: Qt.vector3d(-0.82, 1.6, 3.08)
    }

    PathCorner {
        targetname: "zappath0120"
        target: "zappath0121"
        position: Qt.vector3d(-1.58, 1.6, 2.74)
    }

    PathCorner {
        targetname: "zappath0121"
        target: "zappath0122"
        position: Qt.vector3d(-2.24, 1.6, 2.24)
    }

    PathCorner {
        targetname: "zappath0122"
        target: "zappath0123"
        position: Qt.vector3d(-2.74, 1.6, 1.58)
    }

    PathCorner {
        targetname: "zappath0123"
        target: "zappath01"
        position: Qt.vector3d(-3.06, 1.6, 0.82)
    }

    PathCorner {
        targetname: "zappath02"
        target: "zappath0201"
        position: Qt.vector3d(-3.18, 4.16, 0)
    }

    PathCorner {
        targetname: "zappath0201"
        target: "zappath0202"
        position: Qt.vector3d(-3.06, 4.16, -0.82)
    }

    PathCorner {
        targetname: "zappath0202"
        target: "zappath0203"
        position: Qt.vector3d(-2.74, 4.16, -1.6)
    }

    PathCorner {
        targetname: "zappath0203"
        target: "zappath0204"
        position: Qt.vector3d(-2.24, 4.16, -2.26)
    }

    PathCorner {
        targetname: "zappath0204"
        target: "zappath0205"
        position: Qt.vector3d(-1.58, 4.16, -2.76)
    }

    PathCorner {
        targetname: "zappath0205"
        target: "zappath0206"
        position: Qt.vector3d(-0.82, 4.16, -3.08)
    }

    PathCorner {
        targetname: "zappath0206"
        target: "zappath0207"
        position: Qt.vector3d(0, 4.16, -3.18)
    }

    PathCorner {
        targetname: "zappath0207"
        target: "zappath0208"
        position: Qt.vector3d(0.82, 4.16, -3.08)
    }

    PathCorner {
        targetname: "zappath0208"
        target: "zappath0209"
        position: Qt.vector3d(1.58, 4.16, -2.76)
    }

    PathCorner {
        targetname: "zappath0209"
        target: "zappath0210"
        position: Qt.vector3d(2.24, 4.16, -2.24)
    }

    PathCorner {
        targetname: "zappath0210"
        target: "zappath0211"
        position: Qt.vector3d(2.76, 4.16, -1.58)
    }

    PathCorner {
        targetname: "zappath0211"
        target: "zappath0212"
        position: Qt.vector3d(3.08, 4.16, -0.82)
    }

    PathCorner {
        targetname: "zappath0212"
        target: "zappath0213"
        position: Qt.vector3d(3.18, 4.16, 0)
    }

    PathCorner {
        targetname: "zappath0213"
        target: "zappath0214"
        position: Qt.vector3d(3.08, 4.16, 0.82)
    }

    PathCorner {
        targetname: "zappath0214"
        target: "zappath0215"
        position: Qt.vector3d(2.76, 4.16, 1.58)
    }

    PathCorner {
        targetname: "zappath0215"
        target: "zappath0216"
        position: Qt.vector3d(2.24, 4.16, 2.24)
    }

    PathCorner {
        targetname: "zappath0216"
        target: "zappath0217"
        position: Qt.vector3d(1.6, 4.16, 2.74)
    }

    PathCorner {
        targetname: "zappath0217"
        target: "zappath0218"
        position: Qt.vector3d(0.82, 4.16, 3.08)
    }

    PathCorner {
        targetname: "zappath0218"
        target: "zappath0219"
        position: Qt.vector3d(0, 4.16, 3.18)
    }

    PathCorner {
        targetname: "zappath0219"
        target: "zappath0220"
        position: Qt.vector3d(-0.82, 4.16, 3.08)
    }

    PathCorner {
        targetname: "zappath0220"
        target: "zappath0221"
        position: Qt.vector3d(-1.58, 4.16, 2.74)
    }

    PathCorner {
        targetname: "zappath0221"
        target: "zappath0222"
        position: Qt.vector3d(-2.24, 4.16, 2.24)
    }

    PathCorner {
        targetname: "zappath0222"
        target: "zappath0223"
        position: Qt.vector3d(-2.74, 4.16, 1.58)
    }

    PathCorner {
        targetname: "zappath0223"
        target: "zappath02"
        position: Qt.vector3d(-3.06, 4.16, 0.82)
    }

    PathCorner {
        targetname: "zappath03"
        target: "zappath0301"
        position: Qt.vector3d(-3.18, 6.72, 0)
    }

    PathCorner {
        targetname: "zappath0301"
        target: "zappath0302"
        position: Qt.vector3d(-3.06, 6.72, -0.82)
    }

    PathCorner {
        targetname: "zappath0302"
        target: "zappath0303"
        position: Qt.vector3d(-2.74, 6.72, -1.6)
    }

    PathCorner {
        targetname: "zappath0303"
        target: "zappath0304"
        position: Qt.vector3d(-2.24, 6.72, -2.26)
    }

    PathCorner {
        targetname: "zappath0304"
        target: "zappath0305"
        position: Qt.vector3d(-1.58, 6.72, -2.76)
    }

    PathCorner {
        targetname: "zappath0305"
        target: "zappath0306"
        position: Qt.vector3d(-0.82, 6.72, -3.08)
    }

    PathCorner {
        targetname: "zappath0306"
        target: "zappath0307"
        position: Qt.vector3d(0, 6.72, -3.18)
    }

    PathCorner {
        targetname: "zappath0307"
        target: "zappath0308"
        position: Qt.vector3d(0.82, 6.72, -3.08)
    }

    PathCorner {
        targetname: "zappath0308"
        target: "zappath0309"
        position: Qt.vector3d(1.58, 6.72, -2.76)
    }

    PathCorner {
        targetname: "zappath0309"
        target: "zappath0310"
        position: Qt.vector3d(2.24, 6.72, -2.24)
    }

    PathCorner {
        targetname: "zappath0310"
        target: "zappath0311"
        position: Qt.vector3d(2.76, 6.72, -1.58)
    }

    PathCorner {
        targetname: "zappath0311"
        target: "zappath0312"
        position: Qt.vector3d(3.08, 6.72, -0.82)
    }

    PathCorner {
        targetname: "zappath0312"
        target: "zappath0313"
        position: Qt.vector3d(3.18, 6.72, 0)
    }

    PathCorner {
        targetname: "zappath0313"
        target: "zappath0314"
        position: Qt.vector3d(3.08, 6.72, 0.82)
    }

    PathCorner {
        targetname: "zappath0314"
        target: "zappath0315"
        position: Qt.vector3d(2.76, 6.72, 1.58)
    }

    PathCorner {
        targetname: "zappath0315"
        target: "zappath0316"
        position: Qt.vector3d(2.24, 6.72, 2.24)
    }

    PathCorner {
        targetname: "zappath0316"
        target: "zappath0317"
        position: Qt.vector3d(1.6, 6.72, 2.74)
    }

    PathCorner {
        targetname: "zappath0317"
        target: "zappath0318"
        position: Qt.vector3d(0.82, 6.72, 3.08)
    }

    PathCorner {
        targetname: "zappath0318"
        target: "zappath0319"
        position: Qt.vector3d(0, 6.72, 3.18)
    }

    PathCorner {
        targetname: "zappath0319"
        target: "zappath0320"
        position: Qt.vector3d(-0.82, 6.72, 3.08)
    }

    PathCorner {
        targetname: "zappath0320"
        target: "zappath0321"
        position: Qt.vector3d(-1.58, 6.72, 2.74)
    }

    PathCorner {
        targetname: "zappath0321"
        target: "zappath0322"
        position: Qt.vector3d(-2.24, 6.72, 2.24)
    }

    PathCorner {
        targetname: "zappath0322"
        target: "zappath0323"
        position: Qt.vector3d(-2.74, 6.72, 1.58)
    }

    PathCorner {
        targetname: "zappath0323"
        target: "zappath03"
        position: Qt.vector3d(-3.06, 6.72, 0.82)
    }

    TeleportTrigger {
        body: map.model_26
        target: "d02a"
    }

    ChangeLevelTrigger {
        body: map.model_27
        nextMap: "c3a2c"
        landmark: "c3a2_cb"
    }

    EnvGlobal {
        targetname: "c3a2global2"
        position: Qt.vector3d(-9, 6.64, -0.2)
        globalstate: "c3a2global2"
    }

    EnvGlobal {
        targetname: "c3a2global4"
        position: Qt.vector3d(-9, 6.64, -0.4)
        globalstate: "c3a2global4"
    }

    EnvGlobal {
        targetname: "c3a2global3"
        position: Qt.vector3d(-9, 6.64, 0)
        globalstate: "c3a2global3"
    }

    EnvGlobal {
        targetname: "c3a2global1"
        position: Qt.vector3d(-9, 6.64, 0.2)
        globalstate: "c3a2global1"
    }

    InfoLandmark {
        targetname: "c3a2_bc"
        position: Qt.vector3d(-8.8, 6.48, -5.28)
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(-5.96, 7.03, 2.36)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.57, 7.62, 1.92)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.56, 6.4, 2.04)
        source: "decals/_scorch1.png"
    }

    Spark {
        position: Qt.vector3d(-5.96, 7.68, 2.36)
        maxDelay: 2
    }

    OnceTrigger {
        body: map.model_29
        target: "c3a2b_debris01"
    }

    Breakable {
        body: map.model_30
        targetname: "c3a2b_debris01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        mins: Qt.vector3d(-6.4, 7.2, 1.92)
        maxs: Qt.vector3d(-5.6, 7.36, 2.16)
    }

    Spark {
        position: Qt.vector3d(-5.36, 4.64, -1.92)
        maxDelay: 1
    }

    Render {
        targetname: "dontuseme"
        target: "colonel"
        position: Qt.vector3d(-7.96, 7.04, -3.3)
        rendermode: 5
        renderamt: 200
        renderfx: 6
        rendercolor: "#05dd00"
    }

    Water {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#3d626e"
        fogDensity: 0.1425
        rendermode: 2
        renderamt: 128
        rendercolor: "#003296"
        mins: Qt.vector3d(-0.32, -5.12, 3.2)
        maxs: Qt.vector3d(0.28, -4.08, 7.2)
    }

    Bubbles {
        body: map.model_32
        density: 3
        frequency: 5
        mins: Qt.vector3d(-0.16, -5.12, 8.72)
        maxs: Qt.vector3d(0.16, -4.08, 9.04)
    }

    Bubbles {
        body: map.model_33
        density: 2
        frequency: 2
        mins: Qt.vector3d(-0.16, -5.12, 8.08)
        maxs: Qt.vector3d(0.16, -4.08, 8.4)
    }

    Sprite {
        position: Qt.vector3d(-2.6, 1.84, 3.56)
        source: "sprites/tele1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(-5.04, 1.84, 4.76)
        source: "sprites/exit1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Train {
        body: map.model_34
        targetname: "zap03c"
        target: "zappath03"
        position: Qt.vector3d(-2.48, 6.72, -0.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 3
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.4, -0.16, -0.4)
        maxs: Qt.vector3d(0.4, 0.16, 0.4)
    }

    Door {
        body: map.model_35
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lockedSound: 2
        mins: Qt.vector3d(-5.64, 1.28, 3.84)
        maxs: Qt.vector3d(-5.6, 2.24, 4.8)
    }

    Laser {
        targetname: "reactorspark1"
        position: Qt.vector3d(0, 1.6, 0)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "zap01b"
        damage: 175
        width: 64
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffff00"
        renderfx: 13
        spawnflags: 32
    }

    Laser {
        targetname: "reactorspark1"
        position: Qt.vector3d(0, 1.6, 0)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "zap01b"
        damage: 175
        width: 16
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 13
        spawnflags: 32
    }

    Laser {
        targetname: "reactorspark1"
        position: Qt.vector3d(0, 6.72, 0)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "zap03b"
        damage: 175
        width: 64
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffff00"
        renderfx: 13
        spawnflags: 32
    }

    Laser {
        targetname: "reactorspark1"
        position: Qt.vector3d(0, 6.72, 0)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "zap03b"
        damage: 175
        width: 16
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 13
        spawnflags: 32
    }

    Laser {
        targetname: "reactorspark1"
        position: Qt.vector3d(0, 6.72, 0)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "zap03c"
        damage: 175
        width: 64
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffff00"
        renderfx: 13
        spawnflags: 32
    }

    Laser {
        targetname: "reactorspark1"
        position: Qt.vector3d(0, 6.72, 0)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "zap03c"
        damage: 175
        width: 16
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 13
        spawnflags: 32
    }

    Train {
        body: map.model_36
        targetname: "zap02b"
        target: "zappath02"
        position: Qt.vector3d(-1.52, 6.72, 0.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 5
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.4, -0.16, -0.4)
        maxs: Qt.vector3d(0.4, 0.16, 0.4)
    }

    Train {
        body: map.model_37
        targetname: "zap02c"
        target: "zappath02"
        position: Qt.vector3d(-2.48, 6.72, 0.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.4, -0.16, -0.4)
        maxs: Qt.vector3d(0.4, 0.16, 0.4)
    }

    Laser {
        targetname: "reactorspark1"
        position: Qt.vector3d(0, 4.16, 0)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "zap02c"
        damage: 175
        width: 64
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffff00"
        renderfx: 13
        spawnflags: 32
    }

    Laser {
        targetname: "reactorspark1"
        position: Qt.vector3d(0, 4.16, 0)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "zap02b"
        damage: 175
        width: 64
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffff00"
        renderfx: 13
        spawnflags: 32
    }

    Laser {
        targetname: "reactorspark1"
        position: Qt.vector3d(0, 4.16, 0)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "zap02c"
        damage: 175
        width: 16
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 13
        spawnflags: 32
    }

    Laser {
        targetname: "reactorspark1"
        position: Qt.vector3d(0, 4.16, 0)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "zap02b"
        damage: 175
        width: 16
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffffff"
        renderfx: 13
        spawnflags: 32
    }

    Laser {
        targetname: "laser01a"
        position: Qt.vector3d(-0.52, 1.6, 0.76)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "target01"
        damage: 300
        width: 128
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ff8000"
        spawnflags: 32
    }

    Laser {
        targetname: "laser01b"
        position: Qt.vector3d(-0.52, 1.6, 0.76)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "target01"
        damage: 300
        width: 32
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffffff"
        spawnflags: 32
    }

    Laser {
        targetname: "laser02a"
        position: Qt.vector3d(-0.76, 1.6, 0.52)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "target02"
        damage: 300
        width: 128
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ff8000"
        spawnflags: 32
    }

    Laser {
        targetname: "laser02b"
        position: Qt.vector3d(-0.76, 1.6, 0.52)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "target02"
        damage: 300
        width: 32
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffffff"
        spawnflags: 32
    }

    Laser {
        targetname: "laser03a"
        position: Qt.vector3d(-0.72, 4.16, -0.48)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "target03"
        damage: 300
        width: 128
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ff8000"
        spawnflags: 32
    }

    Laser {
        targetname: "laser03b"
        position: Qt.vector3d(-0.72, 4.16, -0.48)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "target03"
        damage: 300
        width: 32
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffffff"
        spawnflags: 32
    }

    Laser {
        targetname: "laser04a"
        position: Qt.vector3d(0.48, 4.16, -0.72)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "target04"
        damage: 300
        width: 128
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ff8000"
        spawnflags: 32
    }

    Laser {
        targetname: "laser04b"
        position: Qt.vector3d(0.48, 4.16, -0.72)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "target04"
        damage: 300
        width: 32
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffffff"
        spawnflags: 32
    }

    Laser {
        targetname: "laser05a"
        position: Qt.vector3d(0.72, 4.16, 0.48)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "target05"
        damage: 300
        width: 128
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ff8000"
        spawnflags: 32
    }

    Laser {
        targetname: "laser05b"
        position: Qt.vector3d(0.72, 4.16, 0.48)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "target05"
        damage: 300
        width: 32
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffffff"
        spawnflags: 32
    }

    Laser {
        targetname: "laserdoor"
        position: Qt.vector3d(-1.08, 6.72, 0)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "target06"
        damage: 300
        width: 128
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ff8000"
        spawnflags: 32
    }

    Laser {
        targetname: "laserdoor"
        position: Qt.vector3d(-1.08, 6.72, 0)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "target06"
        damage: 300
        width: 32
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffffff"
        spawnflags: 32
    }

    Laser {
        targetname: "laser07a"
        position: Qt.vector3d(0, 6.72, 0.92)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "target07"
        damage: 300
        width: 128
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ff8000"
        spawnflags: 32
    }

    Laser {
        targetname: "laser07b"
        position: Qt.vector3d(0, 6.72, 0.92)
        source: "sprites/lgtning.png"
        frameCount: 3
        endSprite: "sprites/glow03.png"
        endFrames: 1
        laserTarget: "target07"
        damage: 300
        width: 32
        noiseAmplitude: 48
        textureScroll: 35
        framestart: 1
        renderamt: 128
        rendercolor: "#ffffff"
        spawnflags: 32
    }

    InfoTarget {
        targetname: "target01"
        position: Qt.vector3d(-1.96, 1.6, 2.52)
    }

    InfoTarget {
        targetname: "target02"
        position: Qt.vector3d(-2.96, 1.6, 1.2)
    }

    InfoTarget {
        targetname: "target03"
        position: Qt.vector3d(-2.52, 4.16, -1.96)
    }

    InfoTarget {
        targetname: "target04"
        position: Qt.vector3d(1.24, 4.16, -2.9)
    }

    InfoTarget {
        targetname: "target05"
        position: Qt.vector3d(2.52, 4.16, 1.9)
    }

    InfoTarget {
        targetname: "target06"
        position: Qt.vector3d(-6.39, 6.72, 0)
    }

    InfoTarget {
        targetname: "target07"
        position: Qt.vector3d(0, 6.72, 3.19)
    }

    MultiManager {
        targetname: "burst1"
        position: Qt.vector3d(-8.32, 6.92, 0.88)
        targets: [{ name: "sound07", delay: 2 }, { name: "sound03", delay: 1 }, { name: "sound01", delay: 0 }, { name: "burst2", delay: 3 }, { name: "laser07b", delay: 2 }, { name: "laser07a", delay: 2 }, { name: "laser03b#1", delay: 2 }, { name: "laser03a#1", delay: 2 }, { name: "laser03b", delay: 1 }, { name: "laser03a", delay: 1 }, { name: "laser01b#1", delay: 1 }, { name: "laser01a#1", delay: 1 }, { name: "laser01b", delay: 0 }, { name: "laser01a", delay: 0 }]
    }

    MultiManager {
        targetname: "burst2"
        position: Qt.vector3d(-8.32, 6.92, 0.64)
        targets: [{ name: "sound04", delay: 2 }, { name: "sound02", delay: 1 }, { name: "laser07b", delay: 0 }, { name: "laser07a", delay: 0 }, { name: "laser04b#1", delay: 3 }, { name: "laser04b", delay: 2 }, { name: "laser04a#1", delay: 3 }, { name: "laser04a", delay: 2 }, { name: "laser02b#1", delay: 2 }, { name: "laser02a#1", delay: 2 }, { name: "laser02b", delay: 1 }, { name: "laser02a", delay: 1 }, { name: "burst3", delay: 2 }]
    }

    MultiManager {
        targetname: "burst3"
        position: Qt.vector3d(-8.32, 6.92, 0.4)
        targets: [{ name: "sound06", delay: 1 }, { name: "sound05", delay: 0 }, { name: "laser06b#1", delay: 2 }, { name: "laser06b", delay: 1 }, { name: "laser06a#1", delay: 2 }, { name: "laser06a", delay: 1 }, { name: "laser05b#1", delay: 1 }, { name: "laser05a#1", delay: 1 }, { name: "laser05b", delay: 0 }, { name: "laser05a", delay: 0 }, { name: "burst1", delay: 3 }]
    }

    OnceTrigger {
        body: map.model_38
        target: "reactorsparks_mm"
    }

    Trigger {
        body: map.model_39
    }

    EnvSound {
        position: Qt.vector3d(-10.04, 6.84, -0.32)
        radius: 1.28
        roomtype: 6
    }

    Wall {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Trigger {
        body: map.model_41
    }

    Wall {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_43
        mins: Qt.vector3d(-10.84, 6.48, -0.12)
        maxs: Qt.vector3d(-10.8, 7.76, 0.2)
    }

    Breakable {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 7
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-9.22, 6.48, -0.98)
        maxs: Qt.vector3d(-9.18, 7.52, -0.46)
    }

    InfoLandmark {
        targetname: "c3a2_cb"
        position: Qt.vector3d(-6.4, 1.32, 5.12)
    }

    InfoLandmark {
        targetname: "c3a2_bc2"
        position: Qt.vector3d(-6.4, 1.32, 4)
    }

    TeleportDestination {
        targetname: "d08a"
        position: Qt.vector3d(-6.4, 1.24, 5.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_45
        nextMap: "c3a2c"
        landmark: "c3a2_bc2"
    }

    MultipleTrigger {
        body: map.model_46
        target: "tele01b_mm"
        wait: 4
    }

    TeleportTrigger {
        body: map.model_47
        target: "d01b"
        delay: 2
        master: "tele01b_ms"
    }

    Fade {
        targetname: "tele_fade"
        position: Qt.vector3d(-5.04, 1.6, 5.36)
        rendercolor: "#00ff00"
        renderamt: 255
        holdtime: 0
        duration: 1
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "tele_sound1"
        position: Qt.vector3d(-5.28, 1.6, 5.36)
        message: "debris/beamstart8.wav"
        soundLength: 1.3
        health: 10
        volstart: 10
        spawnflags: 49
    }

    MultiSource {
        targetname: "tele01b_ms"
        position: Qt.vector3d(-4.36, 1.6, 5.36)
    }

    MultiManager {
        targetname: "tele01b_mm"
        position: Qt.vector3d(-4.6, 1.6, 5.36)
        targets: [{ name: "tele01b_ms#1", delay: 0.3 }, { name: "tele01b_ms", delay: 0.2 }, { name: "tele_fade", delay: 0.1 }, { name: "tele_sound1", delay: 0 }]
    }

    TeleportDestination {
        targetname: "d01b"
        position: Qt.vector3d(-5.04, 1.8, 4.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TeleportDestination {
        targetname: "d02a"
        position: Qt.vector3d(-6.4, 1.24, 4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ArmorCharger {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-4.48, 1.6, 5.46)
        maxs: Qt.vector3d(-4.16, 2.08, 5.54)
    }

    MultiManager {
        targetname: "spawnin04_mm"
        position: Qt.vector3d(-2.92, 1.66, 2.18)
        targets: [{ name: "c3a2_spawn03#1", delay: 9 }, { name: "c3a2_spawn03", delay: 8 }, { name: "c3a2_spawn02#1", delay: 4 }, { name: "c3a2_spawn02", delay: 3 }]
    }

    OnceTrigger {
        body: map.model_49
        target: "spawnin04_mm"
    }

    Light {
        targetname: "smtele_light03"
        position: Qt.vector3d(-4.96, 1.96, 3.52)
        style: 34
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite03a"
        position: Qt.vector3d(-4.96, 1.96, 3.52)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "smtele_sprite03b"
        position: Qt.vector3d(-4.96, 1.96, 3.52)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "c3a2_03mm"
        position: Qt.vector3d(-4.96, 1.96, 3.52)
        targets: [{ name: "smtele_beams03", delay: 0 }, { name: "smtele_light03#1", delay: 1 }, { name: "smtele_sprite03a", delay: 0 }, { name: "smtele_light03", delay: 0 }, { name: "smtele_beams03#1", delay: 1 }, { name: "smtele_sound03b", delay: 0.5 }, { name: "smtele_sprite03b", delay: 0 }, { name: "smtele_sound03a", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "smtele_sound03a"
        position: Qt.vector3d(-4.96, 1.96, 3.52)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound03b"
        position: Qt.vector3d(-4.96, 1.96, 3.52)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams03"
        position: Qt.vector3d(-4.96, 1.96, 3.52)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams03"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 1
        rendercolor: "#c5f3a9"
        spawnflags: 6
    }

    MonsterMaker {
        targetname: "c3a2_spawn03"
        target: "c3a2_03mm"
        position: Qt.vector3d(-4.96, 1.52, 3.52)
        eulerRotation: Qt.vector3d(0, -83, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 2
        maxLiveChildren: 1
        delay: 2
    }

    Light {
        targetname: "smtele_light02"
        position: Qt.vector3d(-2.08, 1.96, 1.6)
        style: 35
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite02a"
        position: Qt.vector3d(-2.08, 1.96, 1.6)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    Sprite {
        targetname: "smtele_sprite02b"
        position: Qt.vector3d(-2.08, 1.96, 1.6)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "c3a2_02mm"
        position: Qt.vector3d(-2.08, 1.96, 1.6)
        targets: [{ name: "smtele_sprite02b", delay: 0 }, { name: "smtele_sound02b", delay: 0.5 }, { name: "smtele_light02#1", delay: 1 }, { name: "smtele_beams02#1", delay: 1 }, { name: "smtele_beams02", delay: 0 }, { name: "smtele_light02", delay: 0 }, { name: "smtele_sprite02a", delay: 0 }, { name: "smtele_sound02a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "c3a2_spawn02"
        target: "c3a2_02mm"
        position: Qt.vector3d(-2.08, 1.52, 1.6)
        eulerRotation: Qt.vector3d(0, 151, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 2
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound02a"
        position: Qt.vector3d(-2.08, 1.96, 1.6)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound02b"
        position: Qt.vector3d(-2.08, 1.96, 1.6)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams02"
        position: Qt.vector3d(-2.08, 1.96, 1.6)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams02"
        life: 0.5
        strikeTime: -0.5
        boltWidth: 18
        noiseAmplitude: 65
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 1
        rendercolor: "#c5f3a9"
        spawnflags: 6
    }

    GaussclipItem {
        position: Qt.vector3d(-3.44, 1.44, 5.12)
        eulerRotation: Qt.vector3d(0, 29, 0)
    }

    Door {
        body: map.model_50
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 8
        mins: Qt.vector3d(-0.96, 1.44, -0.96)
        maxs: Qt.vector3d(0.96, 1.76, 0.96)
    }

    Door {
        body: map.model_51
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 8
        mins: Qt.vector3d(-0.96, 4, -0.96)
        maxs: Qt.vector3d(0.96, 4.32, 0.96)
    }

    Door {
        body: map.model_52
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 8
        mins: Qt.vector3d(-0.96, 6.56, -0.96)
        maxs: Qt.vector3d(0.96, 7.04, 0.96)
    }

    MultiManager {
        targetname: "reactorsparks_mm"
        position: Qt.vector3d(-0.68, 1.6, 1.92)
        targets: [{ name: "laserdoor_mm1", delay: 4 }, { name: "reactorspark2", delay: 15 }, { name: "reactorspark1", delay: 10 }, { name: "burst1", delay: 5 }, { name: "zap03c", delay: 0 }, { name: "zap03b", delay: 0 }, { name: "zap02c", delay: 0 }, { name: "zap02b", delay: 0 }, { name: "zap01b", delay: 0 }]
    }

    AlienSlave {
        position: Qt.vector3d(2.2, 4.2, 1.72)
        eulerRotation: Qt.vector3d(0, 85, 0)
    }

    AlienSlave {
        position: Qt.vector3d(-2.64, 1.52, 1.08)
        eulerRotation: Qt.vector3d(0, -88, 0)
    }

    AmbientGeneric {
        targetname: "sound01"
        position: Qt.vector3d(-1.84, 1.6, 2.4)
        message: "debris/zap8.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "sound02"
        position: Qt.vector3d(-2.8, 1.6, 1.12)
        message: "debris/zap8.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "sound03"
        position: Qt.vector3d(-2.4, 4.16, -1.84)
        message: "debris/zap8.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "sound04"
        position: Qt.vector3d(1.12, 4.16, -2.76)
        message: "debris/zap8.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "sound05"
        position: Qt.vector3d(2.4, 4.16, 1.78)
        message: "debris/zap8.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "sound07"
        position: Qt.vector3d(0, 6.72, 3.06)
        message: "debris/zap8.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "laserdoor"
        position: Qt.vector3d(-6.32, 6.72, 0)
        message: "debris/zap3.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 24
    }

    Wall {
        body: map.model_53
        targetname: "p2_status"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_54
        targetname: "p1_status"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sprite {
        targetname: "p2_status"
        position: Qt.vector3d(2.99, -4.32, 0.39)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    Sprite {
        targetname: "p1_status"
        position: Qt.vector3d(-2.99, -4.32, 0.51)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    MultiManager {
        targetname: "p1_status_mm"
        position: Qt.vector3d(0, -4.4, 7.36)
        targets: [{ name: "p1_status_tr", delay: 0.5 }, { name: "p1_status", delay: 0 }]
    }

    RelayTrigger {
        targetname: "p1_status_tr"
        position: Qt.vector3d(-0.24, -4.4, 7.36)
        triggerstate: 1
        killtarget: "p1_status_trigger"
    }

    RelayTrigger {
        targetname: "p2_status_tr"
        position: Qt.vector3d(-0.24, -4.4, 5.84)
        triggerstate: 1
        killtarget: "p2_status_trigger"
    }

    MultiManager {
        targetname: "p2_status_mm"
        position: Qt.vector3d(0, -4.4, 5.84)
        targets: [{ name: "p2_status_tr", delay: 0.5 }, { name: "p2_status", delay: 0 }]
    }

    MultiSource {
        targetname: "p1_ms"
        target: "p1_status_mm"
        position: Qt.vector3d(0.2, -4.4, 7.36)
        globalstate: "c3a2global1"
    }

    MultiSource {
        targetname: "p2_ms"
        target: "p2_status_mm"
        position: Qt.vector3d(0.2, -4.4, 5.84)
        globalstate: "c3a2global2"
    }

    Sprite {
        targetname: "p1_status"
        position: Qt.vector3d(-2.99, -4.32, 0.39)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#ea0000"
        spawnflags: 1
    }

    Sprite {
        targetname: "p2_status"
        position: Qt.vector3d(2.99, -4.32, 0.51)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#cc0000"
        spawnflags: 1
    }

    MultipleTrigger {
        body: map.model_55
        targetname: "p1_status_trigger"
        target: "p1_ms"
        wait: 2
    }

    MultipleTrigger {
        body: map.model_56
        targetname: "p2_status_trigger"
        target: "p2_ms"
        wait: 2
    }

    MultiManager {
        targetname: "laserdoor_mm1"
        position: Qt.vector3d(-8.32, 6.92, -0.16)
        targets: [{ name: "laserdoor_mm2", delay: 20 }, { name: "laserdoor#5", delay: 17 }, { name: "laserdoor#4", delay: 13 }, { name: "laserdoor#3", delay: 10 }, { name: "laserdoor#2", delay: 5 }, { name: "laserdoor#1", delay: 3 }, { name: "laserdoor", delay: 0 }]
    }

    MultiManager {
        targetname: "laserdoor_mm2"
        position: Qt.vector3d(-8.32, 6.92, -0.4)
        targets: [{ name: "laserdoor_mm1", delay: 20 }, { name: "laserdoor#5", delay: 17 }, { name: "laserdoor#4", delay: 13 }, { name: "laserdoor#3", delay: 10 }, { name: "laserdoor#2", delay: 5 }, { name: "laserdoor#1", delay: 3 }, { name: "laserdoor", delay: 0 }]
    }
}
