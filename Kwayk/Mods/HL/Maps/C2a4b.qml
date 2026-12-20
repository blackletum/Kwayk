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
        value: Qt.resolvedUrl("../Assets/maps/c2a4b/maps/lightmap.png")
    }

    Assets.C2a4b_map {
        id: map
    }

    Assets.C2a4b_map_hull0 {
        id: hull
    }

    Assets.C2a4b_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a4b/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(0.32, -1.6, -6.88)
        eulerRotation: Qt.vector3d(0, -177, 0)
    }

    Water {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-1.6, -8, 4.48)
        maxs: Qt.vector3d(2.4, -6.88, 8.96)
    }

    Water {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-0.56, -7.92, 8.96)
        maxs: Qt.vector3d(1.2, -6.88, 10.88)
    }

    Rotating {
        body: map.model_3
        position: Qt.vector3d(0.32, -7.04, 10.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 400
        fanfriction: 20
        message: "ambience/industrial2.wav"
        looped: true
        volume: 10
        spawnflags: 5
    }

    PushTrigger {
        brush: map.model_4
        movedir: Qt.vector3d(0, 0, -1)
        speed: 2.8
        mins: Qt.vector3d(-0.64, -7.68, 4.48)
        maxs: Qt.vector3d(1.28, -7.04, 7.92)
    }

    PushTrigger {
        brush: map.model_5
        movedir: Qt.vector3d(0, 0, -1)
        speed: 2.8
        mins: Qt.vector3d(-0.64, -8.96, 0)
        maxs: Qt.vector3d(1.28, -7.04, 4.48)
    }

    Rotating {
        body: map.model_6
        position: Qt.vector3d(0.4, -8.8, -3.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 100
        fanfriction: 20
        message: "ambience/industrial2.wav"
        looped: true
        volume: 10
        spawnflags: 43
    }

    PushTrigger {
        brush: map.model_7
        movedir: Qt.vector3d(0, 0, -1)
        speed: 2.8
        mins: Qt.vector3d(-0.8, -8.96, -3.2)
        maxs: Qt.vector3d(1.6, -8.32, 0)
    }

    Water {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-0.96, -9.28, 0.16)
        maxs: Qt.vector3d(1.6, -6.88, 4.48)
    }

    Rotating {
        body: map.model_9
        position: Qt.vector3d(0.4, -8.8, -4.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 100
        fanfriction: 20
        message: "ambience/industrial2.wav"
        looped: true
        volume: 10
        spawnflags: 43
    }

    ChangeLevelTrigger {
        body: map.model_10
        nextMap: "c2a4a"
        landmark: "lm2"
    }

    InfoLandmark {
        targetname: "lm2"
        position: Qt.vector3d(-1.44, -1.6, -10.24)
    }

    Rotating {
        body: map.model_11
        position: Qt.vector3d(-2.72, -9.36, -10.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 50
        fanfriction: 20
        message: "ambience/industrial2.wav"
        looped: true
        volume: 10
        spawnflags: 1
    }

    Bubbles {
        body: map.model_12
        density: 4
        frequency: 4
        mins: Qt.vector3d(0.48, -10.4, -9.28)
        maxs: Qt.vector3d(1.28, -8.16, -9.12)
    }

    Bubbles {
        body: map.model_13
        density: 4
        frequency: 4
        mins: Qt.vector3d(0.48, -10.4, -10.4)
        maxs: Qt.vector3d(1.28, -8.16, -10.24)
    }

    Bubbles {
        body: map.model_14
        density: 6
        frequency: 2
        mins: Qt.vector3d(-0.48, -10.4, -10.4)
        maxs: Qt.vector3d(0.32, -8.16, -10.24)
    }

    Bubbles {
        body: map.model_15
        density: 6
        frequency: 2
        mins: Qt.vector3d(-0.48, -10.4, -9.28)
        maxs: Qt.vector3d(0.32, -8.16, -9.12)
    }

    Rotating {
        body: map.model_16
        position: Qt.vector3d(-5.16, -8.76, -1.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 200
        fanfriction: 20
        message: "ambience/industrial2.wav"
        looped: true
        volume: 10
        spawnflags: 41
    }

    Rotating {
        body: map.model_17
        position: Qt.vector3d(-5.12, -9.92, 3.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 700
        fanfriction: 20
        sounds: 4
        message: "ambience/industrial2.wav"
        looped: true
        volume: 10
        spawnflags: 5
    }

    RotatingDoor {
        body: map.model_18
        targetname: "frontdoor2"
        position: Qt.vector3d(-2.4, -6.16, 4.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: -1
        dmg: 20
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        unlockedSound: 13
        spawnflags: 18
    }

    Train {
        body: map.model_19
        targetname: "pistons"
        target: "piston1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        dmg: 1000
        movesnd: 1
        stopsnd: 1
        mins: Qt.vector3d(11.52, -7.36, 7.52)
        maxs: Qt.vector3d(12.16, -6.08, 8.16)
    }

    Train {
        body: map.model_20
        targetname: "pistons"
        target: "piston2a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        dmg: 1000
        mins: Qt.vector3d(12.8, -7.36, 7.52)
        maxs: Qt.vector3d(13.44, -6.08, 8.16)
    }

    Train {
        body: map.model_21
        targetname: "pistons"
        target: "piston3a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        dmg: 1000
        mins: Qt.vector3d(11.52, -7.36, 6.24)
        maxs: Qt.vector3d(12.16, -6.08, 6.88)
    }

    Train {
        body: map.model_22
        targetname: "pistons"
        target: "piston4a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        dmg: 1000
        mins: Qt.vector3d(12.8, -7.36, 6.24)
        maxs: Qt.vector3d(13.44, -6.08, 6.88)
    }

    Train {
        body: map.model_23
        targetname: "pistons"
        target: "piston5a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        dmg: 1000
        movesnd: 1
        stopsnd: 1
        mins: Qt.vector3d(11.52, -7.36, 4.96)
        maxs: Qt.vector3d(12.16, -6.08, 5.6)
    }

    Train {
        body: map.model_24
        targetname: "pistons"
        target: "piston6a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        dmg: 1000
        mins: Qt.vector3d(12.8, -7.36, 4.96)
        maxs: Qt.vector3d(13.44, -6.08, 5.6)
    }

    PathCorner {
        targetname: "piston1a"
        target: "piston1b"
        position: Qt.vector3d(11.84, -5.84, 7.84)
        speed: 3.5
    }

    PathCorner {
        targetname: "piston1b"
        target: "piston1a"
        position: Qt.vector3d(11.84, -6.72, 7.84)
        speed: 1.7
    }

    PathCorner {
        targetname: "piston2b"
        target: "piston2a"
        position: Qt.vector3d(13.12, -6.72, 7.84)
        speed: 1.5
    }

    PathCorner {
        targetname: "piston2a"
        target: "piston2b"
        position: Qt.vector3d(13.12, -5.84, 7.84)
        speed: 3.7
    }

    PathCorner {
        targetname: "piston3a"
        target: "piston3b"
        position: Qt.vector3d(11.84, -5.84, 6.56)
        speed: 3.8
    }

    PathCorner {
        targetname: "piston3b"
        target: "piston3a"
        position: Qt.vector3d(11.84, -6.72, 6.56)
        speed: 1.6
    }

    PathCorner {
        targetname: "piston4b"
        target: "piston4a"
        position: Qt.vector3d(13.12, -6.72, 6.56)
        speed: 1.9
    }

    PathCorner {
        targetname: "piston4a"
        target: "piston4b"
        position: Qt.vector3d(13.12, -5.84, 6.56)
        speed: 3.6
    }

    PathCorner {
        targetname: "piston5b"
        target: "piston5a"
        position: Qt.vector3d(11.84, -6.72, 5.28)
        speed: 1.8
    }

    PathCorner {
        targetname: "piston5a"
        target: "piston5b"
        position: Qt.vector3d(11.84, -5.84, 5.28)
        speed: 3.7
    }

    PathCorner {
        targetname: "piston6a"
        target: "piston6b"
        position: Qt.vector3d(13.12, -5.84, 5.28)
        speed: 3.9
    }

    PathCorner {
        targetname: "piston6b"
        target: "piston6a"
        position: Qt.vector3d(13.12, -6.72, 5.28)
        speed: 1.4
    }

    RotatingButton {
        body: map.model_25
        target: "rightconv"
        position: Qt.vector3d(15.32, -7.22, 9.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: 3
        sounds: 21
        spawnflags: 98
        mins: Qt.vector3d(-0.03, 0, -0.09)
        maxs: Qt.vector3d(0.03, 0.28, 0.09)
    }

    RotatingButton {
        body: map.model_26
        target: "middleconv"
        position: Qt.vector3d(15.32, -7.22, 9.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: 3
        sounds: 21
        spawnflags: 96
        mins: Qt.vector3d(-0.28, -0.03, -0.09)
        maxs: Qt.vector3d(0, 0.03, 0.09)
    }

    RotatingButton {
        body: map.model_27
        target: "leftconv"
        position: Qt.vector3d(15.32, -7.22, 10.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 60
        wait: 3
        sounds: 21
        spawnflags: 98
        mins: Qt.vector3d(-0.03, 0, -0.09)
        maxs: Qt.vector3d(0.03, 0.28, 0.09)
    }

    ChangeLevelTrigger {
        body: map.model_28
        nextMap: "c2a4c"
        landmark: "lm1"
    }

    InfoLandmark {
        targetname: "lm1"
        position: Qt.vector3d(26.08, -4.32, 6.4)
    }

    Conveyor {
        body: map.model_29
        targetname: "leftconv"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1.4
    }

    Conveyor {
        body: map.model_30
        targetname: "leftconv"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1.4
    }

    Conveyor {
        body: map.model_31
        targetname: "rightconv"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1.4
    }

    Conveyor {
        body: map.model_32
        targetname: "rightconv"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.4
    }

    Conveyor {
        body: map.model_33
        targetname: "middleconv"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 3.2
    }

    Conveyor {
        body: map.model_34
        targetname: "leftconv"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1.4
    }

    Conveyor {
        body: map.model_35
        targetname: "rightconv"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1.4
    }

    Conveyor {
        body: map.model_36
        targetname: "middleconv"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 3.2
    }

    Conveyor {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.4
    }

    Conveyor {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.4
    }

    Conveyor {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1.4
    }

    Conveyor {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1.4
    }

    Conveyor {
        body: map.model_41
        targetname: "middleconv"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 3.2
    }

    Conveyor {
        body: map.model_42
        targetname: "middleconv"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 3.2
    }

    Conveyor {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1.4
    }

    Conveyor {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1.4
    }

    Conveyor {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
    }

    Conveyor {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1.4
    }

    PushTrigger {
        brush: map.model_47
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1.5
        mins: Qt.vector3d(-0.8, -8.96, -8.64)
        maxs: Qt.vector3d(1.6, -8.32, -5.44)
    }

    PushTrigger {
        brush: map.model_48
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 2.5
        mins: Qt.vector3d(-3.68, -8.96, -14.56)
        maxs: Qt.vector3d(1.6, -8.32, -12.64)
    }

    PushTrigger {
        brush: map.model_49
        movedir: Qt.vector3d(-0.6691, 0, -0.7431)
        speed: 2
        mins: Qt.vector3d(-1.76, -8.96, -12.64)
        maxs: Qt.vector3d(1.6, -8.32, -11.68)
    }

    PushTrigger {
        brush: map.model_50
        movedir: Qt.vector3d(-0.7071, 0, 0.7071)
        speed: 2.5
        mins: Qt.vector3d(-6.88, -8.96, -14.56)
        maxs: Qt.vector3d(-3.68, -8.32, -11.52)
    }

    PushTrigger {
        brush: map.model_51
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2.5
        mins: Qt.vector3d(-7.68, -8.96, -11.52)
        maxs: Qt.vector3d(-4.8, -8.32, -9.6)
    }

    PushTrigger {
        brush: map.model_52
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2.5
        mins: Qt.vector3d(-7.68, -8.96, -9.6)
        maxs: Qt.vector3d(-3.68, -8.32, -8.48)
    }

    PushTrigger {
        brush: map.model_53
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.5
        mins: Qt.vector3d(-7.68, -10.08, -8.48)
        maxs: Qt.vector3d(-3.36, -8.32, 1.44)
    }

    PushTrigger {
        brush: map.model_54
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2
        mins: Qt.vector3d(-6.4, -8.96, 1.44)
        maxs: Qt.vector3d(-3.84, -8.16, 3.68)
    }

    PushTrigger {
        brush: map.model_55
        movedir: Qt.vector3d(0.7071, 0, 0.7071)
        speed: 2.5
        mins: Qt.vector3d(-6.4, -8.96, 3.68)
        maxs: Qt.vector3d(-5.76, -8.16, 4.32)
    }

    PushTrigger {
        brush: map.model_56
        movedir: Qt.vector3d(-0.7071, 0, 0.7071)
        speed: 1.2
        mins: Qt.vector3d(-4.48, -8.96, 3.68)
        maxs: Qt.vector3d(-3.84, -8.16, 4.32)
    }

    PushTrigger {
        brush: map.model_57
        movedir: Qt.vector3d(0.1908, 0, 0.9816)
        speed: 2.5
        mins: Qt.vector3d(-5.76, -10.24, 3.68)
        maxs: Qt.vector3d(-4.48, -8.16, 5.25)
    }

    PushTrigger {
        brush: map.model_58
        movedir: Qt.vector3d(0.3746, 0, 0.9272)
        speed: 4.5
        mins: Qt.vector3d(-5.76, -10.24, 4.99)
        maxs: Qt.vector3d(-4, -8.48, 6.4)
    }

    PushTrigger {
        brush: map.model_59
        movedir: Qt.vector3d(0.6293, 0, 0.7771)
        speed: 4.5
        mins: Qt.vector3d(-5.12, -10.24, 5.76)
        maxs: Qt.vector3d(-3.52, -8.48, 7.2)
    }

    PushTrigger {
        brush: map.model_60
        movedir: Qt.vector3d(1, 0, 0)
        speed: 4.5
        mins: Qt.vector3d(-3.68, -10.24, 5.92)
        maxs: Qt.vector3d(3.84, -8.48, 7.2)
    }

    PushTrigger {
        brush: map.model_61
        movedir: Qt.vector3d(1, 0, 0)
        speed: 4.5
        mins: Qt.vector3d(3.84, -9.44, 5.92)
        maxs: Qt.vector3d(5.44, -8.48, 7.2)
    }

    PushTrigger {
        brush: map.model_62
        movedir: Qt.vector3d(1, 0, 0)
        speed: 4.5
        mins: Qt.vector3d(3.84, -10.24, 5.92)
        maxs: Qt.vector3d(6.24, -9.44, 7.2)
    }

    Wall {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    RotatingDoor {
        body: map.model_65
        targetname: "frontdoor1"
        position: Qt.vector3d(3.2, -6.16, 4.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: -1
        dmg: 20
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        unlockedSound: 13
        spawnflags: 16
    }

    Wall {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Water {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-1.6, -9.28, -3.04)
        maxs: Qt.vector3d(2.4, -8.16, 0.16)
    }

    Water {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-0.8, -9.44, -5.6)
        maxs: Qt.vector3d(1.6, -8.16, -3.04)
    }

    Water {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-0.8, -9.28, -8.32)
        maxs: Qt.vector3d(1.6, -8.16, -5.6)
    }

    Water {
        body: map.model_71
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-0.8, -10.56, -11.52)
        maxs: Qt.vector3d(1.6, -8.16, -8.32)
    }

    Water {
        body: map.model_72
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-1.76, -9.28, -14.72)
        maxs: Qt.vector3d(2.56, -8.16, -11.52)
    }

    Water {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(2.56, -9.28, -14.72)
        maxs: Qt.vector3d(3.68, -8.16, -12.48)
    }

    Water {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-3.68, -9.28, -14.72)
        maxs: Qt.vector3d(-1.76, -8.16, -12.48)
    }

    Water {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(1.68, -9.28, -12.4)
        maxs: Qt.vector3d(2.56, -8.16, -11.52)
    }

    Water {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(1.76, -9.28, -12.32)
        maxs: Qt.vector3d(4, -8.16, -10.08)
    }

    Water {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-1.76, -9.28, -12.48)
        maxs: Qt.vector3d(-0.8, -8.16, -11.52)
    }

    Water {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-4.48, -9.28, -12.32)
        maxs: Qt.vector3d(-0.96, -8.16, -8.8)
    }

    Water {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-7.04, -9.28, -14.72)
        maxs: Qt.vector3d(-3.68, -8.16, -11.52)
    }

    Water {
        body: map.model_80
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-4.64, -9.28, -12.48)
        maxs: Qt.vector3d(-3.68, -8.16, -11.52)
    }

    Water {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-7.04, -9.28, -11.52)
        maxs: Qt.vector3d(-4.64, -8.16, -9.6)
    }

    Water {
        body: map.model_82
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-7.04, -9.28, -9.6)
        maxs: Qt.vector3d(-3.68, -8.16, -8.64)
    }

    Water {
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-4.64, -9.28, -9.6)
        maxs: Qt.vector3d(-3.68, -8.16, -8.64)
    }

    Water {
        body: map.model_84
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-7.04, -10.08, -8.64)
        maxs: Qt.vector3d(-1.76, -8.16, -2.08)
    }

    Water {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(5.76, -10.56, 5.76)
        maxs: Qt.vector3d(5.92, -8.8, 7.36)
    }

    Water {
        body: map.model_86
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(5.92, -10.56, 4.48)
        maxs: Qt.vector3d(10.88, -8.16, 8.64)
    }

    Water {
        body: map.model_87
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-3.84, -10.56, 5.76)
        maxs: Qt.vector3d(5.76, -8.16, 7.36)
    }

    Water {
        body: map.model_88
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-4.8, -10.56, 5.6)
        maxs: Qt.vector3d(-3.52, -8.16, 7.36)
    }

    Water {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-5.44, -10.56, 5.28)
        maxs: Qt.vector3d(-3.84, -8.16, 6.88)
    }

    Water {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-5.92, -10.56, 4.96)
        maxs: Qt.vector3d(-4.16, -8.16, 6.24)
    }

    Water {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-5.92, -10.56, 4.48)
        maxs: Qt.vector3d(-4.32, -8.16, 5.28)
    }

    Water {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-7.68, -9.28, 2.08)
        maxs: Qt.vector3d(-6.56, -8.16, 3.36)
    }

    Water {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(-6.56, -10.56, -2.08)
        maxs: Qt.vector3d(-3.68, -8.16, 4.48)
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.64, -1.6, -9.28)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.44, -1.44, -11.2)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.92, -0.96, -12.8)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(-1.44, -1.6, -9.6)
        radius: 2.56
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(0.32, -0.8, -7.2)
        radius: 2.56
        roomtype: 10
    }

    EnvSound {
        position: Qt.vector3d(0.32, 0.32, 0)
        radius: 0.64
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(0.32, 0.32, 3.84)
        radius: 0.64
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(0.32, -0.8, 4.8)
        radius: 0.64
        roomtype: 10
    }

    EnvSound {
        position: Qt.vector3d(-2.08, -5.44, 4.08)
        radius: 0.64
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(2.88, -5.6, 4.08)
        radius: 0.64
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(-5.76, -5.12, 5.44)
        radius: 3.2
        roomtype: 8
    }

    EnvSound {
        position: Qt.vector3d(5.76, -6.4, 4.64)
        radius: 1.28
        roomtype: 8
    }

    EnvSound {
        position: Qt.vector3d(12.56, -6.4, 9.12)
        radius: 1.28
        roomtype: 8
    }

    EnvSound {
        position: Qt.vector3d(13.2, -6.4, 9.12)
        radius: 1.28
        roomtype: 9
    }

    EnvSound {
        position: Qt.vector3d(10.56, -6.16, 6.56)
        radius: 1.28
        roomtype: 8
    }

    EnvSound {
        position: Qt.vector3d(17.76, -6.4, 6.56)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(26.24, -4, 6.56)
        radius: 2.56
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(0.32, -7.2, -0.64)
        radius: 2.56
        roomtype: 11
    }

    EnvSound {
        position: Qt.vector3d(-4.48, -4.96, 6.72)
        radius: 0.64
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(5.76, -6.4, 4.16)
        radius: 1.28
        roomtype: 7
    }

    EnvSound {
        position: Qt.vector3d(0.32, 0.16, -1.92)
        radius: 1.28
        roomtype: 10
    }

    AmbientGeneric {
        position: Qt.vector3d(0.32, -1.92, -5.28)
        message: "ambience/industrial2.wav"
        looped: true
        health: 6
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(1.92, -6.56, 6.4)
        message: "ambience/industrial2.wav"
        looped: true
        health: 6
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(-3.36, -7.2, -9.92)
        message: "ambience/industrial2.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(0.48, -7.2, -1.76)
        message: "ambience/squitch.wav"
        looped: true
        health: 10
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-4.8, -8.8, -1.6)
        message: "ambience/industrial3.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-7.84, -5.76, 4.64)
        message: "ambience/breather.wav"
        looped: true
        health: 8
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(4.32, -6.88, 8)
        message: "ambience/breather.wav"
        looped: true
        health: 5
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(14.72, -6.88, 9.44)
        message: "ambience/industrial2.wav"
        looped: true
        health: 7
        spawnflags: 8
    }

    Water {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(11.52, -9.44, 4.48)
        maxs: Qt.vector3d(15.68, -9.12, 8.48)
    }

    Water {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(12.96, -9.44, 8.48)
        maxs: Qt.vector3d(15.52, -9.12, 8.8)
    }

    Water {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(15.68, -9.44, 5.92)
        maxs: Qt.vector3d(17.28, -9.12, 7.2)
    }

    Water {
        body: map.model_97
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#2f2711"
        fogDensity: 0.26
        rendermode: 2
        renderamt: 128
        mins: Qt.vector3d(13.92, -9.44, 8.8)
        maxs: Qt.vector3d(15.52, -9.12, 12.8)
    }

    OnceTrigger {
        body: map.model_98
        target: "gib2_mma"
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_99
        target: "gib3"
    }

    Button {
        body: map.model_100
        target: "pistonsmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 9
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(5.56, -7.64, 6.48)
        maxs: Qt.vector3d(5.6, -7.4, 6.64)
    }

    Illusionary {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    PushTrigger {
        brush: map.model_102
        movedir: Qt.vector3d(0, 0, -1)
        speed: 2.8
        mins: Qt.vector3d(-0.32, -7.68, 7.92)
        maxs: Qt.vector3d(0.96, -7.04, 10.24)
    }

    GibShooter {
        targetname: "gib1"
        position: Qt.vector3d(-0.8, -0.08, -3.12)
        movedir: Qt.vector3d(1, 0, 0)
        spawnflags: 1
        count: 2
        speed: 0.6
        variance: 0.15
        life: 3
    }

    GibShooter {
        targetname: "gib1"
        position: Qt.vector3d(1.44, -0.08, -3.12)
        movedir: Qt.vector3d(-1, 0, 0)
        spawnflags: 1
        count: 2
        speed: 0.6
        variance: 0.15
        life: 3
    }

    OnceTrigger {
        body: map.model_103
        target: "1stroom"
    }

    GibShooter {
        targetname: "gib2"
        position: Qt.vector3d(5.6, -3.2, 6.72)
        movedir: Qt.vector3d(-1, 0, 0)
        delay: 0.8
        spawnflags: 1
        count: 4
        speed: 2
        variance: 0.45
        life: 2
    }

    GibShooter {
        targetname: "gib2"
        position: Qt.vector3d(-4.8, -3.2, 6.72)
        movedir: Qt.vector3d(1, 0, 0)
        delay: 0.4
        spawnflags: 1
        count: 5
        speed: 2.6
        variance: 0.55
        life: 2
    }

    OnceTrigger {
        body: map.model_104
        target: "frontdoor1"
    }

    MultiSource {
        targetname: "frontdoor1"
        position: Qt.vector3d(2.72, -6.16, 3.84)
    }

    OnceTrigger {
        body: map.model_105
        target: "frontdoor2"
    }

    MultiSource {
        targetname: "frontdoor2"
        position: Qt.vector3d(-2.24, -6.16, 3.84)
    }

    HurtTrigger {
        body: map.model_106
        targetname: "hurt"
        dmg: 5
        damagetype: 8
        spawnflags: 2
    }

    Sprite {
        targetname: "flames"
        position: Qt.vector3d(-6.08, -7.18, -7.12)
        source: "sprites/blast.png"
        frameCount: 13
        framerate: 15
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "flames"
        position: Qt.vector3d(-4.16, -7.18, -7.12)
        source: "sprites/blast.png"
        frameCount: 13
        framerate: 15
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "flames"
        position: Qt.vector3d(-4.16, -7.18, -3.92)
        source: "sprites/blast.png"
        frameCount: 13
        framerate: 15
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "flames"
        position: Qt.vector3d(-6.08, -7.18, -3.92)
        source: "sprites/blast.png"
        frameCount: 13
        framerate: 15
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    GibShooter {
        targetname: "gib3"
        position: Qt.vector3d(-6.08, -4.8, -10.56)
        movedir: Qt.vector3d(0, -1, 0)
        delay: 0.3
        count: 10
        speed: 2
        variance: 0.15
    }

    Wall {
        body: map.model_107
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(-5.28, -6.28, 3.2)
        source: "sprites/glow04.png"
        rendermode: 3
        renderamt: 250
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(-6.8, -5.8, 7.6)
        source: "sprites/glow04.png"
        rendermode: 3
        renderamt: 250
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(-5.84, -6.96, -1.74)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 200
        rendercolor: "#aa5a28"
    }

    MultiManager {
        targetname: "1stroom"
        position: Qt.vector3d(0.32, -1.52, -6.56)
        targets: [{ name: "gib1_mma", delay: 0 }]
    }

    HealthCharger {
        body: map.model_108
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(4, -7.68, 8.32)
        maxs: Qt.vector3d(4.08, -7.2, 8.64)
    }

    MultiManager {
        targetname: "pistonsmm"
        position: Qt.vector3d(5.12, -7.52, 6.56)
        targets: [{ name: "pistons#1", delay: 8 }, { name: "pistons", delay: 0 }]
    }

    Wall {
        body: map.model_109
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    PushTrigger {
        brush: map.model_110
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.9
        mins: Qt.vector3d(25.76, -4.48, 5.92)
        maxs: Qt.vector3d(26.24, -4.32, 6.88)
    }

    PushTrigger {
        brush: map.model_111
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1.4
        mins: Qt.vector3d(14.56, -7.36, 4.96)
        maxs: Qt.vector3d(15.36, -7.2, 5.76)
    }

    PushTrigger {
        brush: map.model_112
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1.4
        mins: Qt.vector3d(14.56, -7.36, 7.36)
        maxs: Qt.vector3d(15.36, -7.2, 8.16)
    }

    Bullsquid {
        targetname: "bs1"
        position: Qt.vector3d(12.16, -9.28, 8)
        eulerRotation: Qt.vector3d(0, -64, 0)
    }

    Bullsquid {
        targetname: "bs2"
        position: Qt.vector3d(12.16, -9.28, 5.76)
        eulerRotation: Qt.vector3d(0, -64, 0)
    }

    Bullsquid {
        targetname: "bs3"
        position: Qt.vector3d(16.64, -9.28, 6.56)
        eulerRotation: Qt.vector3d(0, 100, 0)
    }

    ScriptedSequence {
        targetname: "squids"
        position: Qt.vector3d(12.16, -9.28, 8)
        entity: "bs1"
        idle: "idle"
        radius: 5.12
        angle: 296
    }

    ScriptedSequence {
        targetname: "squids"
        position: Qt.vector3d(12.16, -9.28, 5.76)
        entity: "bs2"
        idle: "idle"
        radius: 5.12
        angle: 236
    }

    ScriptedSequence {
        targetname: "squids"
        position: Qt.vector3d(16.64, -9.28, 6.56)
        entity: "bs3"
        idle: "idle"
        radius: 5.12
        angle: 90
    }

    OnceTrigger {
        body: map.model_113
        target: "squids"
        delay: 3
    }

    AutoTrigger {
        target: "flamebursts_mm"
        position: Qt.vector3d(-5.28, -7.04, -6.08)
        triggerstate: 1
    }

    MultiManager {
        targetname: "flamebursts_mm"
        position: Qt.vector3d(-5.28, -7.04, -5.6)
        targets: [{ name: "hurt#1", delay: 0.6 }, { name: "hurt", delay: 0 }, { name: "flame_mm2", delay: 2 }, { name: "flames", delay: 0 }]
    }

    MultiManager {
        targetname: "flame_mm2"
        position: Qt.vector3d(-5.28, -7.04, -5.12)
        targets: [{ name: "flamebursts_mm", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "flames"
        position: Qt.vector3d(-5.6, -7.04, -5.6)
        message: "ambience/steamburst1.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        position: Qt.vector3d(-5.28, -7.2, 2.08)
        message: "ambience/pumper.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    PythonItem {
        position: Qt.vector3d(7.36, -7.84, 9.12)
    }

    InfoDecal {
        position: Qt.vector3d(5.12, -8, 8.17)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(4, -7.76, 7.4)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.08, -8, 7.33)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(4.99, -7.78, 10.08)
        source: "decals/_blood1.png"
    }

    GibShooter {
        targetname: "1stroom"
        position: Qt.vector3d(2.24, -1.6, -7.84)
        movedir: Qt.vector3d(0, 0, 1)
        delay: 0.8
        count: 5
        speed: 3
        variance: 0.15
    }

    GibShooter {
        targetname: "1stroom"
        position: Qt.vector3d(-1.6, -1.6, -7.84)
        movedir: Qt.vector3d(0, 0, 1)
        delay: 0.8
        count: 5
        speed: 3
        variance: 0.15
    }

    Pushable {
        body: map.model_114
        mins: Qt.vector3d(-0.32, -0.64, -0.64)
        maxs: Qt.vector3d(0.32, 0.64, 0.64)
    }

    Pushable {
        body: map.model_115
        mins: Qt.vector3d(-0.64, -0.32, -0.32)
        maxs: Qt.vector3d(0.64, 0.32, 0.32)
    }

    Pushable {
        body: map.model_116
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_117
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_118
        mins: Qt.vector3d(-0.64, -0.64, -0.32)
        maxs: Qt.vector3d(0.64, 0.64, 0.32)
    }

    Pushable {
        body: map.model_119
        mins: Qt.vector3d(-0.32, -0.32, -0.64)
        maxs: Qt.vector3d(0.32, 0.32, 0.64)
    }

    Pushable {
        body: map.model_120
        mins: Qt.vector3d(-0.44, -0.32, -0.44)
        maxs: Qt.vector3d(0.44, 0.32, 0.44)
    }

    MultiManager {
        targetname: "gib2_mma"
        position: Qt.vector3d(0.16, 0.32, 5.28)
        targets: [{ name: "gib2_mmb", delay: 0 }, { name: "gib2", delay: 0 }]
    }

    MultiManager {
        targetname: "gib2_mmb"
        position: Qt.vector3d(0.48, 0.32, 5.28)
        targets: [{ name: "gib2_mma", delay: 12 }]
    }

    AmbientGeneric {
        targetname: "gib2"
        position: Qt.vector3d(-4.32, -3.2, 6.72)
        message: "debris/bustflesh1.wav"
        soundLength: 1
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "gib2"
        position: Qt.vector3d(5.12, -3.2, 6.72)
        message: "debris/bustflesh1.wav"
        soundLength: 1
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "gib3"
        position: Qt.vector3d(-6.08, -5.28, -10.56)
        message: "debris/bustflesh2.wav"
        soundLength: 0.6
        health: 10
        spawnflags: 57
    }

    AutoTrigger {
        target: "pistons"
        position: Qt.vector3d(5.12, -7.52, 6.24)
        triggerstate: 1
        spawnflags: 1
    }

    BarneyDead {
        position: Qt.vector3d(5.12, -8, 8.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Bullsquid {
        targetname: "squid_suck"
        position: Qt.vector3d(4.8, -8, 7.84)
        eulerRotation: Qt.vector3d(0, -110, 0)
    }

    ScriptedSequence {
        targetname: "squid_suck_seq"
        position: Qt.vector3d(4.64, -8, 7.68)
        entity: "squid_suck"
        idle: "eat"
        radius: 5.12
        angle: 250
    }

    OnceTrigger {
        body: map.model_121
        target: "squid_suck_seq"
    }

    InfoDecal {
        position: Qt.vector3d(4.08, -7.4, 8.46)
        source: "decals/_bloodhand3.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.55, -7.3, 10.08)
        source: "decals/_bloodhand3.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.58, -7.2, 10.08)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.6, -7.91, 8.36)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.76, -7.74, 7.4)
        source: "decals/_blood3.png"
    }

    Breakable {
        body: map.model_122
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        mins: Qt.vector3d(6.08, -8, 5.12)
        maxs: Qt.vector3d(6.24, -7.7, 5.28)
    }

    Breakable {
        body: map.model_123
        target: "tablebreak"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(3.88, -8, 9.56)
        maxs: Qt.vector3d(4.8, -7.64, 10.08)
    }

    Breakable {
        body: map.model_124
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        mins: Qt.vector3d(6.04, -8.32, 9.74)
        maxs: Qt.vector3d(7.04, -7.28, 10.08)
    }

    Breakable {
        body: map.model_125
        targetname: "tablebreak"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(4.16, -7.84, 9.6)
        maxs: Qt.vector3d(4.48, -7.52, 9.92)
    }

    PushTrigger {
        brush: map.model_126
        movedir: Qt.vector3d(0, 0, -1)
        speed: 3.2
        mins: Qt.vector3d(14.72, -7.36, 6.56)
        maxs: Qt.vector3d(15.36, -7.2, 6.96)
    }

    PushTrigger {
        brush: map.model_127
        movedir: Qt.vector3d(0, 0, 1)
        speed: 3.2
        mins: Qt.vector3d(14.72, -7.36, 6.16)
        maxs: Qt.vector3d(15.36, -7.2, 6.56)
    }

    AmbientGeneric {
        targetname: "gib2"
        position: Qt.vector3d(4.96, -3.2, 6.72)
        message: "debris/flesh3.wav"
        soundLength: 0.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "gib2"
        position: Qt.vector3d(-4.16, -3.2, 6.72)
        message: "debris/flesh3.wav"
        soundLength: 0.3
        health: 10
        spawnflags: 56
    }

    HealthCharger {
        body: map.model_128
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-6.96, -7.2, 7.6)
        maxs: Qt.vector3d(-6.64, -6.72, 7.68)
    }

    MultiManager {
        targetname: "gib1_mma"
        position: Qt.vector3d(0.24, -0.64, -6)
        targets: [{ name: "gib1_mmb", delay: 0 }, { name: "gib1", delay: 0 }]
    }

    MultiManager {
        targetname: "gib1_mmb"
        position: Qt.vector3d(0.56, -0.64, -6)
        targets: [{ name: "gib1_mma", delay: 10 }]
    }

    AmbientGeneric {
        targetname: "gib1"
        position: Qt.vector3d(0.4, -0.08, -3.12)
        message: "debris/flesh3.wav"
        soundLength: 0.3
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "gib1"
        position: Qt.vector3d(0.24, -0.08, -3.12)
        message: "debris/bustflesh1.wav"
        soundLength: 1
        health: 10
        spawnflags: 56
    }

    Trigger {
        body: map.model_129
    }

    Trigger {
        body: map.model_130
    }

    Breakable {
        body: map.model_131
        targetname: "garbage_lid_1"
        target: "garbage_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 3
        mins: Qt.vector3d(4.02, -7.98, 4.91)
        maxs: Qt.vector3d(4.38, -7.44, 5.27)
    }

    Breakable {
        body: map.model_132
        target: "garbage_lid_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(4.32, -7.98, 4.93)
        maxs: Qt.vector3d(4.36, -7.64, 5.25)
    }

    Breakable {
        body: map.model_133
        target: "garbage_lid_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(4.04, -7.98, 5.21)
        maxs: Qt.vector3d(4.36, -7.64, 5.25)
    }

    Breakable {
        body: map.model_134
        target: "garbage_lid_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(4.04, -7.98, 4.93)
        maxs: Qt.vector3d(4.08, -7.64, 5.25)
    }

    Breakable {
        body: map.model_135
        target: "garbage_lid_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(4.04, -7.98, 4.93)
        maxs: Qt.vector3d(4.36, -7.64, 4.97)
    }

    MonsterMaker {
        targetname: "garbage_spawner_1"
        position: Qt.vector3d(4.2, -7.97, 5.09)
        eulerRotation: Qt.vector3d(0, 57, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    SatchelItem {
        position: Qt.vector3d(4.64, -7.52, 9.68)
    }

    SatchelItem {
        position: Qt.vector3d(4.16, -7.52, 9.68)
    }

    Battery {
        position: Qt.vector3d(6.32, -7.2, 9.8)
    }

    Battery {
        position: Qt.vector3d(6.72, -7.2, 9.8)
    }
}
