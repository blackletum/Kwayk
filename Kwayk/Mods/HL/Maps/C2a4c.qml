import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Residue Processing"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a4c/maps/lightmap.png")
    }

    Assets.C2a4c_map {
        id: map
    }

    Assets.C2a4c_map_hull0 {
        id: hull
    }

    Assets.C2a4c_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a4c/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#070d06"
        fogDensity: 0.28
    }

    Player {
        id: player
        position: Qt.vector3d(8, -6.88, 6.4)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    InfoLandmark {
        targetname: "lm1"
        position: Qt.vector3d(8.16, -4.32, 16.64)
    }

    ChangeLevelTrigger {
        body: map.model_1
        nextMap: "c2a4b"
        landmark: "lm1"
    }

    Train {
        body: map.model_2
        target: "piston5a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        dmg: 2000
        mins: Qt.vector3d(-8.16, -8.32, 1.52)
        maxs: Qt.vector3d(-7.2, -6.8, 2.32)
    }

    Train {
        body: map.model_3
        target: "piston7a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        dmg: 2000
        mins: Qt.vector3d(-8.16, -8.32, -1.68)
        maxs: Qt.vector3d(-7.2, -6.8, -0.88)
    }

    Train {
        body: map.model_4
        target: "piston1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        dmg: 2000
        mins: Qt.vector3d(-1.12, -8.16, 5.28)
        maxs: Qt.vector3d(-0.64, -7.68, 7.68)
    }

    Train {
        body: map.model_5
        target: "piston2a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        dmg: 2000
        mins: Qt.vector3d(-2.88, -8.16, 5.12)
        maxs: Qt.vector3d(-2.4, -7.68, 7.52)
    }

    Train {
        body: map.model_6
        target: "piston3a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        dmg: 2000
        mins: Qt.vector3d(-4.64, -8.16, 5.28)
        maxs: Qt.vector3d(-4.16, -7.68, 7.68)
    }

    PathCorner {
        targetname: "piston1a"
        target: "piston1b"
        position: Qt.vector3d(-0.88, -7.92, 5.92)
        speed: 1.5
    }

    PathCorner {
        targetname: "piston1b"
        target: "piston1a"
        position: Qt.vector3d(-0.88, -7.92, 8.16)
        speed: 4
    }

    PathCorner {
        targetname: "piston2b"
        target: "piston2a"
        position: Qt.vector3d(-2.64, -7.92, 4.64)
        speed: 3.8
    }

    PathCorner {
        targetname: "piston2a"
        target: "piston2b"
        position: Qt.vector3d(-2.64, -7.92, 6.88)
        speed: 1.5
    }

    PathCorner {
        targetname: "piston3a"
        target: "piston3b"
        position: Qt.vector3d(-4.4, -7.92, 5.92)
        speed: 1.5
    }

    PathCorner {
        targetname: "piston3b"
        target: "piston3a"
        position: Qt.vector3d(-4.4, -7.92, 8.16)
        speed: 4.2
    }

    PathCorner {
        targetname: "piston5b"
        target: "piston5a"
        position: Qt.vector3d(-7.68, -6.24, 1.92)
        speed: 7
    }

    PathCorner {
        targetname: "piston5a"
        target: "piston5c"
        position: Qt.vector3d(-7.68, -7.52, 1.92)
        speed: 1
    }

    PathCorner {
        targetname: "piston7b"
        target: "piston7a"
        position: Qt.vector3d(-7.68, -6.24, -1.28)
        speed: 7
    }

    PathCorner {
        targetname: "piston7a"
        target: "piston7b"
        position: Qt.vector3d(-7.68, -7.52, -1.28)
        wait: 0.5
        speed: 1
    }

    Conveyor {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.9
    }

    Conveyor {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.9
    }

    Conveyor {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.7
    }

    Conveyor {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.9
    }

    Conveyor {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.9
    }

    Conveyor {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.9
    }

    Conveyor {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.9
    }

    Conveyor {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.9
    }

    Conveyor {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.7
    }

    Conveyor {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.9
    }

    Conveyor {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.7
    }

    Conveyor {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.7
    }

    Conveyor {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.7
    }

    Conveyor {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.7
    }

    Conveyor {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.7
    }

    Conveyor {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.7
    }

    Conveyor {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.5
    }

    Conveyor {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.5
    }

    Conveyor {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.5
    }

    Conveyor {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.7
    }

    Conveyor {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.7
    }

    Conveyor {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.7
    }

    Rotating {
        body: map.model_29
        position: Qt.vector3d(8.56, -11.44, -12.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 100
        fanfriction: 20
        volume: 10
        spawnflags: 41
    }

    Rotating {
        body: map.model_30
        position: Qt.vector3d(11.28, -11.44, -10.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 100
        fanfriction: 20
        volume: 10
        spawnflags: 9
    }

    Rotating {
        body: map.model_31
        position: Qt.vector3d(11.28, -11.44, -16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 100
        fanfriction: 20
        volume: 10
        spawnflags: 9
    }

    Conveyor {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.9
    }

    Conveyor {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.7
    }

    Conveyor {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.7
    }

    Conveyor {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.7
    }

    Conveyor {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.9
    }

    Conveyor {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.9
    }

    Train {
        body: map.model_38
        target: "chomper1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        dmg: 500
        movesnd: 1
        stopsnd: 3
        mins: Qt.vector3d(14.72, -13.76, -2.88)
        maxs: Qt.vector3d(15.84, -13.12, -0.96)
    }

    Train {
        body: map.model_39
        target: "chomper2a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        dmg: 500
        stopsnd: 3
        mins: Qt.vector3d(15.52, -13.76, -2.88)
        maxs: Qt.vector3d(16.64, -13.12, -0.96)
    }

    PathCorner {
        targetname: "chomper2a"
        target: "chomper2b"
        position: Qt.vector3d(16.08, -13.44, -1.92)
        speed: 0.4
    }

    PathCorner {
        targetname: "chomper2b"
        target: "chomper2a"
        position: Qt.vector3d(17.04, -13.44, -1.92)
        speed: 4
    }

    PathCorner {
        targetname: "chomper1a"
        target: "chomper1b"
        position: Qt.vector3d(15.28, -13.44, -1.92)
        speed: 0.4
    }

    PathCorner {
        targetname: "chomper1b"
        target: "chomper1a"
        position: Qt.vector3d(14.32, -13.44, -1.92)
        speed: 4
    }

    Conveyor {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.9
    }

    Ladder {
        brush: map.model_41
        mins: Qt.vector3d(23.3, -16.64, -2.04)
        maxs: Qt.vector3d(23.32, -13.76, -1.8)
    }

    Conveyor {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.9
    }

    Conveyor {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.9
    }

    Conveyor {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.9
    }

    Ladder {
        brush: map.model_45
        mins: Qt.vector3d(9.86, -10.08, 7.24)
        maxs: Qt.vector3d(9.88, -8.32, 7.48)
    }

    Train {
        body: map.model_46
        target: "piston6a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        dmg: 2000
        mins: Qt.vector3d(-8.16, -8.32, -4.88)
        maxs: Qt.vector3d(-7.2, -6.8, -4.08)
    }

    PathCorner {
        targetname: "piston6b"
        target: "piston6a"
        position: Qt.vector3d(-7.68, -6.24, -4.48)
        speed: 7
    }

    PathCorner {
        targetname: "piston6a"
        target: "piston6c"
        position: Qt.vector3d(-7.68, -7.52, -4.48)
        speed: 1
    }

    PathCorner {
        targetname: "piston5c"
        target: "piston5d"
        position: Qt.vector3d(-7.68, -6.96, 1.92)
        speed: 3
    }

    PathCorner {
        targetname: "piston5d"
        target: "piston5b"
        position: Qt.vector3d(-7.68, -7.52, 1.92)
        speed: 1
    }

    PathCorner {
        targetname: "piston6c"
        target: "piston6d"
        position: Qt.vector3d(-7.68, -6.96, -4.48)
        speed: 3
    }

    PathCorner {
        targetname: "piston6d"
        target: "piston6e"
        position: Qt.vector3d(-7.68, -7.52, -4.48)
        speed: 1
    }

    PathCorner {
        targetname: "piston6e"
        target: "piston6f"
        position: Qt.vector3d(-7.68, -6.96, -4.48)
        speed: 3
    }

    PathCorner {
        targetname: "piston6f"
        target: "piston6b"
        position: Qt.vector3d(-7.68, -7.52, -4.48)
        speed: 1
    }

    Conveyor {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.9
    }

    Conveyor {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 3.2
    }

    Conveyor {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.9
    }

    Conveyor {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.9
    }

    Conveyor {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.9
    }

    Conveyor {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.9
    }

    Wall {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_54
        nextMap: "c2a4d"
        landmark: "lm2"
    }

    InfoLandmark {
        targetname: "lm2"
        position: Qt.vector3d(26.4, -13.28, 0.48)
    }

    Conveyor {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.9
    }

    EnvSound {
        position: Qt.vector3d(8.32, -3.84, 16.8)
        radius: 3.2
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(8.32, -6.08, 7.68)
        radius: 2.56
        roomtype: 11
    }

    EnvSound {
        position: Qt.vector3d(-7.68, -7.2, -7.2)
        radius: 1.28
        roomtype: 11
    }

    EnvSound {
        position: Qt.vector3d(-7.68, -7.2, -8)
        radius: 2.56
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-4.16, -8.48, -11.2)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(0.8, -8.48, -11.2)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-1.92, -10.88, -8.64)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-1.92, -10.88, -6.4)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(2.56, -14.08, -8.96)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(2.88, -14.08, -5.28)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(1.92, -14.08, -13.76)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(0.48, -14.08, -15.36)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(8, -14.08, -15.36)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(9.28, -11.04, -17.92)
        radius: 1.28
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(9.92, -11.04, -8.16)
        radius: 3.2
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(2.88, -9.76, -13.6)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(4.8, -10.08, -18.4)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(0.64, -10.88, -19.2)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(0.64, -10.88, -20.8)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-1.92, -8.48, -22.64)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(5.6, -11.04, -20.8)
        radius: 2.56
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-8.16, -8.96, -10.4)
        radius: 2.56
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-5.2, -13.6, -12.8)
        radius: 2.56
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-5.76, -14.4, -16.32)
        radius: 1.28
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-9.28, -9.12, -9.44)
        radius: 1.28
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(2.56, -14.08, -8.32)
        radius: 1.28
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(2.56, -14.08, -5.92)
        radius: 1.28
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(1.92, -14.08, -15.36)
        radius: 1.28
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(7.2, -14.08, -15.36)
        radius: 1.28
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(2.88, -10.4, -8)
        radius: 0.64
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(2.88, -10.4, -6.24)
        radius: 0.64
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(2.88, -10.4, -14.56)
        radius: 0.64
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(4.8, -10.72, -17.44)
        radius: 0.64
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(-3.2, -11.52, -19.2)
        radius: 0.64
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(-3.2, -11.52, -20.8)
        radius: 0.64
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(6.56, -11.52, -19.2)
        radius: 0.64
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(6.56, -11.52, -20.8)
        radius: 0.64
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(9.12, -11.52, -19.36)
        radius: 0.64
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(10.72, -11.52, -20.16)
        radius: 0.64
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(-0.96, -11.36, -19.2)
        radius: 0.72
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(-0.96, -11.36, -20.8)
        radius: 0.72
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(-1.92, -10.88, -10.24)
        radius: 1.28
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(-2.08, -10.88, -5.12)
        radius: 1.28
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(-0.32, -10.88, -3.52)
        radius: 1.28
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(-1.92, -9.12, -21.44)
        radius: 0.64
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(9.12, -11.52, -6.56)
        radius: 0.64
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(10.72, -11.52, -5.92)
        radius: 0.64
        roomtype: 6
    }

    EnvSound {
        position: Qt.vector3d(14.72, -10.72, -1.92)
        radius: 2.56
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(24.48, -13.28, -1.92)
        radius: 2.56
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(18.08, -15.36, -1.92)
        radius: 2.56
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(26.08, -13.28, 0.48)
        radius: 2.56
        roomtype: 5
    }

    AmbientGeneric {
        position: Qt.vector3d(4, -6.88, 6.4)
        message: "ambience/boomer.wav"
        looped: true
        health: 5
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.92, -7.2, 6.24)
        message: "ambience/hammer.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(10.72, -11.36, -16)
        message: "ambience/industrial2.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(9.12, -11.36, -12.8)
        message: "ambience/industrial2.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(10.72, -11.36, -10.24)
        message: "ambience/industrial2.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    Wall {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    EnvSound {
        position: Qt.vector3d(2.88, -9.92, -5.28)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(0.8, -10.88, -3.52)
        radius: 1.28
        roomtype: 19
    }

    Wall {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    RotatingDoor {
        body: map.model_60
        targetname: "rollerdoor"
        position: Qt.vector3d(7.56, -14.72, -15.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 100
        speed: 100
        wait: -1
        movesnd: 9
        lockedSound: 12
    }

    OnceTrigger {
        body: map.model_61
        target: "rollerdoor"
    }

    Wall {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_63
        mins: Qt.vector3d(9.8, -15.2, -17.8)
        maxs: Qt.vector3d(10.04, -12.16, -17.76)
    }

    GibShooter {
        targetname: "gib1"
        position: Qt.vector3d(4.16, -5.6, 6.4)
        movedir: Qt.vector3d(0, -1, 0)
        delay: 0.4
        spawnflags: 9
        count: 10
        speed: 0.1
        variance: 0.35
    }

    OnceTrigger {
        body: map.model_64
        target: "gib1"
    }

    GibShooter {
        targetname: "gib2"
        position: Qt.vector3d(4.8, -8.96, -28)
        movedir: Qt.vector3d(0, -1, 0)
        delay: 1
        spawnflags: 9
        count: 15
        speed: 0.1
        variance: 0.35
    }

    GibShooter {
        targetname: "gib3"
        position: Qt.vector3d(-6.4, -8.48, -24.48)
        movedir: Qt.vector3d(0, -1, 0)
        delay: 0.5
        spawnflags: 9
        count: 10
        speed: 0.1
        variance: 0.35
    }

    MultipleTrigger {
        body: map.model_65
        target: "gib2"
        wait: 10
    }

    MultipleTrigger {
        body: map.model_66
        target: "gib4"
        wait: 10
    }

    GibShooter {
        targetname: "gib4"
        position: Qt.vector3d(8, -10.24, -19.2)
        movedir: Qt.vector3d(0, -1, 0)
        delay: 1
        spawnflags: 9
        count: 10
        speed: 0.1
        variance: 0.35
    }

    MultipleTrigger {
        body: map.model_67
        target: "gib3"
        wait: 4
    }

    GibShooter {
        targetname: "gib5"
        position: Qt.vector3d(10.72, -10.24, -21.44)
        movedir: Qt.vector3d(0, -1, 0)
        delay: 0.8
        spawnflags: 9
        count: 20
        speed: 0.1
        variance: 0.45
    }

    OnceTrigger {
        body: map.model_68
        target: "gib5"
    }

    GibShooter {
        targetname: "gib6"
        position: Qt.vector3d(6.4, -10.24, -3.52)
        movedir: Qt.vector3d(0, -1, 0)
        delay: 1
        spawnflags: 9
        count: 5
        speed: 0.1
        variance: 0.35
    }

    MultipleTrigger {
        body: map.model_69
        target: "gib5"
        wait: 10
    }

    GibShooter {
        targetname: "endgib1"
        position: Qt.vector3d(10.56, -7.36, -1.92)
        movedir: Qt.vector3d(1, 0, 0)
        delay: 1
        spawnflags: 1
        count: 3
        speed: 0.2
        variance: 0.15
    }

    GibShooter {
        targetname: "endgib1"
        position: Qt.vector3d(10.56, -8.8, -1.92)
        movedir: Qt.vector3d(1, 0, 0)
        delay: 1
        spawnflags: 1
        count: 3
        speed: 0.2
        variance: 0.15
    }

    OnceTrigger {
        body: map.model_70
        target: "endgib1"
    }

    OnceTrigger {
        body: map.model_71
        target: "endgib1"
    }

    Wall {
        body: map.model_72
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Sprite {
        position: Qt.vector3d(-8.4, -9.08, -9.04)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-8.4, -9.08, -9.84)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-4.88, -11.8, -14.4)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-6.8, -11.8, -17.8)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-4.88, -14.36, -15.28)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-5.84, -14.36, -17.04)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-9.04, -14.36, -16.64)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-9.36, -14.36, -16.64)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-10.48, -14.36, -14.64)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-10.48, -14.36, -12.72)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-11.6, -14.36, -11.44)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-10.16, -14.36, -11.44)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-9.04, -14.36, -9.04)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-12, -13.72, -9.68)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-12.56, -13.08, -6.72)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-9.6, -12.44, -6.16)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-9.04, -11.8, -9.12)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-11.2, -12.28, -7.92)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-10.4, -11, -7.92)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-10.4, -13.56, -7.92)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-1.92, -14.2, -6.48)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(1.36, -14.2, -11.2)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(5.44, -11.8, -8.88)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(5.44, -11.8, -13.84)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(1.92, -14.28, -14.16)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(0.88, -14.28, -15.36)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(3.76, -14.28, -15.76)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(5.68, -14.28, -14.96)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(7.44, -14.28, -15.36)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-2.16, -14.28, -16.72)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-4.56, -14.28, -15.44)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(5.84, -11.64, -22.4)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(5.12, -11.64, -25.84)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(0.38, -11.64, -27.2)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(2.56, -14.28, -8.55)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(2.56, -14.28, -5.68)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-5.2, -13.88, -13.04)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Sprite {
        position: Qt.vector3d(-1.92, -14.2, -23.28)
        source: "sprites/flare1.png"
        framerate: 10
        rendermode: 3
        renderamt: 150
        rendercolor: "#f07800"
    }

    Wall {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Sprite {
        targetname: "fire3"
        position: Qt.vector3d(-3.36, -12.16, -11.84)
        source: "sprites/explode1.png"
        frameCount: 9
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "fire2"
        position: Qt.vector3d(-3.36, -12.16, -11.2)
        source: "sprites/explode1.png"
        frameCount: 9
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "fire1"
        position: Qt.vector3d(-3.36, -12.16, -10.4)
        source: "sprites/explode1.png"
        frameCount: 9
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "fire6"
        position: Qt.vector3d(-0.48, -12.16, -11.84)
        source: "sprites/explode1.png"
        frameCount: 9
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "fire5"
        position: Qt.vector3d(-0.48, -12.16, -11.2)
        source: "sprites/explode1.png"
        frameCount: 9
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "fire4"
        position: Qt.vector3d(-0.48, -12.16, -10.4)
        source: "sprites/explode1.png"
        frameCount: 9
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    MultiManager {
        targetname: "fire_mm"
        position: Qt.vector3d(-1.84, -11.84, -11.2)
        targets: [{ name: "furnace1refire", delay: 3 }, { name: "fire6", delay: 1.5 }, { name: "fire5", delay: 1 }, { name: "fire4", delay: 0.5 }, { name: "fire3", delay: 1 }, { name: "fire2", delay: 0.5 }, { name: "fire1", delay: 0 }]
    }

    MultiManager {
        targetname: "furnace1refire"
        position: Qt.vector3d(-2.16, -11.84, -11.2)
        targets: [{ name: "fire_mm", delay: 0 }]
    }

    AutoTrigger {
        target: "autotrig"
        position: Qt.vector3d(2.32, -10.48, -20.16)
        triggerstate: 1
    }

    Wall {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    EnvSound {
        position: Qt.vector3d(1.04, -14.4, -3.52)
        radius: 1.28
        roomtype: 19
    }

    Sprite {
        targetname: "firepuffs1"
        position: Qt.vector3d(-0.16, -7.28, -3.36)
        source: "sprites/blast.png"
        frameCount: 13
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    MultiManager {
        targetname: "firea_mm"
        position: Qt.vector3d(0.32, -7.36, -3.68)
        targets: [{ name: "firepuffs2", delay: 0.5 }, { name: "firepuffs_relay", delay: 2 }, { name: "firepuffs1", delay: 0 }]
    }

    MultiManager {
        targetname: "firepuffs_relay"
        position: Qt.vector3d(0.32, -7.36, -3.36)
        targets: [{ name: "firea_mm", delay: 0 }]
    }

    Sprite {
        targetname: "firepuffs2"
        position: Qt.vector3d(-0.16, -7.28, -3.68)
        source: "sprites/blast.png"
        frameCount: 13
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    MultiManager {
        targetname: "firepuffsb_relay"
        position: Qt.vector3d(-0.08, -8.96, -19.92)
        targets: [{ name: "fireb_mm", delay: 0 }]
    }

    MultiManager {
        targetname: "fireb_mm"
        position: Qt.vector3d(-0.08, -8.96, -20.24)
        targets: [{ name: "firepuffsb2", delay: 0.5 }, { name: "firepuffsb_relay", delay: 2 }, { name: "firepuffsb1", delay: 0 }]
    }

    Sprite {
        targetname: "firepuffsb1"
        position: Qt.vector3d(-0.56, -8.56, -19.36)
        source: "sprites/blast.png"
        frameCount: 13
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "firepuffsb2"
        position: Qt.vector3d(-0.56, -8.56, -20.64)
        source: "sprites/blast.png"
        frameCount: 13
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    MultiManager {
        targetname: "autotrig"
        position: Qt.vector3d(2, -10.48, -20.16)
        targets: [{ name: "fire_mm", delay: 0 }, { name: "fireb_mm", delay: 0 }, { name: "firea_mm", delay: 0 }]
    }

    HealthCharger {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-12.64, -15.04, -10.88)
        maxs: Qt.vector3d(-12.56, -14.56, -10.56)
    }

    AmbientGeneric {
        targetname: "fire1"
        position: Qt.vector3d(-3.52, -12.16, -10.4)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "fire2"
        position: Qt.vector3d(-3.52, -12.16, -11.2)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "fire3"
        position: Qt.vector3d(-3.52, -12.16, -11.84)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "fire6"
        position: Qt.vector3d(-0.32, -12.16, -11.84)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "fire5"
        position: Qt.vector3d(-0.32, -12.16, -11.2)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "fire4"
        position: Qt.vector3d(-0.32, -12.16, -10.4)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "firepuffs1"
        position: Qt.vector3d(0, -7.28, -3.36)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "firepuffs2"
        position: Qt.vector3d(0, -7.28, -3.68)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "firepuffsb1"
        position: Qt.vector3d(-0.32, -8.56, -19.36)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "firepuffsb2"
        position: Qt.vector3d(-0.32, -8.56, -20.64)
        message: "ambience/flameburst1.wav"
        soundLength: 2
        health: 10
        spawnflags: 56
    }

    PushTrigger {
        brush: map.model_77
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.9
        mins: Qt.vector3d(-7.52, -8.32, 5.76)
        maxs: Qt.vector3d(-6.88, -8.16, 7.04)
    }

    PushTrigger {
        brush: map.model_78
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.9
        mins: Qt.vector3d(-10.88, -9.6, -11.6)
        maxs: Qt.vector3d(-10.24, -9.44, -11.36)
    }

    PushTrigger {
        brush: map.model_79
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.9
        mins: Qt.vector3d(-10.4, -12, -19.52)
        maxs: Qt.vector3d(-10.08, -11.84, -18.88)
    }

    PushTrigger {
        brush: map.model_80
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.7
        mins: Qt.vector3d(3.04, -10.88, -15.36)
        maxs: Qt.vector3d(3.36, -10.72, -14.72)
    }

    PushTrigger {
        brush: map.model_81
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.7
        mins: Qt.vector3d(4.48, -10.88, -15.52)
        maxs: Qt.vector3d(5.12, -10.72, -15.2)
    }

    PushTrigger {
        brush: map.model_82
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.9
        mins: Qt.vector3d(-1.76, -12, -3.84)
        maxs: Qt.vector3d(-1.44, -11.84, -3.2)
    }

    PushTrigger {
        brush: map.model_83
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.7
        mins: Qt.vector3d(8.8, -10.56, -2.4)
        maxs: Qt.vector3d(9.44, -10.4, -1.92)
    }

    PushTrigger {
        brush: map.model_84
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.7
        mins: Qt.vector3d(10.4, -12, -2.4)
        maxs: Qt.vector3d(11.04, -11.84, -1.92)
    }

    PushTrigger {
        brush: map.model_85
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.9
        mins: Qt.vector3d(7.84, -4.48, 16.16)
        maxs: Qt.vector3d(8.64, -4.32, 17.12)
    }

    Headcrab {
        targetname: "crab4a"
        position: Qt.vector3d(1.92, -15.2, -15.36)
        eulerRotation: Qt.vector3d(0, -173, 0)
        spawnflags: 1
    }

    Headcrab {
        target: "crab5a"
        position: Qt.vector3d(4.32, -15.2, -15.36)
        eulerRotation: Qt.vector3d(0, 87, 0)
        spawnflags: 1
    }

    Headcrab {
        position: Qt.vector3d(6.24, -15.2, -15.36)
        eulerRotation: Qt.vector3d(0, 81, 0)
    }

    PathCorner {
        targetname: "crab1a"
        target: "crab1b"
        position: Qt.vector3d(-5.76, -15.2, -10.72)
    }

    PathCorner {
        targetname: "crab1b"
        target: "crab1a"
        position: Qt.vector3d(-3.04, -15.2, -7.36)
    }

    PathCorner {
        targetname: "crab2a"
        target: "crab2b"
        position: Qt.vector3d(-3.04, -15.2, -8.32)
    }

    PathCorner {
        targetname: "crab2b"
        target: "crab2a"
        position: Qt.vector3d(1.44, -15.2, -6.72)
    }

    PathCorner {
        targetname: "crab3a"
        target: "crab3b"
        position: Qt.vector3d(1.92, -15.2, -11.04)
    }

    PathCorner {
        targetname: "crab3b"
        target: "crab3a"
        position: Qt.vector3d(1.76, -15.2, -15.2)
    }

    PathCorner {
        targetname: "crab4a"
        target: "crab4b"
        position: Qt.vector3d(1.6, -15.2, -16.96)
    }

    PathCorner {
        targetname: "crab4b"
        target: "crab4a"
        position: Qt.vector3d(2.24, -15.2, -21.6)
    }

    PathCorner {
        targetname: "crab5a"
        target: "crab5b"
        position: Qt.vector3d(3.36, -15.2, -21.6)
    }

    PathCorner {
        targetname: "crab5b"
        target: "crab5a"
        position: Qt.vector3d(0.8, -15.2, -25.28)
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.6, -12, -11.2)
        message: "ambience/burning1.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    InfoDecal {
        position: Qt.vector3d(17.12, -12.72, -2.19)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.16, -12.81, -0.67)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(14.65, -12.68, -0.4)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(14.28, -12.74, -2.61)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(14.19, -12.7, -1.02)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(15.3, -12.65, -3.5)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(14.36, -12.78, -3.04)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(15.57, -12.53, -3.75)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(17.02, -12.77, -3)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.33, -12.71, -3.38)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(15.26, -13.12, -2.27)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(17.28, -12.64, -1.22)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.23, -11.74, 0.48)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(14.53, -11.82, 0.48)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(13.28, -11.66, -0.8)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(13.76, -12.12, -3.96)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(14.84, -12.54, -3.72)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(14.71, -12.95, -2.56)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(17.3, -12.63, -2.11)
        source: "decals/_bloodhand2.png"
    }

    Trigger {
        body: map.model_86
    }

    MonsterMaker {
        targetname: "endgib1"
        position: Qt.vector3d(12.64, -7.44, -1.92)
        eulerRotation: Qt.vector3d(0, -90, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 5
        maxLiveChildren: 5
        delay: 5
    }

    AmbientGeneric {
        position: Qt.vector3d(-5.92, -8.8, -5.76)
        message: "ambience/industrial2.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(2.56, -8.8, -13.44)
        message: "ambience/industrial2.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-2.72, -8.8, -24.16)
        message: "ambience/industrial2.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    RotatingDoor {
        body: map.model_87
        targetname: "ledge_door"
        position: Qt.vector3d(-8.52, -9.76, -10.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 100
        speed: 200
        wait: -1
        movesnd: 9
        lockedSound: 12
    }

    OnceTrigger {
        body: map.model_88
        target: "ledge_door"
    }

    HurtTrigger {
        body: map.model_89
        dmg: 30
        damagetype: 1048576
    }

    Wall {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_91
        mins: Qt.vector3d(21.16, -19.68, -3.8)
        maxs: Qt.vector3d(21.4, -16.8, -3.78)
    }

    AmbientGeneric {
        targetname: "endgib1"
        position: Qt.vector3d(11.04, -7.36, -1.92)
        message: "debris/flesh2.wav"
        soundLength: 0.8
        health: 10
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.92, -12.48, -7.52)
        message: "ambience/squitch.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(1.28, -12.48, -20)
        message: "ambience/squitch.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    TripmineMine {
        position: Qt.vector3d(6.64, -11.76, -20.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HurtTrigger {
        body: map.model_92
        dmg: 500
        spawnflags: 8
    }

    Trigger {
        body: map.model_93
    }

    Barnacle {
        position: Qt.vector3d(20.16, -7.04, -3.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(21.12, -7.04, -2.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(20.32, -7.04, -0.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(22.08, -7.04, -2.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(21.28, -7.04, -0.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(21.76, -7.04, -1.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HurtTrigger {
        body: map.model_94
        dmg: 10
        damagetype: 8
    }

    Trigger {
        body: map.model_95
    }

    Trigger {
        body: map.model_96
    }

    PushTrigger {
        brush: map.model_97
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.9
        mins: Qt.vector3d(8.72, -12, -21.12)
        maxs: Qt.vector3d(8.96, -11.84, -20.48)
    }

    Bullsquid {
        position: Qt.vector3d(-9.6, -15.2, -8)
        eulerRotation: Qt.vector3d(0, -9, 0)
        spawnflags: 3
    }

    AmbientGeneric {
        position: Qt.vector3d(15.68, -13.44, -1.92)
        message: "ambience/industrial2.wav"
        looped: true
        health: 10
        spawnflags: 4
    }

    Trigger {
        body: map.model_98
    }

    TripmineMine {
        position: Qt.vector3d(8.72, -11.76, -18.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }
}
