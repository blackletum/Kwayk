import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "On A Rail"
    skyname: "night"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a2e/maps/lightmap.png")
    }

    Assets.C2a2e_map {
        id: map
    }

    Assets.C2a2e_map_hull0 {
        id: hull
    }

    Assets.C2a2e_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a2e/meshes/solid_0_hull0_mesh.mesh")
    }

    PathTrack {
        targetname: "c2a2eII7"
        target: "blocktrack"
        position: Qt.vector3d(-9.16, -6.44, 5.76)
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 1
        mins: Qt.vector3d(8.64, -5.28, 12.43)
        maxs: Qt.vector3d(9.28, -4.64, 13.07)
    }

    Breakable {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 125
        material: 1
        mins: Qt.vector3d(8.96, -5.28, 11.81)
        maxs: Qt.vector3d(10.03, -4.16, 12.88)
    }

    Breakable {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(9.24, -5.28, 9.72)
        maxs: Qt.vector3d(10.31, -4.8, 10.79)
    }

    HumanGrunt {
        position: Qt.vector3d(1.28, -5.24, 13.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(5.8, -5.24, 16.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(9.72, -5.24, 12.96)
        eulerRotation: Qt.vector3d(0, 45, 0)
        weapons: 10
    }

    PathTrack {
        targetname: "c2a2eII6"
        target: "c2a2eII7"
        position: Qt.vector3d(-10.44, -6.44, 5.12)
    }

    PathTrack {
        targetname: "c2a2eII5"
        target: "c2a2eII6"
        position: Qt.vector3d(-11.08, -6.44, 3.84)
    }

    PathTrack {
        targetname: "c2a2eII4"
        target: "c2a2eII5"
        position: Qt.vector3d(-11.08, -6.44, -10.72)
    }

    PathTrack {
        targetname: "c2a2eII3"
        target: "c2a2eII4"
        position: Qt.vector3d(-10.44, -6.44, -12)
    }

    PathTrack {
        targetname: "c2a2e22"
        target: "c2a2eII3"
        position: Qt.vector3d(-9.16, -6.44, -12.64)
        spawnflags: 1
    }

    PathTrack {
        targetname: "c2a2eII1"
        target: "c2a2eII2a"
        position: Qt.vector3d(17.12, -6.44, -12.64)
    }

    PathTrack {
        targetname: "c2a2e17"
        target: "c2a2e18"
        position: Qt.vector3d(-11.08, -6.44, -17.28)
    }

    PathTrack {
        targetname: "c2a2e16"
        target: "c2a2e17"
        position: Qt.vector3d(-10.44, -6.44, -16)
    }

    PathTrack {
        targetname: "c2a2e15"
        target: "c2a2e16"
        position: Qt.vector3d(-9.16, -6.44, -15.36)
    }

    PathTrack {
        targetname: "c2a2e18"
        position: Qt.vector3d(-11.08, -6.44, -25.44)
    }

    PathTrack {
        targetname: "c2a2e19"
        target: "c2a2e8"
        position: Qt.vector3d(-10.44, -6.44, -33.12)
    }

    PathTrack {
        targetname: "c2a2e8"
        target: "c2a2e9a"
        position: Qt.vector3d(-9.16, -6.44, -33.76)
    }

    PathTrack {
        targetname: "c2a2e9"
        target: "c2a2e10"
        position: Qt.vector3d(18.36, -6.44, -33.76)
        spawnflags: 1
    }

    PathTrack {
        targetname: "c2a2e10"
        target: "c2a2e11"
        position: Qt.vector3d(19.64, -6.44, -33.12)
    }

    PathTrack {
        targetname: "c2a2e11"
        target: "c2a2e12"
        position: Qt.vector3d(20.28, -6.44, -31.84)
    }

    PathTrack {
        targetname: "c2a2e12"
        target: "c2a2e13"
        position: Qt.vector3d(20.28, -6.44, -17.28)
    }

    PathTrack {
        targetname: "c2a2e13"
        target: "c2a2e14"
        position: Qt.vector3d(19.64, -6.44, -16)
    }

    PathTrack {
        targetname: "c2a2e14"
        target: "c2a2e15"
        position: Qt.vector3d(18.36, -6.44, -15.36)
        message: "z3train3mm"
    }

    PathTrack {
        targetname: "c2a2e5"
        target: "c2a2e6"
        position: Qt.vector3d(-17.84, -6.44, -31.84)
    }

    PathTrack {
        targetname: "c2a2e6"
        target: "c2a2e7"
        position: Qt.vector3d(-17.2, -6.44, -33.12)
    }

    PathTrack {
        targetname: "c2a2e7"
        target: "c2a2e8"
        position: Qt.vector3d(-15.92, -6.44, -33.76)
    }

    PathTrack {
        targetname: "z2track3l2"
        target: "z2track3a"
        position: Qt.vector3d(-0.64, -6.44, -15.36)
    }

    AmbientGeneric {
        position: Qt.vector3d(10.24, -6.04, 5.76)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(10.8, -6.04, 5.76)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(9.84, -6.04, 5.76)
        radius: 0.32
        roomtype: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.44, -6.04, 5.76)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(-1, -6.04, 5.76)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-0.04, -6.04, 5.76)
        radius: 0.32
        roomtype: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(5.08, -6.04, -12.64)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(4.52, -6.04, -12.64)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(5.48, -6.04, -12.64)
        radius: 0.32
        roomtype: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(5.12, -6.04, -15.36)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(4.56, -6.04, -15.36)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(5.52, -6.04, -15.36)
        radius: 0.32
        roomtype: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(15.52, -6.04, -15.36)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(16.08, -6.04, -15.36)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(15.12, -6.04, -15.36)
        radius: 0.32
        roomtype: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(15.52, -6.04, -12.64)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(16.08, -6.04, -12.64)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(15.12, -6.04, -12.64)
        radius: 0.32
        roomtype: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(15.52, -6.04, -33.76)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(16.08, -6.04, -33.76)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(15.12, -6.04, -33.76)
        radius: 0.32
        roomtype: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(5.12, -6.04, -33.76)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(4.56, -6.04, -33.76)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(5.52, -6.04, -33.76)
        radius: 0.32
        roomtype: 4
    }

    Illusionary {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(12.62, -5.96, -30.24)
        maxs: Qt.vector3d(12.84, -5.8, -30.02)
    }

    Breakable {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(13.14, -5.96, -30.24)
        maxs: Qt.vector3d(13.44, -5.8, -30.02)
    }

    Breakable {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(12.72, -5.72, -30.26)
        maxs: Qt.vector3d(12.98, -5.56, -30)
    }

    Breakable {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(13.12, -6.2, -30.26)
        maxs: Qt.vector3d(13.4, -6.04, -29.98)
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(14.02, -5.96, -30.24)
        maxs: Qt.vector3d(14.24, -5.8, -30.02)
    }

    Breakable {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(14.54, -5.96, -30.24)
        maxs: Qt.vector3d(14.84, -5.8, -30.02)
    }

    Breakable {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(14.12, -5.72, -30.26)
        maxs: Qt.vector3d(14.38, -5.56, -30)
    }

    Breakable {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 2
        material: 1
        mins: Qt.vector3d(14.52, -6.2, -30.26)
        maxs: Qt.vector3d(14.8, -6.04, -29.98)
    }

    HumanGrunt {
        target: "z2grunt4"
        position: Qt.vector3d(12.16, -4.44, -20.08)
        eulerRotation: Qt.vector3d(0, 54, 0)
        weapons: 5
    }

    HurtTrigger {
        body: map.model_18
        dmg: 20
        damagetype: 256
    }

    HurtTrigger {
        body: map.model_19
        dmg: 20
        damagetype: 256
    }

    PathTrack {
        targetname: "c2a2e4"
        target: "c2a2e5"
        position: Qt.vector3d(-17.84, -6.44, -1.36)
    }

    PathTrack {
        targetname: "c2a2e3"
        target: "c2a2e4"
        position: Qt.vector3d(-18.48, -6.44, -0.08)
    }

    PathTrack {
        targetname: "c2a2e2"
        target: "c2a2e3"
        position: Qt.vector3d(-19.76, -6.44, 0.56)
    }

    Wall {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-20, -5.56, -21.8)
        message: "ambience/pumper.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_24
        dmg: 20
        damagetype: 256
    }

    PathTrack {
        targetname: "c2a2e1"
        target: "c2a2e2"
        position: Qt.vector3d(-26.72, -6.44, 0.56)
        altpath: "z2track5a"
    }

    InfoLandmark {
        targetname: "c2a2dc2a2e"
        position: Qt.vector3d(-22.92, -4.8, 0.56)
    }

    ChangeLevelTrigger {
        body: map.model_25
        nextMap: "c2a2d"
        landmark: "c2a2dc2a2e"
    }

    PathTrack {
        targetname: "c2a2eII8"
        target: "c2a2eII9"
        position: Qt.vector3d(16.56, -6.44, 5.76)
        spawnflags: 1
    }

    PathTrack {
        targetname: "c2a2eII9"
        target: "c2a2eII10"
        position: Qt.vector3d(17.84, -6.44, 6.4)
    }

    PathTrack {
        targetname: "c2a2eII10"
        target: "c2a2eII11"
        position: Qt.vector3d(18.48, -6.44, 7.68)
        altpath: "z3trackend2"
    }

    EnvSound {
        position: Qt.vector3d(18.48, -5.76, 19.04)
        radius: 0.32
        roomtype: 19
    }

    AmbientGeneric {
        position: Qt.vector3d(18.48, -5.76, 18.76)
        message: "ambience/wind2.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    PathTrack {
        targetname: "trainlift1-2"
        position: Qt.vector3d(18.48, -6.44, 20.32)
        netname: "trainlift2mm"
    }

    PathTrack {
        targetname: "c2a2eII11"
        target: "trainlift1-2"
        position: Qt.vector3d(18.48, -6.44, 18.84)
    }

    Player {
        id: player
        position: Qt.vector3d(17.16, -5.96, 5.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Train {
        body: map.model_26
        targetname: "floathumanlift"
        target: "floathumanlift1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.2
        movesnd: 6
        stopsnd: 3
        volume: 0.85
        mins: Qt.vector3d(13.48, -6.44, 15.2)
        maxs: Qt.vector3d(14.68, -4.84, 16.96)
    }

    PathTrack {
        targetname: "floathumanlift1"
        target: "floathumanlift2"
        position: Qt.vector3d(14.08, -5.64, 16.08)
        spawnflags: 1
    }

    PathTrack {
        targetname: "floathumanlift2"
        target: "floathumanlift1"
        position: Qt.vector3d(14.08, 0.16, 16.08)
        spawnflags: 1
    }

    Button {
        body: map.model_27
        target: "floathumanlift"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        delay: 0.5
        spawnflags: 1
        mins: Qt.vector3d(13.44, -5.76, 16.04)
        maxs: Qt.vector3d(13.48, -5.56, 16.16)
    }

    Illusionary {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_29
        mins: Qt.vector3d(16.16, -4.04, 18.16)
        maxs: Qt.vector3d(16.2, 6.24, 18.48)
    }

    Illusionary {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultiManager {
        targetname: "trainlift2mm"
        position: Qt.vector3d(17.88, -6.2, 20.32)
        targets: [{ name: "trainlift2", delay: 0 }]
    }

    EnvSound {
        position: Qt.vector3d(18.48, -5.76, 18.08)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(16.28, 0.16, 20.36)
        radius: 0.32
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(16.96, 0.16, 20.36)
        radius: 0.32
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(16.28, -3.12, 20.36)
        radius: 0.32
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(16.96, -3.12, 20.36)
        radius: 0.32
        roomtype: 19
    }

    PathTrack {
        targetname: "trainlift2-2"
        target: "timetrain1"
        position: Qt.vector3d(18.48, 4.84, 20.32)
    }

    PathTrack {
        targetname: "timetrain1"
        target: "timetrain2"
        position: Qt.vector3d(18.48, 4.84, 16.68)
        message: "gruntlift"
    }

    PathTrack {
        targetname: "timetrain4"
        target: "timetrain5"
        position: Qt.vector3d(20.4, 4.8, 5.24)
        altpath: "z3track3m"
        spawnflags: 4
    }

    PathTrack {
        targetname: "timetrain3"
        target: "timetrain4"
        position: Qt.vector3d(19.12, 4.8, 5.88)
    }

    PathTrack {
        targetname: "timetrain2"
        target: "timetrain3"
        position: Qt.vector3d(18.48, 4.8, 7.16)
        altpath: "z3trackend2"
    }

    PathTrack {
        targetname: "timetrain5"
        target: "timetrain6"
        position: Qt.vector3d(33.04, 4.8, 5.24)
        altpath: "z3track3m"
        spawnflags: 4
    }

    PathTrack {
        targetname: "timetrain6"
        target: "timetrain7"
        position: Qt.vector3d(34.32, 4.8, 4.6)
    }

    PathTrack {
        targetname: "timetrain7"
        target: "timetrain8"
        position: Qt.vector3d(34.96, 4.8, 3.32)
        altpath: "z3trackend2"
    }

    PathTrack {
        targetname: "train22"
        target: "train23"
        position: Qt.vector3d(34.96, 4.8, 3.32)
    }

    InfoLandmark {
        targetname: "c2a2ec2a2f"
        position: Qt.vector3d(26.76, 5.24, 5.24)
    }

    ChangeLevelTrigger {
        body: map.model_33
        nextMap: "c2a2f"
        landmark: "c2a2ec2a2f"
    }

    Illusionary {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        position: Qt.vector3d(16.88, 5.76, 12.12)
        message: "ambience/rotormachine.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(16.88, 5.76, 13.64)
        message: "ambience/rotormachine.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(18.48, 5.48, 15.88)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(18.48, 5.48, 19.52)
        message: "ambience/wind2.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(18.48, 5.48, 16.84)
        radius: 0.32
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(16.96, 5.76, 20.32)
        radius: 0.32
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(16.28, 5.76, 20.32)
        radius: 0.32
        roomtype: 17
    }

    HurtTrigger {
        body: map.model_35
        dmg: 20
        damagetype: 256
    }

    Door {
        body: map.model_36
        targetname: "closed"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lockedSound: 2
        mins: Qt.vector3d(3.88, -5.28, 17.24)
        maxs: Qt.vector3d(5.8, -3.84, 17.28)
    }

    Breakable {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 1
        mins: Qt.vector3d(4.8, -5.28, 15.52)
        maxs: Qt.vector3d(5.44, -4.64, 16.16)
    }

    Breakable {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 1
        mins: Qt.vector3d(4.16, -5.28, 15.52)
        maxs: Qt.vector3d(4.8, -4.64, 16.16)
    }

    Illusionary {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_40
        mins: Qt.vector3d(6.24, -6.28, 13.72)
        maxs: Qt.vector3d(6.28, -5.28, 14.04)
    }

    AlienSlave {
        position: Qt.vector3d(4.24, -6.28, -29.56)
        eulerRotation: Qt.vector3d(0, -26, 0)
        spawnflags: 1
    }

    AlienSlave {
        position: Qt.vector3d(5.2, -6.28, -28.52)
        eulerRotation: Qt.vector3d(0, -10, 0)
        spawnflags: 1
    }

    AlienSlave {
        position: Qt.vector3d(6.08, -6.28, -29.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    AlienSlave {
        position: Qt.vector3d(7.76, -6.28, -28.6)
        eulerRotation: Qt.vector3d(0, 25, 0)
        spawnflags: 1
    }

    HealthCharger {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(9.72, -5.96, -30)
        maxs: Qt.vector3d(10.04, -5.48, -29.92)
    }

    ArmorCharger {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(10.64, -4.2, -19.08)
        maxs: Qt.vector3d(10.96, -3.72, -19)
    }

    HumanGrunt {
        position: Qt.vector3d(10.4, -4.44, -17.56)
        eulerRotation: Qt.vector3d(0, -85, 0)
        weapons: 8
    }

    Breakable {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 1
        spawnobject: 19
        mins: Qt.vector3d(15.24, -4.52, -22.92)
        maxs: Qt.vector3d(15.88, -3.88, -22.28)
    }

    Breakable {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 45
        material: 1
        mins: Qt.vector3d(15.24, -4.52, -23.68)
        maxs: Qt.vector3d(15.88, -3.88, -23.04)
    }

    HealthCharger {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(11.04, -4.96, 11.68)
        maxs: Qt.vector3d(11.12, -4.48, 12)
    }

    Breakable {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 45
        material: 1
        spawnobject: 19
        mins: Qt.vector3d(16.36, -0.6, 14.96)
        maxs: Qt.vector3d(17, 0.04, 15.6)
    }

    Breakable {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 1
        spawnobject: 1
        mins: Qt.vector3d(15.12, -0.6, 20.64)
        maxs: Qt.vector3d(15.76, 0.04, 21.28)
    }

    Breakable {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 1
        mins: Qt.vector3d(15.96, -0.6, 20.96)
        maxs: Qt.vector3d(16.6, 0.04, 21.6)
    }

    InfoTarget {
        targetname: "boxarc1b"
        position: Qt.vector3d(19.48, 5.64, 13.64)
    }

    Laser {
        targetname: "boxarc2"
        position: Qt.vector3d(17.04, 5.52, 12.2)
        source: "sprites/plasma.png"
        frameCount: 3
        laserTarget: "boxarc2b"
        damage: 50
        width: 20
        noiseAmplitude: 350
        textureScroll: 35
        framestart: 0
        renderamt: 255
        rendercolor: "#1478c8"
        spawnflags: 112
    }

    InfoTarget {
        targetname: "boxarc2b"
        position: Qt.vector3d(19.48, 5.64, 11.52)
    }

    Laser {
        targetname: "boxarc1"
        position: Qt.vector3d(17.04, 5.52, 13.84)
        source: "sprites/plasma.png"
        frameCount: 3
        laserTarget: "boxarc1b"
        damage: 50
        width: 20
        noiseAmplitude: 350
        textureScroll: 35
        framestart: 0
        renderamt: 255
        rendercolor: "#1478c8"
        spawnflags: 112
    }

    Breakable {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 1
        spawnobject: 13
        mins: Qt.vector3d(14.96, 4.96, 20.84)
        maxs: Qt.vector3d(15.6, 5.6, 21.48)
    }

    Breakable {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 1
        spawnobject: 7
        mins: Qt.vector3d(15.2, 4.96, 19.04)
        maxs: Qt.vector3d(15.84, 5.6, 19.68)
    }

    Breakable {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        material: 1
        mins: Qt.vector3d(15.68, 4.96, 20.04)
        maxs: Qt.vector3d(16.32, 5.6, 20.68)
    }

    AmbientGeneric {
        targetname: "siloguardgunwav"
        position: Qt.vector3d(0.74, -4.78, 10.42)
        message: "ambience/biggun1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 56
    }

    HumanGrunt {
        position: Qt.vector3d(-1.1, -5.28, 10.46)
        eulerRotation: Qt.vector3d(0, 88, 0)
        triggerCondition: 4
        triggerTarget: "siloguardgun"
        spawnflags: 16
    }

    Tank {
        body: map.model_52
        targetname: "siloguardgun"
        target: "siloguardgunwav"
        position: Qt.vector3d(-0.44, -4.72, 10.46)
        eulerRotation: Qt.vector3d(0, -90, 0)
        yawrate: 45
        yawrange: 35
        pitchrate: 45
        pitchrange: 20
        firerate: 4
        spritescale: 0.75
        persistence: 3
        yawtolerance: 15
        pitchtolerance: 5
        bullet: 3
        firespread: 1
        barrel: 0.56
        spriteflash: "sprites/muzzleflash2.png"
        flashFrames: 2
        spawnflags: 3
        mins: Qt.vector3d(-0.27, -0.18, -0.58)
        maxs: Qt.vector3d(0.27, 0.17, 0.35)
    }

    Button {
        body: map.model_53
        target: "floathumanlift"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        delay: 0.5
        spawnflags: 1
        mins: Qt.vector3d(13.44, 0.08, 16.04)
        maxs: Qt.vector3d(13.48, 0.28, 16.16)
    }

    Button {
        body: map.model_54
        target: "floathumanlift"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        delay: 1.5
        spawnflags: 1
        mins: Qt.vector3d(14.88, -5.76, 14.88)
        maxs: Qt.vector3d(14.92, -5.56, 15)
    }

    Healthkit {
        position: Qt.vector3d(-20.36, -6.28, -19.2)
    }

    Breakable {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        spawnobject: 19
        mins: Qt.vector3d(16.32, -6.28, 11.52)
        maxs: Qt.vector3d(16.96, -5.64, 12.16)
    }

    Illusionary {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_57
        mins: Qt.vector3d(14.64, -7.68, 15.28)
        maxs: Qt.vector3d(14.68, -6.28, 15.6)
    }

    TripmineMine {
        position: Qt.vector3d(11.64, -4.68, -23.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TripmineMine {
        position: Qt.vector3d(12.4, -4.68, -23.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    RotatingDoor {
        body: map.model_58
        targetname: "c2a2eII8"
        position: Qt.vector3d(7.52, -5.94, 6.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 50
        speed: 25
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        spawnflags: 674
    }

    HumanGrunt {
        position: Qt.vector3d(-18.96, -6.26, -22.92)
        eulerRotation: Qt.vector3d(0, 88, 0)
        triggerCondition: 4
        triggerTarget: "trackguardrocket"
        spawnflags: 16
    }

    TankRocket {
        body: map.model_59
        targetname: "trackguardrocket"
        target: "trackguardrocketsound"
        position: Qt.vector3d(-18.96, -5.72, -22.04)
        eulerRotation: Qt.vector3d(0, 180, 0)
        yawrate: 20
        yawrange: 30
        pitchrate: 0
        pitchrange: 0
        firerate: 1
        spritescale: 3
        persistence: 1
        yawtolerance: 5
        pitchtolerance: 15
        firespread: 2
        barrel: 0.52
        spritesmoke: "sprites/steam1.png"
        smokeFrames: 16
        spawnflags: 3
        mins: Qt.vector3d(-0.18, -0.2, -0.41)
        maxs: Qt.vector3d(0.15, 0.27, 0.24)
    }

    SatchelItem {
        position: Qt.vector3d(14.08, -7.68, 16.08)
    }

    HumanGruntDead {
        position: Qt.vector3d(10.04, -6.2, -24.32)
        eulerRotation: Qt.vector3d(0, 64, 0)
    }

    InfoDecal {
        position: Qt.vector3d(10.13, -6.28, -23.99)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.72, -5.75, -25.04)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.1, -6.28, -24.99)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.75, -5.55, -23.76)
        source: "decals/_bloodhand5.png"
    }

    AlienSlave {
        position: Qt.vector3d(8.24, -6.28, -21.4)
        eulerRotation: Qt.vector3d(0, -5, 0)
        spawnflags: 1
    }

    AlienSlave {
        position: Qt.vector3d(7.76, -6.28, -20.96)
        eulerRotation: Qt.vector3d(0, -5, 0)
        spawnflags: 1
    }

    Headcrab {
        position: Qt.vector3d(9.64, -4.12, -24.12)
        eulerRotation: Qt.vector3d(0, -87, 0)
        spawnflags: 2
    }

    Headcrab {
        position: Qt.vector3d(9.64, -4.12, -24.64)
        eulerRotation: Qt.vector3d(0, -87, 0)
        spawnflags: 2
    }

    Door {
        body: map.model_60
        targetname: "headcrabpush"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 2
        lip: 0.75
        wait: 4
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(9.28, -4.16, -25.04)
        maxs: Qt.vector3d(9.36, -3.4, -23.76)
    }

    OnceTrigger {
        body: map.model_61
        target: "headcrabpush"
    }

    Breakable {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        spawnobject: 19
        mins: Qt.vector3d(16.32, -6.28, 12.2)
        maxs: Qt.vector3d(16.96, -5.64, 12.84)
    }

    HumanGrunt {
        position: Qt.vector3d(15.44, -4.04, 20.32)
        eulerRotation: Qt.vector3d(0, -95, 0)
        spawnflags: 3
    }

    HumanGrunt {
        position: Qt.vector3d(16, -0.48, 19.64)
        eulerRotation: Qt.vector3d(0, -124, 0)
        spawnflags: 3
    }

    TripmineMine {
        position: Qt.vector3d(21.28, 5.28, 4.28)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    TripmineMine {
        position: Qt.vector3d(21.96, 5.28, 4.28)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    PathTrack {
        targetname: "blocktrack"
        target: "c2a2eII8"
        position: Qt.vector3d(6.56, -6.44, 5.76)
    }

    TripmineMine {
        position: Qt.vector3d(-18.64, -5.88, -23.76)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    TripmineMine {
        position: Qt.vector3d(-14.56, -5.88, -34.72)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-14.12, -5.47, -34.8)
        source: "decals/_graf001.png"
    }

    RotatingDoor {
        body: map.model_63
        targetname: "blocktrack1"
        position: Qt.vector3d(14.64, -5.98, -32.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 50
        speed: 25
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        spawnflags: 674
    }

    RotatingDoor {
        body: map.model_64
        targetname: "blocktrack1"
        position: Qt.vector3d(5.68, -5.98, -11.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 50
        speed: 25
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        spawnflags: 674
    }

    PathTrack {
        targetname: "c2a2eII2a"
        target: "c2a2e22"
        position: Qt.vector3d(6.88, -6.44, -12.64)
    }

    MultiManager {
        targetname: "liftgatesmm"
        position: Qt.vector3d(10.94, -3.98, -18.96)
        targets: [{ name: "c2a2e22", delay: 0 }, { name: "c2a2e9", delay: 0 }, { name: "blocktrack1", delay: 0 }]
    }

    PathTrack {
        targetname: "c2a2e9a"
        target: "c2a2e9"
        position: Qt.vector3d(13.24, -6.44, -33.76)
    }

    MultiManager {
        targetname: "z3train3mm"
        position: Qt.vector3d(17, -6.04, -13.08)
        targets: [{ name: "2traingrunt", delay: 0 }, { name: "z3train3", delay: 0.1 }]
    }

    InfoDecal {
        position: Qt.vector3d(-11.99, -5.7, -25.8)
        source: "decals/_explos.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.99, -5.7, -23.2)
        source: "decals/_explos.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12, -5.7, -20.48)
        source: "decals/_explos.png"
    }

    Breakable {
        body: map.model_65
        targetname: "tnt3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        explodemagnitude: 200
        spawnflags: 1
        mins: Qt.vector3d(-12.12, -5.92, -20.72)
        maxs: Qt.vector3d(-12, -5.48, -20.24)
    }

    Breakable {
        body: map.model_66
        targetname: "tnt2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        explodemagnitude: 200
        spawnflags: 1
        mins: Qt.vector3d(-12.12, -5.92, -23.44)
        maxs: Qt.vector3d(-12, -5.48, -22.96)
    }

    Breakable {
        body: map.model_67
        targetname: "tnt1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        explodemagnitude: 100
        spawnflags: 1
        mins: Qt.vector3d(-12.12, -5.92, -26.04)
        maxs: Qt.vector3d(-12, -5.48, -25.56)
    }

    OnceTrigger {
        body: map.model_68
        target: "plunge"
    }

    MultiManager {
        targetname: "tntmm"
        position: Qt.vector3d(-9.92, -5.04, -28.2)
        targets: [{ name: "tnt3", delay: 3 }, { name: "tnt2", delay: 2 }, { name: "tnt1", delay: 1 }]
    }

    AmbientGeneric {
        targetname: "siloguardgunwav2"
        position: Qt.vector3d(5.88, -5.82, 8.64)
        message: "ambience/biggun1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 56
    }

    TankControls {
        brush: map.model_69
        target: "biggun"
        mins: Qt.vector3d(6.92, -6.28, 8.28)
        maxs: Qt.vector3d(7, -5.76, 8.96)
    }

    Healthkit {
        position: Qt.vector3d(7.28, -6.25, 9.56)
    }

    HumanGrunt {
        targetname: "plungeguy"
        position: Qt.vector3d(-9.44, -6.28, -27)
        eulerRotation: Qt.vector3d(0, 45, 0)
        weapons: 3
        spawnflags: 2
    }

    ScriptedSequence {
        targetname: "plunge"
        target: "tntmm"
        position: Qt.vector3d(-10.04, -6.28, -28.28)
        entity: "plungeguy"
        play: "plunger"
        moveTo: 2
        radius: 5.12
        angle: 169
        spawnflags: 96
    }

    TrackTrain {
        body: map.model_70
        targetname: "z3train2"
        target: "c2a2e2"
        globalname: "zone3train2"
        position: Qt.vector3d(36.66, 1.4, -34.95)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2.5
        height: 0.3
        wheels: 0.5
        dmg: 1000
        sounds: 6
        volume: 10
    }

    TrackTrain {
        body: map.model_71
        targetname: "z3train3"
        target: "c2a2eII1"
        globalname: "zone3train3"
        position: Qt.vector3d(29.46, 1.4, -34.95)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2.5
        height: 0.3
        wheels: 0.5
        dmg: 1000
        sounds: 6
        volume: 10
    }

    Trigger {
        body: map.model_72
    }

    Trigger {
        body: map.model_73
    }

    MultiManager {
        targetname: "boxarcmm"
        position: Qt.vector3d(18.24, 5.6, 13)
        targets: [{ name: "boxarczap2", delay: 2 }, { name: "boxarczap1", delay: 0 }, { name: "boxarcmm2", delay: 4.5 }, { name: "boxarc2#1", delay: 4 }, { name: "boxarc2", delay: 2 }, { name: "boxarc1#1", delay: 1.5 }, { name: "boxarc1", delay: 0 }]
    }

    MultiManager {
        targetname: "boxarcmm2"
        position: Qt.vector3d(18.48, 5.6, 13)
        targets: [{ name: "boxarczap2", delay: 2 }, { name: "boxarczap1", delay: 0 }, { name: "boxarcmm", delay: 4.5 }, { name: "boxarc2#1", delay: 4 }, { name: "boxarc2", delay: 2 }, { name: "boxarc1#1", delay: 1.5 }, { name: "boxarc1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "boxarczap1"
        position: Qt.vector3d(17.08, 5.76, 13.56)
        message: "debris/zap1.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "boxarczap2"
        position: Qt.vector3d(17.04, 5.76, 11.96)
        message: "debris/zap1.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 18
    }

    Button {
        body: map.model_74
        target: "c2a2eII8"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.45
        lip: -0.05
        wait: -1
        sounds: 9
        mins: Qt.vector3d(-1.27, -4.62, 11.83)
        maxs: Qt.vector3d(-1.21, -4.6, 11.93)
    }

    TankControls {
        brush: map.model_75
        target: "biggun"
        mins: Qt.vector3d(6.48, -6.28, 8.28)
        maxs: Qt.vector3d(6.92, -5.76, 8.36)
    }

    RotatingButton {
        body: map.model_76
        target: "liftgatesmm"
        position: Qt.vector3d(9.89, -4.06, -17.55)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 35
        wait: 0
        sounds: 24
        spawnflags: 96
        mins: Qt.vector3d(-0.03, -0.02, -0.01)
        maxs: Qt.vector3d(0.03, 0.14, 0.01)
    }

    Wall {
        body: map.model_77
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Shooter {
        targetname: "siloguardgunwav2"
        position: Qt.vector3d(6.53, -6, 8.49)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 1
        count: 1
        speed: 1
        variance: 0.15
        life: 1
        shot: Shell {
            hull: Qt.resolvedUrl("../Assets/models/shell/meshes/studio_0_mesh.mesh")

            Assets.Shell {}
        }
    }

    Tank {
        body: map.model_78
        targetname: "biggun"
        target: "siloguardgunwav2"
        position: Qt.vector3d(6.7, -5.87, 8.67)
        eulerRotation: Qt.vector3d(0, 96, 0)
        yawrate: 120
        yawrange: 75
        pitchrate: 120
        pitchrange: 10
        firerate: 10
        spritescale: 0.5
        bullet_damage: 12
        persistence: 3
        yawtolerance: 15
        pitchtolerance: 5
        bullet: 3
        firespread: 1
        barrel: 0.75
        barrely: 0
        barrelz: 0
        spriteflash: "sprites/muzzleflash2.png"
        flashFrames: 2
        spawnflags: 32
        mins: Qt.vector3d(-0.24, -0.07, -0.75)
        maxs: Qt.vector3d(0.24, 0.18, 0.23)
    }

    Wall {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TrackChange {
        body: map.model_80
        targetname: "trainlift2"
        position: Qt.vector3d(18.48, -1.5, 20.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        toptrack: "trainlift2-2"
        bottomtrack: "trainlift1-2"
        train: "z3train3"
        angle: 900
        height: 11.24
        speed: 0.5
        movesnd: 8
        stopsnd: 4
        spawnflags: 10
        mins: Qt.vector3d(-1.28, -6.14, -1.28)
        maxs: Qt.vector3d(1.28, 6.3, 1.28)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(20.72, -0.36, 20.32)
    }

    OnceTrigger {
        body: map.model_81
        target: "boxarcmm"
    }

    Trigger {
        body: map.model_82
    }

    MonsterMaker {
        targetname: "2traingrunt"
        position: Qt.vector3d(17.12, -5.56, -12.64)
        eulerRotation: Qt.vector3d(0, 17, 0)
        monstertype: "monster_human_grunt"
        monsterComponent: HumanGrunt {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    Breakable {
        body: map.model_83
        target: "crateexpl3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(14.88, -0.6, 15.72)
        maxs: Qt.vector3d(15.52, 0.04, 16.36)
    }

    Explosion {
        targetname: "crateexpl3"
        position: Qt.vector3d(15.2, -0.28, 16.04)
        magnitude: 150
    }

    Shooter {
        targetname: "crateexpl3"
        position: Qt.vector3d(15.2, -0.28, 16.04)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 4
        variance: 0.55
        life: 1
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Breakable {
        body: map.model_84
        target: "crateexpl3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(14.88, -0.6, 16.36)
        maxs: Qt.vector3d(15.52, 0.04, 17)
    }

    Explosion {
        targetname: "crateexpl3"
        position: Qt.vector3d(15.2, -0.28, 16.68)
        magnitude: 150
    }

    Shooter {
        targetname: "crateexpl3"
        position: Qt.vector3d(15.2, -0.28, 16.68)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 4
        variance: 0.55
        life: 1
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Breakable {
        body: map.model_85
        target: "crateexpl3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(14.88, -0.6, 15.08)
        maxs: Qt.vector3d(15.52, 0.04, 15.72)
    }

    Explosion {
        targetname: "crateexpl3"
        position: Qt.vector3d(15.2, -0.28, 15.4)
        magnitude: 150
    }

    Shooter {
        targetname: "crateexpl3"
        position: Qt.vector3d(15.2, -0.28, 15.4)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 4
        variance: 0.55
        life: 1
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Breakable {
        body: map.model_86
        target: "crateexpl3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(14.88, 0.04, 16.16)
        maxs: Qt.vector3d(15.52, 0.68, 16.8)
    }

    Explosion {
        targetname: "crateexpl3"
        position: Qt.vector3d(15.2, 0.36, 16.48)
        magnitude: 150
    }

    Shooter {
        targetname: "crateexpl3"
        position: Qt.vector3d(15.2, 0.36, 16.48)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 4
        variance: 0.55
        life: 1
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Breakable {
        body: map.model_87
        target: "crateexpl3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(14.88, 0.04, 15.32)
        maxs: Qt.vector3d(15.52, 0.68, 15.96)
    }

    Explosion {
        targetname: "crateexpl3"
        position: Qt.vector3d(15.2, 0.36, 15.64)
        magnitude: 150
    }

    Shooter {
        targetname: "crateexpl3"
        position: Qt.vector3d(15.2, 0.36, 15.64)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 4
        variance: 0.55
        life: 1
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    PathCorner {
        targetname: "z2grunt4"
        target: "z2grunt401"
        position: Qt.vector3d(14.48, -4.12, -22.64)
    }

    PathCorner {
        targetname: "z2grunt401"
        target: "z2grunt402"
        position: Qt.vector3d(12.16, -4.12, -22.64)
    }

    PathCorner {
        targetname: "z2grunt402"
        target: "z2grunt403"
        position: Qt.vector3d(12.16, -4.12, -18.12)
    }

    PathCorner {
        targetname: "z2grunt403"
        target: "z2grunt404"
        position: Qt.vector3d(10.36, -4.12, -18.12)
    }

    PathCorner {
        targetname: "z2grunt404"
        target: "z2grunt405"
        position: Qt.vector3d(12.16, -4.12, -18.12)
    }

    PathCorner {
        targetname: "z2grunt405"
        target: "z2grunt406"
        position: Qt.vector3d(12.16, -4.12, -22.64)
    }
}
