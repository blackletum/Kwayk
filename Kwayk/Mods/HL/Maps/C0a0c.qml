import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Black Mesa Inbound"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c0a0c/maps/lightmap.png")
    }

    Assets.C0a0c_map {
        id: map
    }

    Assets.C0a0c_map_hull0 {
    }

    Assets.C0a0c_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c0a0c/meshes/solid_0_hull0_mesh.mesh")
    }

    // train

    TrackTrain {
        body: map.model_74
        targetname: "train"
        target: "lower37"
        globalname: "intro_train"
        spawnflags: trainFixedPitch | trainRailSpeed
        position: Qt.vector3d(26.37, -25.16, 30.54)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 3
        startspeed: 3
        height: 0.04
        wheels: 1.7
        sounds: 1
        volume: 4
    }

    PathTrack {
        targetname: "lower36"
        target: "lower37"
        position: Qt.vector3d(-2.51, 13.24, 1)
    }

    PathTrack {
        targetname: "lower37"
        target: "lower38"
        position: Qt.vector3d(-2.51, 13.24, 1.26)
        speed: 1
        message: "tunlightsmm"
    }

    PathTrack {
        targetname: "lower38"
        target: "lower39"
        position: Qt.vector3d(-2.92, 13.24, 2.89)
        speed: 1
        message: "tunlightsmm"
    }

    PathTrack {
        targetname: "lower39"
        target: "lower40"
        position: Qt.vector3d(-3.9, 13.24, 4.48)
        speed: 2
    }

    PathTrack {
        targetname: "lower40"
        target: "lower41"
        position: Qt.vector3d(-5.47, 13.24, 5.48)
        speed: 3
    }

    PathTrack {
        targetname: "lower41"
        target: "lower42"
        position: Qt.vector3d(-7.3, 13.24, 5.91)
        speed: 0
    }

    PathTrack {
        targetname: "lower42"
        target: "lower43"
        position: Qt.vector3d(-9.86, 13.24, 5.91)
        speed: 0
    }

    PathTrack {
        targetname: "lower43"
        target: "lower44"
        position: Qt.vector3d(-11.68, 13.24, 6.33)
        speed: 0
    }

    PathTrack {
        targetname: "lower44"
        target: "lower45"
        position: Qt.vector3d(-13.23, 13.24, 7.35)
        speed: 0
    }

    PathTrack {
        targetname: "lower45"
        target: "lower46"
        position: Qt.vector3d(-14.22, 13.24, 8.93)
        speed: 0
    }

    PathTrack {
        targetname: "lower46"
        target: "lower47"
        position: Qt.vector3d(-14.66, 13.24, 10.74)
        speed: 0
    }

    PathTrack {
        targetname: "lower47"
        target: "lower47a"
        position: Qt.vector3d(-14.66, 13.24, 22.7)
        speed: 0
        message: "connectionmm"
    }

    PathTrack {
        targetname: "lower47a"
        target: "lower48"
        position: Qt.vector3d(-14.66, 13.24, 28.6)
        speed: 0
    }

    PathTrack {
        targetname: "lower48"
        target: "lower49"
        position: Qt.vector3d(-15.1, 13.24, 30.41)
        speed: 0
    }

    PathTrack {
        targetname: "lower49"
        target: "lower50"
        position: Qt.vector3d(-16.09, 13.24, 31.98)
        speed: 0
    }

    PathTrack {
        targetname: "lower50"
        target: "lower51"
        position: Qt.vector3d(-17.62, 13.24, 32.98)
        speed: 0
    }

    PathTrack {
        targetname: "lower51"
        target: "lower52"
        position: Qt.vector3d(-19.46, 13.24, 33.43)
        speed: 2
    }

    PathTrack {
        targetname: "lower52"
        target: "lower53"
        position: Qt.vector3d(-23.62, 13.24, 33.43)
        speed: 3
    }

    PathTrack {
        targetname: "lower53"
        target: "lower54"
        position: Qt.vector3d(-25.45, 13.24, 32.96)
        speed: 0
        message: "sciwalk1"
    }

    PathTrack {
        targetname: "lower54"
        target: "lower55"
        position: Qt.vector3d(-26.96, 13.24, 31.98)
        speed: 0
    }

    PathTrack {
        targetname: "lower55"
        target: "lower56"
        position: Qt.vector3d(-27.98, 13.24, 30.41)
        speed: 0
    }

    PathTrack {
        targetname: "lower56"
        target: "lower57"
        position: Qt.vector3d(-28.41, 13.24, 28.61)
        speed: 0
        message: "p1_m"
    }

    PathTrack {
        targetname: "lower57"
        target: "lower58"
        position: Qt.vector3d(-28.41, 13.24, 17.36)
        speed: 0
        message: "p2_m"
    }

    PathTrack {
        targetname: "lower58"
        target: "lower59"
        position: Qt.vector3d(-28.41, 13.24, 10.83)
        speed: 0
    }

    PathTrack {
        targetname: "lower59"
        target: "lower61"
        position: Qt.vector3d(-28.41, 13.24, 1.2)
        speed: 0
    }

    PathTrack {
        targetname: "lower61"
        target: "lower62"
        position: Qt.vector3d(-27.95, 13.24, -0.73)
        speed: 0
    }

    PathTrack {
        targetname: "lower62"
        target: "lower63"
        position: Qt.vector3d(-26.98, 13.24, -2.31)
        speed: 0
    }

    PathTrack {
        targetname: "lower63"
        target: "lower64"
        position: Qt.vector3d(-25.43, 13.24, -3.33)
        speed: 0
    }

    PathTrack {
        targetname: "lower64"
        target: "lower65"
        position: Qt.vector3d(-23.61, 13.24, -3.75)
        speed: 0
    }

    PathTrack {
        targetname: "lower65"
        target: "lower66"
        position: Qt.vector3d(-21.05, 13.24, -3.75)
        speed: 0
    }

    PathTrack {
        targetname: "lower66"
        target: "lower67"
        position: Qt.vector3d(-19.22, 13.24, -4.18)
        speed: 0
    }

    PathTrack {
        targetname: "lower67"
        target: "lower68"
        position: Qt.vector3d(-17.65, 13.24, -5.18)
        speed: 0
    }

    PathTrack {
        targetname: "lower68"
        target: "lower69"
        position: Qt.vector3d(-16.67, 13.24, -6.77)
        speed: 0
    }

    PathTrack {
        targetname: "lower69"
        target: "lower70"
        position: Qt.vector3d(-16.26, 13.24, -8.4)
        speed: 0
        message: "loader1"
    }

    PathTrack {
        targetname: "lower70"
        target: "lower71"
        position: Qt.vector3d(-16.26, 13.24, -13.87)
        speed: 2.5
        message: "forktrucks"
    }

    PathTrack {
        targetname: "lower71"
        target: "lower72"
        position: Qt.vector3d(-15.81, 13.24, -15.93)
        speed: 2
    }

    PathTrack {
        targetname: "lower72"
        target: "lower73"
        position: Qt.vector3d(-14.83, 13.24, -17.51)
        speed: 1
        message: "forktrucksmm"
    }

    PathTrack {
        targetname: "lower73"
        target: "lower74"
        position: Qt.vector3d(-13.28, 13.24, -18.54)
        speed: 0
        message: "loader1mm"
    }

    PathTrack {
        targetname: "lower74"
        target: "lower75"
        position: Qt.vector3d(-11.45, 13.24, -18.97)
        speed: 0
    }

    PathTrack {
        targetname: "lower75"
        target: "lower76"
        position: Qt.vector3d(-4.59, 13.24, -18.94)
        speed: 2.5
    }

    PathTrack {
        targetname: "lower76"
        target: "lower84"
        position: Qt.vector3d(-1.36, 13.24, -18.95)
        speed: 1
        message: "transition2mm"
    }

    PathTrack {
        targetname: "lower84"
        target: "lower85"
        position: Qt.vector3d(0.7, 13.24, -18.95)
        speed: 1.5
    }

    PathTrack {
        targetname: "lower85"
        position: Qt.vector3d(2.52, 13.24, -18.49)
        speed: 0
    }

    // doors and gates

    Door {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "tnnldoor2"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0.2
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(-10.47, 12.04, -13.86)
        maxs: Qt.vector3d(-7.27, 13.92, -13.76)
    }

    Door {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "tnnldoor2"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0.2
        wait: 4
        spawnflags: 41
        rendermode: 5
        renderamt: 50
        mins: Qt.vector3d(-10.88, 10.16, -16.11)
        maxs: Qt.vector3d(-6.88, 12.04, -13.86)
    }

    Door {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "tnnldoor"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0.2
        wait: 4
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(-10.47, 12.04, -24.8)
        maxs: Qt.vector3d(-7.27, 13.92, -24.7)
    }

    Door {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "tnnldoor"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0.2
        wait: 4
        spawnflags: 8
        rendermode: 5
        renderamt: 50
        mins: Qt.vector3d(-10.88, 10.16, -24.7)
        maxs: Qt.vector3d(-6.88, 12.04, -22.45)
    }

    Door {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "rails2"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1.5
        wait: 1
        movesnd: 8
        stopsnd: 6
        mins: Qt.vector3d(-7.84, 15.53, -19.27)
        maxs: Qt.vector3d(-4.64, 15.69, -18.63)
    }

    Door {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.3
        wait: -1
        movesnd: 3
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-4.86, 14.06, -5.35)
        maxs: Qt.vector3d(-0.14, 16.08, -5.23)
    }

    Door {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: 0.3
        wait: -1
        movesnd: 3
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-4.86, 11.36, -5.35)
        maxs: Qt.vector3d(-0.14, 13.38, -5.23)
    }

    Door {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1
        lip: 0.3
        wait: -1
        movesnd: 3
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-2.16, 12.96, -5.35)
        maxs: Qt.vector3d(-0.14, 14.48, -5.23)
    }

    Door {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doorlights"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.5
        wait: -1
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(-5.04, 13.4, -6.52)
        maxs: Qt.vector3d(-4.87, 14.04, -6.36)
    }

    Door {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doorlights"
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        wait: -1
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(-0.13, 13.4, -6.52)
        maxs: Qt.vector3d(0.04, 14.04, -6.36)
    }

    Door {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doorlights"
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.5
        wait: -1
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(-2.82, 16.09, -6.52)
        maxs: Qt.vector3d(-2.18, 16.26, -6.36)
    }

    Door {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doorlights"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        wait: -1
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(-2.82, 11.18, -6.52)
        maxs: Qt.vector3d(-2.18, 11.35, -6.36)
    }

    Door {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.3
        wait: -1
        movesnd: 3
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-4.86, 12.96, -5.35)
        maxs: Qt.vector3d(-2.84, 14.48, -5.23)
    }

    Door {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.3
        wait: 5
        movesnd: 3
        stopsnd: 6
        mins: Qt.vector3d(-20.98, 14.06, 31.07)
        maxs: Qt.vector3d(-20.86, 16.08, 35.79)
    }

    Door {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors"
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: 0.3
        wait: 5
        movesnd: 3
        stopsnd: 6
        mins: Qt.vector3d(-20.98, 11.36, 31.07)
        maxs: Qt.vector3d(-20.86, 13.38, 35.79)
    }

    Door {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors"
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.3
        wait: 5
        movesnd: 3
        stopsnd: 6
        mins: Qt.vector3d(-20.98, 12.96, 31.07)
        maxs: Qt.vector3d(-20.86, 14.48, 33.09)
    }

    Door {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors"
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.3
        wait: 5
        movesnd: 3
        stopsnd: 6
        mins: Qt.vector3d(-20.98, 12.96, 33.77)
        maxs: Qt.vector3d(-20.86, 14.48, 35.79)
    }

    Door {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "rails"
        movedir: Qt.vector3d(1, 0, 0)
        speed: 2.5
        wait: 2
        movesnd: 8
        stopsnd: 6
        mins: Qt.vector3d(-27.3, 15.53, 33.11)
        maxs: Qt.vector3d(-23.3, 15.69, 33.75)
    }

    Door {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors2"
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1.25
        lip: 0.3
        wait: 5
        movesnd: 3
        stopsnd: 6
        mins: Qt.vector3d(-4.04, 11.36, -21.31)
        maxs: Qt.vector3d(-3.92, 13.72, -16.59)
    }

    Door {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors2"
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1.25
        lip: 0.3
        wait: 5
        movesnd: 3
        stopsnd: 6
        mins: Qt.vector3d(-4.04, 12.96, -18.95)
        maxs: Qt.vector3d(-3.92, 14.48, -16.59)
    }

    Door {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors2"
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1.25
        lip: 0.3
        wait: 5
        movesnd: 3
        stopsnd: 6
        mins: Qt.vector3d(-4.04, 12.96, -21.31)
        maxs: Qt.vector3d(-3.92, 14.48, -18.95)
    }

    Door {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "doors2"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1.25
        lip: 0.3
        wait: 5
        movesnd: 3
        stopsnd: 6
        mins: Qt.vector3d(-4.04, 14.06, -21.31)
        maxs: Qt.vector3d(-3.92, 16.08, -16.59)
    }

    Door {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "notgonnaopen"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
        lip: 0.2
        wait: 4
        spawnflags: 8
        rendermode: 5
        renderamt: 50
        mins: Qt.vector3d(-21.28, 12.04, -23.84)
        maxs: Qt.vector3d(-19.03, 13.92, -16.86)
    }

    RotatingDoor {
        body: map.model_27
        targetname: "gate1"
        position: Qt.vector3d(-10.48, 12.66, -21.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 30
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 99
    }

    RotatingDoor {
        body: map.model_33
        targetname: "gate1"
        position: Qt.vector3d(-7.6, 12.66, -17.23)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 30
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 97
    }

    RotatingDoor {
        body: map.model_53
        position: Qt.vector3d(-5.23, 13.91, -4.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: -1
        movesnd: 2
        stopsnd: 6
        spawnflags: 34
    }

    RotatingDoor {
        body: map.model_54
        position: Qt.vector3d(-2.5, 11.06, -4.49)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: -1
        movesnd: 2
        stopsnd: 6
        spawnflags: 162
    }

    RotatingDoor {
        body: map.model_55
        position: Qt.vector3d(0.23, 13.91, -4.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: -1
        movesnd: 2
        stopsnd: 6
        spawnflags: 34
    }

    RotatingDoor {
        body: map.model_70
        targetname: "lockdoor"
        position: Qt.vector3d(-20.11, 13.91, 36.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: 5
        movesnd: 2
        stopsnd: 6
        spawnflags: 2
    }

    RotatingDoor {
        body: map.model_71
        targetname: "lockdoor"
        position: Qt.vector3d(-20.11, 11.06, 33.43)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: 5
        movesnd: 2
        stopsnd: 6
        spawnflags: 64
    }

    RotatingDoor {
        body: map.model_72
        targetname: "lockdoor"
        position: Qt.vector3d(-20.11, 13.91, 30.7)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        wait: 5
        movesnd: 2
        stopsnd: 6
    }

    // managers

    MultiManager {
        targetname: "p1_m"
        position: Qt.vector3d(-23.56, 15.04, 17.9)
        targets: [{ name: "juice", delay: 0 }, { name: "p1_8", delay: 0 }, { name: "p1_7", delay: 0 }, { name: "p1_6", delay: 0 }, { name: "p1_5", delay: 0 }, { name: "p1_4", delay: 0 }, { name: "p1_3", delay: 0 }, { name: "p1_2", delay: 0 }, { name: "p1_1", delay: 0 }]
    }

    MultiManager {
        targetname: "sparksmm2"
        position: Qt.vector3d(-1.42, 15.9, -18.45)
        targets: [{ name: "sparks2#1", delay: 2 }, { name: "sparks2", delay: 0 }]
    }

    MultiManager {
        targetname: "connectionmm2"
        position: Qt.vector3d(-1.42, 15.9, -18.25)
        targets: [{ name: "train", delay: 3 }, { name: "sparksmm2", delay: 6.5 }, { name: "rails2", delay: 4 }, { name: "doors2", delay: 2 }]
    }

    MultiManager {
        targetname: "gate1mm"
        position: Qt.vector3d(-7.88, 12.2, -17.24)
        targets: [{ name: "connectionmm2", delay: 4 }, { name: "gate1beep", delay: 0 }, { name: "gate1", delay: 1 }, { name: "red", delay: 0 }, { name: "green", delay: 1 }]
    }

    MultiManager {
        targetname: "forktrucksmm"
        position: Qt.vector3d(-9.72, 12.5, -17.96)
        targets: [{ name: "forktruck3", delay: 2.6 }, { name: "forktruck2", delay: 0.9 }, { name: "forktruck", delay: 0 }]
    }

    MultiManager {
        targetname: "loader1mm"
        position: Qt.vector3d(-12.9, 14.32, -17.84)
        targets: [{ name: "train", delay: 0 }]
    }

    MultiManager {
        targetname: "transition2mm"
        position: Qt.vector3d(-1.12, 14.87, -16.52)
        targets: [{ name: "fade_out", delay: 0 }, { name: "train", delay: 0 }, { name: "transition2", delay: 4 }]
    }

    MultiManager {
        targetname: "connectionmm"
        position: Qt.vector3d(-23.48, 15.9, 34.13)
        targets: [{ name: "sparksmm", delay: 4 }, { name: "lockdoor", delay: 1 }, { name: "rails", delay: 3 }, { name: "doors", delay: 2 }, { name: "doorlights", delay: 0 }]
    }

    MultiManager {
        targetname: "sparksmm"
        position: Qt.vector3d(-23.48, 15.9, 33.93)
        targets: [{ name: "sparks#1", delay: 2 }, { name: "sparks", delay: 0 }]
    }

    MultiManager {
        targetname: "tunlightsmm"
        position: Qt.vector3d(-0.76, 13.68, 8.16)
        targets: [{ name: "tunlights9", delay: 9 }, { name: "tunlights8", delay: 8 }, { name: "tunlights7", delay: 7 }, { name: "tunlights6", delay: 6 }, { name: "tunlights5", delay: 5 }, { name: "tunlights4", delay: 4 }, { name: "tunlights3", delay: 3 }, { name: "tunlights2", delay: 2 }, { name: "tunlights1", delay: 1 }]
    }

    MultiManager {
        targetname: "title_manager"
        position: Qt.vector3d(-26.17, 12.72, -19.86)
        targets: [{ name: "cr16", delay: 30 }, { name: "cr15", delay: 25 }, { name: "cr14", delay: 20 }, { name: "cr13", delay: 15 }, { name: "cr12", delay: 10 }, { name: "cr11", delay: 5 }, { name: "cr10", delay: 0 }]
    }

    AutoTrigger {
        position: Qt.vector3d(-4.99, 15.22, 2.25)
        target: "train"
        delay: 1
        triggerstate: 1
        spawnflags: 1
    }

    AutoTrigger {
        target: "audiomm"
        position: Qt.vector3d(-4.11, 14.16, -2)
        triggerstate: 1
        delay: 1
        spawnflags: 1
    }

    MultiManager {
        targetname: "audiomm"
        position: Qt.vector3d(-3.8, 14.16, -2)
        targets: [{ name: "wav2", delay: 27 }, { name: "wav1", delay: 1 }]
    }

    AmbientGeneric {
        position: Qt.vector3d(-20.92, 14.64, 11.58)
        message: "ambience/pounder.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    AmbientGeneric {
        targetname: "gate1beep"
        position: Qt.vector3d(-7.91, 12.38, -17.24)
        message: "buttons/button6.wav"
        soundLength: 0.8
        health: 8
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "gate1beep"
        position: Qt.vector3d(-10.24, 12.38, -21.32)
        message: "buttons/button6.wav"
        soundLength: 0.8
        health: 8
        spawnflags: 24
    }

    AmbientGeneric {
        position: Qt.vector3d(-20.92, 14.64, 21.98)
        message: "ambience/pounder.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    AmbientGeneric {
        targetname: "tunlights1"
        position: Qt.vector3d(-2.5, 12.62, 3.01)
        message: "buttons/button1.wav"
        soundLength: 1.4
        health: 2
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "tunlights2"
        position: Qt.vector3d(-5.4, 12.36, 5.94)
        message: "buttons/button1.wav"
        soundLength: 1.4
        health: 2
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "tunlights3"
        position: Qt.vector3d(-11.61, 12.35, 5.94)
        message: "buttons/button1.wav"
        soundLength: 1.4
        health: 2
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "tunlights4"
        position: Qt.vector3d(-14.82, 12.42, 8.94)
        message: "buttons/button1.wav"
        soundLength: 1.4
        health: 2
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "tunlights5"
        position: Qt.vector3d(-14.82, 12.41, 14.09)
        message: "buttons/button1.wav"
        soundLength: 1.4
        health: 2
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "tunlights6"
        position: Qt.vector3d(-14.84, 12.41, 19.2)
        message: "buttons/button1.wav"
        soundLength: 1.4
        health: 2
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "tunlights7"
        position: Qt.vector3d(-14.82, 12.41, 24.3)
        message: "buttons/button1.wav"
        soundLength: 1.4
        health: 2
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "tunlights8"
        position: Qt.vector3d(-14.84, 12.4, 29.44)
        message: "buttons/button1.wav"
        soundLength: 1.4
        health: 2
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "tunlights9"
        position: Qt.vector3d(-18.67, 12.36, 33.44)
        message: "buttons/button1.wav"
        soundLength: 1.4
        health: 2
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "wav1"
        position: Qt.vector3d(-3.53, 14.16, -2)
        message: "tride/c0a0_tr_tourn.wav"
        soundLength: 24.6
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "wav2"
        position: Qt.vector3d(-3.28, 14.16, -2)
        message: "tride/c0a0_tr_jobs.wav"
        soundLength: 37.1
        health: 10
        spawnflags: 49
    }

    AutoTrigger {
        target: "title_manager"
        position: Qt.vector3d(-27.25, 12.72, -19.18)
        triggerstate: 1
        delay: 3
        spawnflags: 1
    }

    // switchable lights

    LightSpot {
        targetname: "doorlights"
        position: Qt.vector3d(-0.46, 13.72, -5.43)
        style: 35
        spawnflags: 1
    }

    LightSpot {
        targetname: "doorlights"
        position: Qt.vector3d(-4.54, 13.72, -5.43)
        style: 35
        spawnflags: 1
    }

    LightSpot {
        targetname: "doorlights"
        position: Qt.vector3d(-2.5, 11.68, -5.43)
        style: 35
        spawnflags: 1
    }

    LightSpot {
        targetname: "doorlights"
        position: Qt.vector3d(-2.5, 15.76, -5.43)
        style: 35
        spawnflags: 1
    }

    Light {
        targetname: "tunlights5"
        position: Qt.vector3d(-28.51, 13.64, 25.3)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "red"
        position: Qt.vector3d(-10.48, 12.31, -21.19)
        style: 33
    }

    Light {
        targetname: "red"
        position: Qt.vector3d(-10.48, 12.31, -21.45)
        style: 33
    }

    Light {
        targetname: "green"
        position: Qt.vector3d(-10.48, 12.55, -21.19)
        style: 34
        spawnflags: 1
    }

    Light {
        targetname: "green"
        position: Qt.vector3d(-10.48, 12.55, -21.45)
        style: 34
        spawnflags: 1
    }

    Light {
        targetname: "red"
        position: Qt.vector3d(-7.6, 12.31, -17.1)
        style: 33
    }

    Light {
        targetname: "red"
        position: Qt.vector3d(-7.6, 12.31, -17.36)
        style: 33
    }

    Light {
        targetname: "green"
        position: Qt.vector3d(-7.6, 12.55, -17.1)
        style: 34
        spawnflags: 1
    }

    Light {
        targetname: "green"
        position: Qt.vector3d(-7.6, 12.55, -17.36)
        style: 34
        spawnflags: 1
    }

    Light {
        targetname: "doorlights"
        position: Qt.vector3d(-0.46, 13.72, -5.44)
        style: 35
        spawnflags: 1
    }

    Light {
        targetname: "doorlights"
        position: Qt.vector3d(-4.54, 13.72, -5.44)
        style: 35
        spawnflags: 1
    }

    Light {
        targetname: "doorlights"
        position: Qt.vector3d(-2.5, 15.76, -5.44)
        style: 35
        spawnflags: 1
    }

    Light {
        targetname: "doorlights"
        position: Qt.vector3d(-2.5, 11.68, -5.44)
        style: 35
        spawnflags: 1
    }

    Light {
        targetname: "doorlights"
        position: Qt.vector3d(-2.5, 13.72, -5.43)
        style: 35
        spawnflags: 1
    }

    Light {
        targetname: "tunlights1"
        position: Qt.vector3d(-0.78, 15.44, 3.01)
        style: 36
        spawnflags: 1
    }

    Light {
        targetname: "tunlights1"
        position: Qt.vector3d(-4.25, 15.46, 3.01)
        style: 36
        spawnflags: 1
    }

    Light {
        targetname: "tunlights2"
        position: Qt.vector3d(-5.4, 15.44, 4.2)
        style: 37
        spawnflags: 1
    }

    Light {
        targetname: "tunlights2"
        position: Qt.vector3d(-5.4, 15.46, 7.67)
        style: 37
        spawnflags: 1
    }

    Light {
        targetname: "tunlights2"
        position: Qt.vector3d(-5.4, 11.97, 7.66)
        style: 37
        spawnflags: 1
    }

    Light {
        targetname: "tunlights2"
        position: Qt.vector3d(-5.59, 11.99, 4.19)
        style: 37
        spawnflags: 1
    }

    Light {
        targetname: "tunlights3"
        position: Qt.vector3d(-11.61, 15.44, 4.2)
        style: 38
        spawnflags: 1
    }

    Light {
        targetname: "tunlights3"
        position: Qt.vector3d(-11.61, 15.46, 7.67)
        style: 38
        spawnflags: 1
    }

    Light {
        targetname: "tunlights3"
        position: Qt.vector3d(-11.61, 11.97, 7.66)
        style: 38
        spawnflags: 1
    }

    Light {
        targetname: "tunlights3"
        position: Qt.vector3d(-11.61, 11.99, 4.19)
        style: 38
        spawnflags: 1
    }

    Light {
        targetname: "tunlights4"
        position: Qt.vector3d(-12.95, 15.44, 8.94)
        style: 39
        spawnflags: 1
    }

    Light {
        targetname: "tunlights4"
        position: Qt.vector3d(-16.42, 15.46, 8.94)
        style: 39
        spawnflags: 1
    }

    Light {
        targetname: "tunlights4"
        position: Qt.vector3d(-16.41, 11.97, 8.94)
        style: 39
        spawnflags: 1
    }

    Light {
        targetname: "tunlights4"
        position: Qt.vector3d(-12.94, 11.99, 8.94)
        style: 39
        spawnflags: 1
    }

    Light {
        targetname: "tunlights5"
        position: Qt.vector3d(-12.95, 15.44, 14.09)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "tunlights5"
        position: Qt.vector3d(-16.42, 15.46, 14.09)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "tunlights5"
        position: Qt.vector3d(-16.41, 11.97, 14.09)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "tunlights5"
        position: Qt.vector3d(-12.94, 11.99, 14.09)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "tunlights6"
        position: Qt.vector3d(-12.95, 15.44, 19.2)
        style: 40
        spawnflags: 1
    }

    Light {
        targetname: "tunlights6"
        position: Qt.vector3d(-16.42, 15.46, 19.2)
        style: 40
        spawnflags: 1
    }

    Light {
        targetname: "tunlights6"
        position: Qt.vector3d(-16.41, 11.97, 19.2)
        style: 40
        spawnflags: 1
    }

    Light {
        targetname: "tunlights6"
        position: Qt.vector3d(-12.94, 11.99, 19.2)
        style: 40
        spawnflags: 1
    }

    Light {
        targetname: "tunlights7"
        position: Qt.vector3d(-12.95, 15.44, 24.3)
        style: 41
        spawnflags: 1
    }

    Light {
        targetname: "tunlights7"
        position: Qt.vector3d(-16.42, 15.46, 24.3)
        style: 41
        spawnflags: 1
    }

    Light {
        targetname: "tunlights7"
        position: Qt.vector3d(-16.41, 11.97, 24.3)
        style: 41
        spawnflags: 1
    }

    Light {
        targetname: "tunlights7"
        position: Qt.vector3d(-12.94, 11.99, 24.3)
        style: 41
        spawnflags: 1
    }

    Light {
        targetname: "tunlights1"
        position: Qt.vector3d(-2.52, 13.64, 3)
        style: 36
        spawnflags: 1
    }

    Light {
        targetname: "tunlights2"
        position: Qt.vector3d(-5.4, 13.64, 5.96)
        style: 37
        spawnflags: 1
    }

    Light {
        targetname: "tunlights3"
        position: Qt.vector3d(-11.64, 13.64, 6)
        style: 38
        spawnflags: 1
    }

    Light {
        targetname: "tunlights4"
        position: Qt.vector3d(-14.66, 13.64, 8.94)
        style: 39
        spawnflags: 1
    }

    Light {
        targetname: "tunlights5"
        position: Qt.vector3d(-14.76, 13.64, 14.04)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "tunlights9"
        position: Qt.vector3d(-18.67, 15.44, 31.71)
        style: 42
        spawnflags: 1
    }

    Light {
        targetname: "tunlights9"
        position: Qt.vector3d(-18.67, 11.99, 31.7)
        style: 42
        spawnflags: 1
    }

    Light {
        targetname: "tunlights9"
        position: Qt.vector3d(-18.67, 11.97, 35.17)
        style: 42
        spawnflags: 1
    }

    Light {
        targetname: "tunlights9"
        position: Qt.vector3d(-18.67, 15.46, 35.18)
        style: 42
        spawnflags: 1
    }

    Light {
        targetname: "tunlights8"
        position: Qt.vector3d(-12.94, 11.99, 29.44)
        style: 43
        spawnflags: 1
    }

    Light {
        targetname: "tunlights8"
        position: Qt.vector3d(-14.72, 13.64, 29.48)
        style: 43
        spawnflags: 1
    }

    Light {
        targetname: "tunlights8"
        position: Qt.vector3d(-16.41, 11.97, 29.44)
        style: 43
        spawnflags: 1
    }

    Light {
        targetname: "tunlights8"
        position: Qt.vector3d(-16.42, 15.46, 29.44)
        style: 43
        spawnflags: 1
    }

    Light {
        targetname: "tunlights8"
        position: Qt.vector3d(-12.95, 15.44, 29.44)
        style: 43
        spawnflags: 1
    }

    // sparks

    Spark {
        targetname: "sparks"
        position: Qt.vector3d(-1.44, 15.6, -18.79)
        spawnflags: 32
    }

    Spark {
        targetname: "sparks"
        position: Qt.vector3d(-1.44, 15.6, -19.11)
        spawnflags: 32
    }

    Spark {
        targetname: "sparks"
        position: Qt.vector3d(-19.49, 15.6, 33.28)
        spawnflags: 32
    }

    Spark {
        targetname: "sparks"
        position: Qt.vector3d(-19.49, 15.6, 33.6)
        spawnflags: 32
    }

    // power plant

    Train {
        body: map.model_2
        targetname: "p1_1"
        target: "pulse1_1a"
        position: Qt.vector3d(-21.8, 17.28, 26.86)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.08, -0.08, -0.08)
        maxs: Qt.vector3d(0.08, 0.08, 0.08)
    }

    Train {
        body: map.model_3
        targetname: "p1_2"
        target: "pulse1_2a"
        position: Qt.vector3d(-21.8, 17.28, 26.54)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.08, -0.08, -0.08)
        maxs: Qt.vector3d(0.08, 0.08, 0.08)
    }

    Train {
        body: map.model_4
        targetname: "p1_3"
        target: "pulse1_3a"
        position: Qt.vector3d(-21.8, 17.28, 26.22)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.08, -0.08, -0.08)
        maxs: Qt.vector3d(0.08, 0.08, 0.08)
    }

    Train {
        body: map.model_5
        targetname: "p1_4"
        target: "pulse1_4a"
        position: Qt.vector3d(-21.8, 17.28, 25.9)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.08, -0.08, -0.08)
        maxs: Qt.vector3d(0.08, 0.08, 0.08)
    }

    Train {
        body: map.model_6
        targetname: "p1_5"
        target: "pulse1_5a"
        position: Qt.vector3d(-21.8, 17.28, 25.58)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.08, -0.08, -0.08)
        maxs: Qt.vector3d(0.08, 0.08, 0.08)
    }

    Train {
        body: map.model_7
        targetname: "p1_6"
        target: "pulse1_6a"
        position: Qt.vector3d(-21.8, 17.28, 25.26)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.08, -0.08, -0.08)
        maxs: Qt.vector3d(0.08, 0.08, 0.08)
    }

    Train {
        body: map.model_8
        targetname: "p1_7"
        target: "pulse1_7a"
        position: Qt.vector3d(-21.8, 17.28, 24.94)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.08, -0.08, -0.08)
        maxs: Qt.vector3d(0.08, 0.08, 0.08)
    }

    Train {
        body: map.model_9
        targetname: "p1_8"
        target: "pulse1_8a"
        position: Qt.vector3d(-21.8, 17.28, 24.66)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 8
        spawnflags: 8
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.08, -0.08, -0.08)
        maxs: Qt.vector3d(0.08, 0.08, 0.08)
    }

    Train {
        body: map.model_44
        target: "pis_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2.5
        mins: Qt.vector3d(-22.88, 13.44, 21.3)
        maxs: Qt.vector3d(-21.44, 16.08, 22.74)
    }

    Train {
        body: map.model_84
        target: "pis2_4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2.5
        mins: Qt.vector3d(-22.88, 13.44, 10.9)
        maxs: Qt.vector3d(-21.44, 16.08, 12.34)
    }

    PathCorner {
        targetname: "pis2_3"
        target: "pis2_4"
        position: Qt.vector3d(-22.14, 12.34, 11.6)
        speed: 2.5
    }

    PathCorner {
        targetname: "pis2_4"
        target: "pis2_3"
        position: Qt.vector3d(-22.14, 14.56, 11.6)
        speed: 8
    }

    PathCorner {
        targetname: "pis_3"
        target: "pis_4"
        position: Qt.vector3d(-22.14, 12.34, 22)
        speed: 2.5
    }

    PathCorner {
        targetname: "pis_4"
        target: "pis_3"
        position: Qt.vector3d(-22.14, 14.56, 22)
        speed: 8
    }

    PathCorner {
        targetname: "pulse1_1a"
        target: "pulse1_1b"
        position: Qt.vector3d(-23.8, 18.8, 22)
    }

    PathCorner {
        targetname: "pulse1_1b"
        target: "pulse1_1c"
        position: Qt.vector3d(-23.8, 16.72, 22)
    }

    PathCorner {
        targetname: "pulse1_1c"
        target: "pulse1_1d"
        position: Qt.vector3d(-23.08, 15.68, 22)
    }

    PathCorner {
        targetname: "pulse1_1d"
        target: "pulse1_1e"
        position: Qt.vector3d(-23.08, 13.84, 22)
    }

    PathCorner {
        targetname: "pulse1_1e"
        target: "pulse1_1f"
        position: Qt.vector3d(-23.8, 12.8, 22)
    }

    PathCorner {
        targetname: "pulse1_1f"
        target: "pulse1_1g"
        position: Qt.vector3d(-23.8, 10.24, 22)
    }

    PathCorner {
        targetname: "pulse1_1g"
        target: "pulse1_1h"
        position: Qt.vector3d(-24.32, 8.72, 22)
        speed: 6
    }

    PathCorner {
        targetname: "pulse1_1h"
        target: "pulse1_1i"
        position: Qt.vector3d(-22.14, 8.6, 22)
        speed: 6
    }

    PathCorner {
        targetname: "pulse1_1i"
        target: "pulse1_1a"
        position: Qt.vector3d(-22.14, 18.92, 22)
    }

    PathCorner {
        targetname: "pulse1_2a"
        target: "pulse1_2b"
        position: Qt.vector3d(-23.32, 18.8, 23.18)
    }

    PathCorner {
        targetname: "pulse1_2b"
        target: "pulse1_2c"
        position: Qt.vector3d(-23.32, 16.72, 23.18)
    }

    PathCorner {
        targetname: "pulse1_2c"
        target: "pulse1_2d"
        position: Qt.vector3d(-22.81, 15.68, 22.67)
    }

    PathCorner {
        targetname: "pulse1_2d"
        target: "pulse1_2e"
        position: Qt.vector3d(-22.81, 13.84, 22.67)
    }

    PathCorner {
        targetname: "pulse1_2e"
        target: "pulse1_2f"
        position: Qt.vector3d(-23.32, 12.8, 23.18)
    }

    PathCorner {
        targetname: "pulse1_2f"
        target: "pulse1_2g"
        position: Qt.vector3d(-23.32, 10.24, 23.18)
    }

    PathCorner {
        targetname: "pulse1_2g"
        target: "pulse1_2h"
        position: Qt.vector3d(-23.72, 8.72, 23.54)
        speed: 6
    }

    PathCorner {
        targetname: "pulse1_2h"
        target: "pulse1_2i"
        position: Qt.vector3d(-22.14, 8.6, 22)
        speed: 6
    }

    PathCorner {
        targetname: "pulse1_2i"
        target: "pulse1_2a"
        position: Qt.vector3d(-22.14, 18.92, 22)
    }

    PathCorner {
        targetname: "pulse1_3a"
        target: "pulse1_3b"
        position: Qt.vector3d(-22.14, 18.8, 23.66)
    }

    PathCorner {
        targetname: "pulse1_3b"
        target: "pulse1_3c"
        position: Qt.vector3d(-22.14, 16.72, 23.66)
    }

    PathCorner {
        targetname: "pulse1_3c"
        target: "pulse1_3d"
        position: Qt.vector3d(-22.14, 15.68, 22.94)
    }

    PathCorner {
        targetname: "pulse1_3d"
        target: "pulse1_3e"
        position: Qt.vector3d(-22.14, 13.84, 22.94)
    }

    PathCorner {
        targetname: "pulse1_3e"
        target: "pulse1_3f"
        position: Qt.vector3d(-22.14, 12.8, 23.66)
    }

    PathCorner {
        targetname: "pulse1_3f"
        target: "pulse1_3g"
        position: Qt.vector3d(-22.14, 10.24, 23.66)
    }

    PathCorner {
        targetname: "pulse1_3g"
        target: "pulse1_3h"
        position: Qt.vector3d(-22.14, 8.72, 24.18)
        speed: 6
    }

    PathCorner {
        targetname: "pulse1_3h"
        target: "pulse1_3i"
        position: Qt.vector3d(-22.14, 8.6, 22)
        speed: 6
    }

    PathCorner {
        targetname: "pulse1_3i"
        target: "pulse1_3a"
        position: Qt.vector3d(-22.14, 18.92, 22)
    }

    PathCorner {
        targetname: "pulse1_4a"
        target: "pulse1_4b"
        position: Qt.vector3d(-20.96, 18.8, 23.18)
    }

    PathCorner {
        targetname: "pulse1_4b"
        target: "pulse1_4c"
        position: Qt.vector3d(-20.96, 16.72, 23.18)
    }

    PathCorner {
        targetname: "pulse1_4c"
        target: "pulse1_4d"
        position: Qt.vector3d(-21.47, 15.68, 22.67)
    }

    PathCorner {
        targetname: "pulse1_4d"
        target: "pulse1_4e"
        position: Qt.vector3d(-21.47, 13.84, 22.67)
    }

    PathCorner {
        targetname: "pulse1_4e"
        target: "pulse1_4f"
        position: Qt.vector3d(-20.96, 12.8, 23.18)
    }

    PathCorner {
        targetname: "pulse1_4f"
        target: "pulse1_4g"
        position: Qt.vector3d(-20.96, 10.24, 23.18)
    }

    PathCorner {
        targetname: "pulse1_4g"
        target: "pulse1_4h"
        position: Qt.vector3d(-20.6, 8.72, 23.54)
        speed: 6
    }

    PathCorner {
        targetname: "pulse1_4h"
        target: "pulse1_4i"
        position: Qt.vector3d(-22.14, 8.6, 22)
        speed: 6
    }

    PathCorner {
        targetname: "pulse1_4i"
        target: "pulse1_4a"
        position: Qt.vector3d(-22.14, 18.92, 22)
    }

    PathCorner {
        targetname: "pulse1_5a"
        target: "pulse1_5b"
        position: Qt.vector3d(-20.96, 18.8, 20.82)
    }

    PathCorner {
        targetname: "pulse1_5b"
        target: "pulse1_5c"
        position: Qt.vector3d(-20.96, 16.72, 20.82)
    }

    PathCorner {
        targetname: "pulse1_5c"
        target: "pulse1_5d"
        position: Qt.vector3d(-21.47, 15.68, 21.33)
    }

    PathCorner {
        targetname: "pulse1_5d"
        target: "pulse1_5e"
        position: Qt.vector3d(-21.47, 13.84, 21.33)
    }

    PathCorner {
        targetname: "pulse1_5e"
        target: "pulse1_5f"
        position: Qt.vector3d(-20.96, 12.8, 20.82)
    }

    PathCorner {
        targetname: "pulse1_5f"
        target: "pulse1_5g"
        position: Qt.vector3d(-20.96, 10.24, 20.82)
    }

    PathCorner {
        targetname: "pulse1_5g"
        target: "pulse1_5h"
        position: Qt.vector3d(-20.6, 8.72, 20.46)
        speed: 6
    }

    PathCorner {
        targetname: "pulse1_5h"
        target: "pulse1_5i"
        position: Qt.vector3d(-22.14, 8.6, 22)
        speed: 6
    }

    PathCorner {
        targetname: "pulse1_5i"
        target: "pulse1_5a"
        position: Qt.vector3d(-22.14, 18.92, 22)
    }

    PathCorner {
        targetname: "pulse1_6a"
        target: "pulse1_6b"
        position: Qt.vector3d(-22.14, 18.8, 20.34)
    }

    PathCorner {
        targetname: "pulse1_6b"
        target: "pulse1_6c"
        position: Qt.vector3d(-22.14, 16.72, 20.34)
    }

    PathCorner {
        targetname: "pulse1_6c"
        target: "pulse1_6d"
        position: Qt.vector3d(-22.14, 15.68, 21.06)
    }

    PathCorner {
        targetname: "pulse1_6d"
        target: "pulse1_6e"
        position: Qt.vector3d(-22.14, 13.84, 21.06)
    }

    PathCorner {
        targetname: "pulse1_6e"
        target: "pulse1_6f"
        position: Qt.vector3d(-22.14, 12.8, 20.34)
    }

    PathCorner {
        targetname: "pulse1_6f"
        target: "pulse1_6g"
        position: Qt.vector3d(-22.14, 10.24, 20.34)
    }

    PathCorner {
        targetname: "pulse1_6g"
        target: "pulse1_6h"
        position: Qt.vector3d(-22.14, 8.72, 19.82)
        speed: 6
    }

    PathCorner {
        targetname: "pulse1_6h"
        target: "pulse1_6i"
        position: Qt.vector3d(-22.14, 8.6, 22)
        speed: 6
    }

    PathCorner {
        targetname: "pulse1_6i"
        target: "pulse1_6a"
        position: Qt.vector3d(-22.14, 18.92, 22)
    }

    PathCorner {
        targetname: "pulse1_7a"
        target: "pulse1_7b"
        position: Qt.vector3d(-23.32, 18.8, 20.82)
    }

    PathCorner {
        targetname: "pulse1_7b"
        target: "pulse1_7c"
        position: Qt.vector3d(-23.32, 16.72, 20.82)
    }

    PathCorner {
        targetname: "pulse1_7c"
        target: "pulse1_7d"
        position: Qt.vector3d(-22.81, 15.68, 21.33)
    }

    PathCorner {
        targetname: "pulse1_7d"
        target: "pulse1_7e"
        position: Qt.vector3d(-22.81, 13.84, 21.33)
    }

    PathCorner {
        targetname: "pulse1_7e"
        target: "pulse1_7f"
        position: Qt.vector3d(-23.32, 12.8, 20.82)
    }

    PathCorner {
        targetname: "pulse1_7f"
        target: "pulse1_7g"
        position: Qt.vector3d(-23.32, 10.24, 20.82)
    }

    PathCorner {
        targetname: "pulse1_7g"
        target: "pulse1_7h"
        position: Qt.vector3d(-23.68, 8.72, 20.46)
        speed: 6
    }

    PathCorner {
        targetname: "pulse1_7h"
        target: "pulse1_7i"
        position: Qt.vector3d(-22.14, 8.6, 22)
        speed: 6
    }

    PathCorner {
        targetname: "pulse1_7i"
        target: "pulse1_7a"
        position: Qt.vector3d(-22.14, 18.92, 22)
    }

    PathCorner {
        targetname: "pulse1_8a"
        target: "pulse1_8b"
        position: Qt.vector3d(-20.48, 18.79, 22)
    }

    PathCorner {
        targetname: "pulse1_8b"
        target: "pulse1_8c"
        position: Qt.vector3d(-20.48, 16.72, 22)
    }

    PathCorner {
        targetname: "pulse1_8c"
        target: "pulse1_8d"
        position: Qt.vector3d(-21.2, 15.68, 22)
    }

    PathCorner {
        targetname: "pulse1_8d"
        target: "pulse1_8e"
        position: Qt.vector3d(-21.2, 13.84, 22)
    }

    PathCorner {
        targetname: "pulse1_8e"
        target: "pulse1_8f"
        position: Qt.vector3d(-20.48, 12.8, 22)
    }

    PathCorner {
        targetname: "pulse1_8f"
        target: "pulse1_8g"
        position: Qt.vector3d(-20.48, 10.24, 22)
    }

    PathCorner {
        targetname: "pulse1_8g"
        target: "pulse1_8h"
        position: Qt.vector3d(-19.96, 8.72, 22)
        speed: 5.78
    }

    PathCorner {
        targetname: "pulse1_8h"
        target: "pulse1_8i"
        position: Qt.vector3d(-22.14, 8.6, 22)
        speed: 6
    }

    PathCorner {
        targetname: "pulse1_8i"
        target: "pulse1_8a"
        position: Qt.vector3d(-22.14, 18.92, 22)
    }

    InfoTarget {
        targetname: "b2_2"
        position: Qt.vector3d(-22.14, 13.36, 11.6)
    }

    InfoTarget {
        targetname: "b2_1"
        position: Qt.vector3d(-22.14, 16.24, 11.6)
    }

    InfoTarget {
        targetname: "b1_1"
        position: Qt.vector3d(-22.14, 16.24, 22)
    }

    InfoTarget {
        targetname: "b1_2"
        position: Qt.vector3d(-22.14, 13.36, 22)
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-21.24, 17.2, 26.78)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_1"
        lightningEnd: "p1_2"
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 120
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 150
        rendercolor: "#1478c8"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-21.24, 17.2, 26.42)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_2"
        lightningEnd: "p1_3"
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 120
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 150
        rendercolor: "#1478c8"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-21.24, 17.2, 26.06)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_3"
        lightningEnd: "p1_4"
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 120
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 150
        rendercolor: "#1478c8"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-21.24, 17.2, 25.7)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_5"
        lightningEnd: "p1_6"
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 120
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 150
        rendercolor: "#1478c8"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-21.24, 17.2, 25.34)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_6"
        lightningEnd: "p1_7"
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 120
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 150
        rendercolor: "#1478c8"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-20.84, 17.2, 26.78)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_1"
        lightningEnd: "p1_2"
        strikeTime: 10
        boltWidth: 50
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 90
        rendercolor: "#1478c8"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-20.84, 17.2, 26.42)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_2"
        lightningEnd: "p1_3"
        strikeTime: 10
        boltWidth: 50
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 90
        rendercolor: "#1478c8"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-20.84, 17.2, 26.06)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_3"
        lightningEnd: "p1_4"
        strikeTime: 10
        boltWidth: 50
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 90
        rendercolor: "#1478c8"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-20.84, 17.2, 25.7)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_5"
        lightningEnd: "p1_6"
        strikeTime: 10
        boltWidth: 50
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 90
        rendercolor: "#1478c8"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-20.84, 17.2, 25.34)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_6"
        lightningEnd: "p1_7"
        strikeTime: 10
        boltWidth: 50
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 90
        rendercolor: "#1478c8"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-20.84, 17.2, 24.54)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_4"
        lightningEnd: "p1_8"
        strikeTime: 10
        boltWidth: 50
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 90
        rendercolor: "#1478c8"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-21.24, 17.2, 24.54)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_4"
        lightningEnd: "p1_8"
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 120
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 150
        rendercolor: "#1478c8"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-20.84, 17.2, 24.06)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_5"
        lightningEnd: "p1_8"
        strikeTime: 10
        boltWidth: 50
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 90
        rendercolor: "#1478c8"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-21.24, 17.2, 24.06)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_5"
        lightningEnd: "p1_8"
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 120
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 150
        rendercolor: "#1478c8"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-21.24, 17.2, 24.9)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_7"
        lightningEnd: "p1_1"
        strikeTime: 10
        boltWidth: 15
        noiseAmplitude: 120
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 150
        rendercolor: "#1478c8"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-20.84, 17.2, 24.9)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_7"
        lightningEnd: "p1_1"
        strikeTime: 10
        boltWidth: 50
        noiseAmplitude: 50
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 90
        rendercolor: "#1478c8"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-20.44, 17.2, 26.78)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_1"
        lightningEnd: "p1_2"
        strikeTime: 10
        boltWidth: 100
        noiseAmplitude: 70
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 60
        rendercolor: "#14c8aa"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-20.44, 17.2, 26.42)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_2"
        lightningEnd: "p1_3"
        strikeTime: 10
        boltWidth: 100
        noiseAmplitude: 70
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 60
        rendercolor: "#14c8aa"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-20.44, 17.2, 26.06)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_3"
        lightningEnd: "p1_4"
        strikeTime: 10
        boltWidth: 100
        noiseAmplitude: 70
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 60
        rendercolor: "#14c8aa"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-20.44, 17.2, 25.7)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_5"
        lightningEnd: "p1_6"
        strikeTime: 10
        boltWidth: 100
        noiseAmplitude: 70
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 60
        rendercolor: "#14c8aa"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-20.44, 17.2, 25.34)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_6"
        lightningEnd: "p1_7"
        strikeTime: 10
        boltWidth: 100
        noiseAmplitude: 70
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 60
        rendercolor: "#14c8aa"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-20.44, 17.2, 24.54)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_4"
        lightningEnd: "p1_8"
        strikeTime: 10
        boltWidth: 100
        noiseAmplitude: 70
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 60
        rendercolor: "#14c8aa"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-20.44, 17.2, 24.06)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_5"
        lightningEnd: "p1_8"
        strikeTime: 10
        boltWidth: 100
        noiseAmplitude: 70
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 60
        rendercolor: "#14c8aa"
    }

    Beam {
        targetname: "juice"
        position: Qt.vector3d(-20.44, 17.2, 24.9)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "p1_7"
        lightningEnd: "p1_1"
        strikeTime: 10
        boltWidth: 100
        noiseAmplitude: 70
        textureScroll: 35
        framestart: 0
        framerate: 10
        renderamt: 60
        rendercolor: "#14c8aa"
    }

    Beam {
        position: Qt.vector3d(-20.72, 15.44, 19.5)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "b1_2"
        lightningEnd: "b1_1"
        strikeTime: 2
        boltWidth: 15
        noiseAmplitude: 30
        textureScroll: 35
        framestart: 0
        framerate: 30
        renderamt: 80
        rendercolor: "#ff9b05"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(-20.72, 15.44, 19.02)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "b1_2"
        lightningEnd: "b1_1"
        strikeTime: 2
        boltWidth: 200
        noiseAmplitude: 10
        textureScroll: 35
        framestart: 0
        framerate: 30
        renderamt: 50
        rendercolor: "#ffff05"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(-20.72, 15.44, 18.54)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "b1_2"
        lightningEnd: "b1_1"
        strikeTime: 2
        boltWidth: 255
        noiseAmplitude: 5
        textureScroll: 45
        framestart: 0
        framerate: 40
        renderamt: 50
        rendercolor: "#ff9b05"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(-20.72, 15.44, 18.06)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "b1_2"
        lightningEnd: "b1_1"
        strikeTime: 2
        boltWidth: 255
        noiseAmplitude: 5
        textureScroll: 75
        framestart: 0
        framerate: 60
        renderamt: 50
        rendercolor: "#ff3705"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(-20.72, 15.44, 8.62)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "b2_2"
        lightningEnd: "b2_1"
        strikeTime: 2
        boltWidth: 200
        noiseAmplitude: 10
        textureScroll: 35
        framestart: 0
        framerate: 30
        renderamt: 50
        rendercolor: "#ffff05"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(-20.72, 15.44, 7.66)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "b2_2"
        lightningEnd: "b2_1"
        strikeTime: 2
        boltWidth: 255
        noiseAmplitude: 5
        textureScroll: 75
        framestart: 0
        framerate: 60
        renderamt: 50
        rendercolor: "#ff3705"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(-20.72, 15.44, 8.14)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "b2_2"
        lightningEnd: "b2_1"
        strikeTime: 2
        boltWidth: 255
        noiseAmplitude: 5
        textureScroll: 45
        framestart: 0
        framerate: 40
        renderamt: 50
        rendercolor: "#ff9b05"
        spawnflags: 1
    }

    Beam {
        position: Qt.vector3d(-20.72, 15.44, 9.1)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "b2_2"
        lightningEnd: "b2_1"
        strikeTime: 2
        boltWidth: 15
        noiseAmplitude: 30
        textureScroll: 35
        framestart: 0
        framerate: 30
        renderamt: 80
        rendercolor: "#ff9b05"
        spawnflags: 1
    }

    // forklifts

    TrackTrain {
        body: map.model_24
        targetname: "forktruck"
        target: "ftruck_1"
        spawnflags: trainRailSpeed
        position: Qt.vector3d(-8.87, 12.43, -7.59)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.5
        height: 0.16
        wheels: 2.5
        sounds: 1
    }

    TrackTrain {
        body: map.model_41
        targetname: "forktruck2"
        target: "ftruck_1"
        spawnflags: trainRailSpeed
        position: Qt.vector3d(-8.87, 12.43, -8.78)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.5
        height: 0.16
        wheels: 2.5
        sounds: 1
    }

    TrackTrain {
        body: map.model_42
        targetname: "forktruck3"
        target: "ftruck_1"
        spawnflags: trainRailSpeed
        position: Qt.vector3d(-8.87, 12.43, -11.29)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.5
        height: 0.16
        wheels: 2.5
        sounds: 1
    }

    PathTrack {
        targetname: "ftruck_1"
        target: "ftruck_2"
        position: Qt.vector3d(-8.76, 12.26, -8.42)
        speed: 0
        message: "barneystep"
    }

    PathTrack {
        targetname: "ftruck_2"
        target: "ftruck_3"
        position: Qt.vector3d(-8.76, 12.26, -10.34)
        speed: 0
    }

    PathTrack {
        targetname: "ftruck_3"
        target: "ftruck_4"
        position: Qt.vector3d(-8.76, 12.26, -17.96)
        speed: 0
        message: "tnnldoor"
        spawnflags: 2
    }

    PathTrack {
        targetname: "ftruck_4"
        target: "ftruck_5"
        position: Qt.vector3d(-8.76, 12.26, -20.04)
        speed: 0
        message: "tnnldoor2"
        spawnflags: 2
    }

    PathTrack {
        targetname: "ftruck_5"
        target: "ftruck_6"
        position: Qt.vector3d(-8.72, 12.26, -23.16)
        speed: 0
    }

    PathTrack {
        targetname: "ftruck_6"
        target: "ftruck_7a"
        position: Qt.vector3d(-8.74, 12.26, -26.18)
        speed: 0
        message: "gate1mm"
        spawnflags: 2
    }

    PathTrack {
        targetname: "ftruck_7a"
        target: "ftruck_7"
        position: Qt.vector3d(-8.74, 12.26, -29.76)
        speed: 0
    }

    PathTrack {
        targetname: "ftruck_7"
        position: Qt.vector3d(-8.74, 12.26, -33.12)
        speed: 0
    }

    // scientist at the door

    Scientist {
        targetname: "walker2"
        position: Qt.vector3d(-23.02, 11.44, 17.1)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    PowerLoader {
        targetname: "loader"
        position: Qt.vector3d(-6.16, 12.4, -23.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "sciwalk1"
        target: "pulldoor"
        position: Qt.vector3d(-20.64, 11.44, 17.1)
        entity: "walker2"
        play: "beatdoor"
        moveTo: 1
        radius: 5.12
        angle: -90
    }

    ScriptedSequence {
        targetname: "pulldoor"
        position: Qt.vector3d(-20.56, 11.44, 16.94)
        entity: "walker2"
        play: "pulldoor"
        moveTo: 1
        radius: 5.12
        angle: -90
    }

    ScriptedSequence {
        targetname: "loader1"
        target: "loader2"
        position: Qt.vector3d(-32, 12.04, -20.96)
        entity: "loader"
        moveTo: 1
        angle: 90
    }

    ScriptedSequence {
        targetname: "loader2"
        position: Qt.vector3d(-32.4, 12.04, -15.8)
        entity: "loader"
        moveTo: 1
        angle: 90
    }

    // crates

    Pushable {
        body: map.model_80
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_81
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_82
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_83
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    // walls

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_43
        targetname: "transition2"
        nextMap: "c0a0d"
        landmark: "c0a0ctod"
    }

    InfoLandmark {
        targetname: "c0a0ctod"
        position: Qt.vector3d(0.21, 14.86, -16.71)
    }

    ChangeLevelTrigger {
        body: map.model_56
        targetname: "transition"
        nextMap: "c0a0b"
        landmark: "c0a0btoc"
    }

    InfoLandmark {
        targetname: "c0a0btoc"
        position: Qt.vector3d(-2.71, 15.28, 1.99)
    }

    PathCorner {
        targetname: "pulse2_2i"
        target: "pulse2_2a"
        position: Qt.vector3d(-22.14, 18.92, 11.6)
    }

    PathCorner {
        targetname: "pulse2_1i"
        target: "pulse2_1a"
        position: Qt.vector3d(-22.14, 18.92, 11.6)
    }

    PathCorner {
        targetname: "pulse2_4i"
        target: "pulse2_4a"
        position: Qt.vector3d(-22.14, 18.92, 11.6)
    }

    PathCorner {
        targetname: "pulse2_3i"
        target: "pulse2_3a"
        position: Qt.vector3d(-22.14, 18.92, 11.6)
    }

    PathCorner {
        targetname: "pulse2_7i"
        target: "pulse2_7a"
        position: Qt.vector3d(-22.14, 18.92, 11.6)
    }

    PathCorner {
        targetname: "pulse2_5i"
        target: "pulse2_5a"
        position: Qt.vector3d(-22.14, 18.92, 11.6)
    }

    PathCorner {
        targetname: "pulse2_8i"
        target: "pulse2_8a"
        position: Qt.vector3d(-22.14, 18.92, 11.6)
    }

    PathCorner {
        targetname: "pulse2_8h"
        target: "pulse2_8i"
        position: Qt.vector3d(-22.14, 8.6, 11.6)
        speed: 6
    }

    PathCorner {
        targetname: "pulse2_4h"
        target: "pulse2_4i"
        position: Qt.vector3d(-22.14, 8.6, 11.6)
        speed: 6
    }

    PathCorner {
        targetname: "pulse2_6h"
        target: "pulse2_6i"
        position: Qt.vector3d(-22.14, 8.6, 11.6)
        speed: 6
    }

    PathCorner {
        targetname: "pulse2_7h"
        target: "pulse2_7i"
        position: Qt.vector3d(-22.14, 8.6, 11.6)
        speed: 6
    }

    PathCorner {
        targetname: "pulse2_5h"
        target: "pulse2_5i"
        position: Qt.vector3d(-22.14, 8.6, 11.6)
        speed: 6
    }

    PathCorner {
        targetname: "pulse2_2h"
        target: "pulse2_2i"
        position: Qt.vector3d(-22.14, 8.6, 11.6)
        speed: 6
    }

    PathCorner {
        targetname: "pulse2_3h"
        target: "pulse2_3i"
        position: Qt.vector3d(-22.14, 8.6, 11.6)
        speed: 6
    }

    PathCorner {
        targetname: "pulse2_1h"
        target: "pulse2_1i"
        position: Qt.vector3d(-22.14, 8.6, 11.6)
        speed: 6
    }

    Message {
        targetname: "cr10"
        position: Qt.vector3d(-25.67, 12.72, -19.17)
        message: "CR28"
        spawnflags: 1
    }

    Message {
        targetname: "cr12"
        position: Qt.vector3d(-25.35, 12.72, -19.17)
        message: "CR30"
        spawnflags: 1
    }

    Message {
        targetname: "cr11"
        position: Qt.vector3d(-25.51, 12.72, -19.17)
        message: "CR29"
        spawnflags: 1
    }

    Message {
        targetname: "cr13"
        position: Qt.vector3d(-25.19, 12.72, -19.17)
        message: "CR31"
        spawnflags: 1
    }

    Message {
        targetname: "cr14"
        position: Qt.vector3d(-25.03, 12.72, -19.17)
        message: "CR32"
        spawnflags: 1
    }

    Message {
        targetname: "cr15"
        position: Qt.vector3d(-24.87, 12.72, -19.17)
        message: "CR33"
        spawnflags: 1
    }

    Message {
        targetname: "cr16"
        position: Qt.vector3d(-24.71, 12.72, -19.17)
        message: "CR34"
        spawnflags: 1
    }

    Player {
        id: player
        position: Qt.vector3d(-2.52, 13.97, 1.12)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }
}
