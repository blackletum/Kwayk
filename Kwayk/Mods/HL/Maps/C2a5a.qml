import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Surface Tension"
    skyname: "cliff"
    sounds: 1

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a5a/maps/lightmap.png")
    }

    Assets.C2a5a_map {
        id: map
    }

    Assets.C2a5a_map_hull0 {
        id: hull
    }

    Assets.C2a5a_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a5a/meshes/solid_0_hull0_mesh.mesh")
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-60, 180, 0)
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        delay: 1
        spawnflags: 4
        mins: Qt.vector3d(-0.75, -3.86, -5.86)
        maxs: Qt.vector3d(-0.09, -3.82, -5.66)
    }

    Breakable {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        delay: 1
        spawnflags: 1
        mins: Qt.vector3d(-0.75, -3.86, -5.52)
        maxs: Qt.vector3d(-0.09, -3.82, -5.2)
    }

    Breakable {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        delay: 1
        spawnflags: 1
        mins: Qt.vector3d(-0.74, -3.84, -5.04)
        maxs: Qt.vector3d(-0.1, -3.8, -4.88)
    }

    Breakable {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        delay: 1
        spawnflags: 4
        mins: Qt.vector3d(-0.75, -3.86, -6.36)
        maxs: Qt.vector3d(-0.09, -3.82, -6.04)
    }

    Breakable {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        delay: 1
        spawnflags: 4
        mins: Qt.vector3d(-0.78, -3.82, -7.04)
        maxs: Qt.vector3d(-0.06, -3.78, -6.88)
    }

    Breakable {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        delay: 1
        spawnflags: 4
        mins: Qt.vector3d(-0.78, -3.78, -7.44)
        maxs: Qt.vector3d(-0.06, -3.74, -7.24)
    }

    Breakable {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        delay: 1
        spawnflags: 2
        mins: Qt.vector3d(-0.79, -3.72, -7.92)
        maxs: Qt.vector3d(-0.05, -3.68, -7.56)
    }

    Breakable {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        delay: 1
        spawnflags: 4
        mins: Qt.vector3d(-0.75, -3.78, -4.32)
        maxs: Qt.vector3d(-0.09, -3.74, -4)
    }

    Breakable {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        delay: 1
        spawnflags: 1
        mins: Qt.vector3d(-0.74, -3.74, -3.76)
        maxs: Qt.vector3d(-0.1, -3.7, -3.6)
    }

    Sentry {
        position: Qt.vector3d(-1.44, 3.52, -2.08)
        eulerRotation: Qt.vector3d(0, -3, 0)
        spawnflags: 32
    }

    HumanGrunt {
        position: Qt.vector3d(-5.68, 3.68, 6.8)
        eulerRotation: Qt.vector3d(0, -3, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(1.44, -3.52, 0.48)
        eulerRotation: Qt.vector3d(0, -3, 0)
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    HumanGrunt {
        position: Qt.vector3d(-1.76, -3.65, 8.8)
        eulerRotation: Qt.vector3d(0, -15, 0)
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

    Player {
        id: player
        position: Qt.vector3d(-4.8, 8.36, -10.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_17
        targetname: "xxx"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        mins: Qt.vector3d(-3.4, 3.6, 19.2)
        maxs: Qt.vector3d(-3.08, 3.72, 19.4)
    }

    Ladder {
        brush: map.model_18
        mins: Qt.vector3d(-3.33, -3.36, 19.26)
        maxs: Qt.vector3d(-3.08, 3.6, 19.42)
    }

    Wall {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    HumanGrunt {
        position: Qt.vector3d(-0.88, 3.68, -11.2)
        eulerRotation: Qt.vector3d(0, -166, 0)
    }

    RpgclipItem {
        position: Qt.vector3d(-2.72, -3.52, 16.48)
    }

    RpgItem {
        position: Qt.vector3d(-2.4, -3.52, 15.76)
        eulerRotation: Qt.vector3d(0, 59, 0)
    }

    RpgclipItem {
        position: Qt.vector3d(-2.88, -3.52, 15.44)
        eulerRotation: Qt.vector3d(0, 129, 0)
    }

    Healthkit {
        position: Qt.vector3d(-2.88, -3.36, 16.08)
    }

    Door {
        body: map.model_20
        targetname: "met_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.6
        lip: 0.4
        wait: -1
        movesnd: 6
        stopsnd: 7
        spawnflags: 4
        mins: Qt.vector3d(-1.76, -3.68, 11.52)
        maxs: Qt.vector3d(-1.6, -2.08, 13.28)
    }

    Door {
        body: map.model_21
        targetname: "met_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.6
        lip: -0.52
        wait: -1
        spawnflags: 12
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-1.72, -3.2, 12.28)
        maxs: Qt.vector3d(-1.64, -2.64, 13.12)
    }

    OnceTrigger {
        body: map.model_22
        target: "met_door"
    }

    Door {
        body: map.model_23
        targetname: "met_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.32
        wait: -1
        movesnd: 6
        spawnflags: 4
        mins: Qt.vector3d(-1.76, -3.68, 13.44)
        maxs: Qt.vector3d(-1.6, -2.08, 14.88)
    }

    Door {
        body: map.model_24
        targetname: "met_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: -0.36
        wait: -1
        spawnflags: 12
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-1.72, -3.2, 13.6)
        maxs: Qt.vector3d(-1.64, -2.64, 14.36)
    }

    MultipleTrigger {
        body: map.model_25
        target: "met_door"
    }

    OnceTrigger {
        body: map.model_26
        target: "met_door"
    }

    Wall {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 8000
        material: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.36, -3.68, 16.78)
        maxs: Qt.vector3d(-2.72, -2.72, 16.8)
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

    Breakable {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-1.12, 6.96, -11.44)
        maxs: Qt.vector3d(-0.96, 7.12, -9.92)
    }

    Breakable {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-2.8, 3.37, -16.88)
        maxs: Qt.vector3d(-1.88, 3.53, -15.92)
    }

    PushTrigger {
        brush: map.model_34
        movedir: Qt.vector3d(0.6691, 0, -0.7431)
        speed: 0.5
        delay: 2
        spawnflags: 2
        mins: Qt.vector3d(-3.04, 3.52, -16.96)
        maxs: Qt.vector3d(-1.92, 3.68, -16)
    }

    Breakable {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(0.16, -2.52, -14.4)
        maxs: Qt.vector3d(0.46, -2.36, -12.66)
    }

    Breakable {
        body: map.model_36
        targetname: "above_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-1.12, 3.28, -1.76)
        maxs: Qt.vector3d(0.08, 3.52, -0.16)
    }

    Breakable {
        body: map.model_37
        targetname: "above_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(0, 3.28, -0.16)
        maxs: Qt.vector3d(0.08, 3.52, 0.96)
    }

    OnceTrigger {
        body: map.model_38
        target: "slide_1"
    }

    MultiManager {
        targetname: "slide_1"
        position: Qt.vector3d(0.28, -3.48, -2.04)
        targets: [{ name: "above_3", delay: 10 }, { name: "above_2", delay: 1 }, { name: "above_1", delay: 0 }]
    }

    Breakable {
        body: map.model_39
        targetname: "above_3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(2.08, 3.4, 12.8)
        maxs: Qt.vector3d(2.56, 3.64, 14.92)
    }

    Breakable {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.27, 3.44, -11.84)
        maxs: Qt.vector3d(-0.08, 3.53, -11.4)
    }

    Breakable {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4.32, 3.44, 5.92)
        maxs: Qt.vector3d(-4.24, 3.53, 6.76)
    }

    Breakable {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.34, 3.44, 10.28)
        maxs: Qt.vector3d(0.38, 3.53, 10.8)
    }

    Breakable {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(2.04, 3.44, 13.6)
        maxs: Qt.vector3d(2.1, 3.53, 13.8)
    }

    AmbientGeneric {
        position: Qt.vector3d(3.84, -1.12, 2.08)
        message: "ambience/wind1.wav"
        looped: true
        health: 3
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(0.64, -2.72, 5.28)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 8
        spawnflags: 8
    }

    Breakable {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.36, 3.45, -5.68)
        maxs: Qt.vector3d(-3.28, 3.53, -4.72)
    }

    Breakable {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 8
        spawnflags: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-2.88, 7.84, 18.12)
        maxs: Qt.vector3d(-2.28, 8.01, 18.52)
    }

    Wall {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    EnvSound {
        position: Qt.vector3d(0.16, 9.04, 13.68)
        radius: 1.28
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(-1.52, 9.04, -10.64)
        radius: 1.28
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(-2.64, 8.4, -10.64)
        radius: 1.28
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(-0.96, 8.4, 13.68)
        radius: 1.28
        roomtype: 5
    }

    ChangeLevelTrigger {
        body: map.model_47
        nextMap: "c2a5b"
        landmark: "c2a5b"
    }

    InfoLandmark {
        targetname: "c2a5b"
        position: Qt.vector3d(-8.24, 8.4, 11.88)
    }

    InfoLandmark {
        targetname: "c2a5a"
        position: Qt.vector3d(-7.6, 8.4, -8)
    }

    ChangeLevelTrigger {
        body: map.model_48
        nextMap: "c2a5x"
        landmark: "c2a5a"
    }

    Cockroach {
        position: Qt.vector3d(-15.52, 8.12, -5.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-15.58, 8.12, -5.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-15.42, 8.12, -5.86)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-12.52, 8.12, -8.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(-12.9, 8.12, -7.98)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-2.88, -3.68, 11.68)
        maxs: Qt.vector3d(-2.24, -3.2, 12.32)
    }

    Breakable {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-3.36, -3.68, 12.32)
        maxs: Qt.vector3d(-2.72, -2.72, 12.96)
    }

    Breakable {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(-0.16, -3.68, 12)
        maxs: Qt.vector3d(0.48, -3.2, 12.64)
    }

    OnceTrigger {
        body: map.model_53
        target: "fade"
    }

    TrackTrain {
        body: map.model_54
        targetname: "plane"
        target: "plane1"
        position: Qt.vector3d(15.28, 1.44, -14.53)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 30
        height: 0.04
        wheels: 0.5
        bank: 15
        volume: 10
        spawnflags: 8
    }

    PathTrack {
        targetname: "plane1"
        target: "plane2"
        position: Qt.vector3d(15.36, 0, -20.48)
        speed: 30
    }

    AmbientGeneric {
        targetname: "plane"
        position: Qt.vector3d(-0.48, 7.04, -10.56)
        message: "ambience/jetflyby1.wav"
        soundLength: 7.7
        health: 10
        spawnflags: 56
    }

    PathTrack {
        targetname: "plane2"
        target: "plane3"
        position: Qt.vector3d(0, 8.32, 35.84)
        message: "plane_disappear"
        speed: 2
    }

    OnceTrigger {
        body: map.model_55
        target: "plane"
    }

    Apache {
        targetname: "apache"
        target: "apache_p1"
        position: Qt.vector3d(-20.24, -5.76, 30.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 12
    }

    PathCorner {
        targetname: "apache_p2"
        target: "apache_p3"
        position: Qt.vector3d(12.96, -0.64, 3.2)
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_56
        target: "apache"
    }

    PathCorner {
        targetname: "apache_p1"
        target: "apache_p2"
        position: Qt.vector3d(-20.24, -6.72, 30.96)
    }

    PathCorner {
        targetname: "apache_p3"
        target: "apache_p2"
        position: Qt.vector3d(9.44, 1.92, 29.6)
    }

    Render {
        targetname: "plane_disappear"
        target: "plane"
        position: Qt.vector3d(-0.64, 8.32, 39.04)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    OnceTrigger {
        body: map.model_57
        target: "apache"
    }

    PathTrack {
        targetname: "plane3"
        position: Qt.vector3d(0, 8.32, 39.2)
        message: "plane_disappear"
        netname: "plane_disappear"
        speed: 26
    }

    Headcrab {
        position: Qt.vector3d(-1.44, 8.24, 13.68)
        eulerRotation: Qt.vector3d(0, -96, 0)
        spawnflags: 3
    }

    OnceTrigger {
        body: map.model_58
        target: "grunt_1"
    }

    Trigger {
        body: map.model_59
    }

    RpgclipItem {
        position: Qt.vector3d(-2.88, -3.52, 15.76)
        eulerRotation: Qt.vector3d(0, 129, 0)
    }

    Breakable {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(-3.36, -3.68, 12.96)
        maxs: Qt.vector3d(-2.72, -3.2, 13.6)
    }

    LoadSaved {
        targetname: "fade"
        position: Qt.vector3d(4.96, -9.92, -4.16)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 20
        duration: 1
        loadtime: 1
    }

    Illusionary {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Trigger {
        body: map.model_65
    }

    HumanGrunt {
        position: Qt.vector3d(0.8, -3.68, 13.44)
        eulerRotation: Qt.vector3d(0, -90, 0)
        weapons: 8
        spawnflags: 3
    }

    InfoDecal {
        position: Qt.vector3d(-0.48, 1.12, -13.12)
        source: "decals/_blood1.png"
    }

    HumanGruntDead {
        position: Qt.vector3d(-0.88, 1.12, -13.2)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Healthkit {
        position: Qt.vector3d(-1.36, 1.12, -13.04)
    }

    Healthkit {
        position: Qt.vector3d(-1.76, 1.12, -13.28)
    }

    GlockclipItem {
        position: Qt.vector3d(-2.16, 1.12, -13.04)
    }

    Battery {
        position: Qt.vector3d(0.64, -3.68, -11.52)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(-2.4, -3.52, 12.64)
        eulerRotation: Qt.vector3d(0, 129, 0)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(-2.56, -3.52, 12.96)
        eulerRotation: Qt.vector3d(0, 129, 0)
    }

    Trigger {
        body: map.model_66
    }

    Wall {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_68
        mins: Qt.vector3d(-4.54, 5.84, 19.27)
        maxs: Qt.vector3d(-4.3, 8.08, 19.43)
    }

    Wall {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_70
        targetname: "xxx"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        mins: Qt.vector3d(-4.62, 8.08, 19.21)
        maxs: Qt.vector3d(-4.3, 8.2, 19.41)
    }

    MusicTarget {
        position: Qt.vector3d(-7.68, 8.4, -8.32)
        health: 11
        radius: 1.28
    }
}
