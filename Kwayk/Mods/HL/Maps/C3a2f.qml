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
        value: Qt.resolvedUrl("../Assets/maps/c3a2f/maps/lightmap.png")
    }

    Assets.C3a2f_map {
        id: map
    }

    Assets.C3a2f_map_hull0 {
        id: hull
    }

    Assets.C3a2f_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c3a2f/meshes/solid_0_hull0_mesh.mesh")
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_2
        mins: Qt.vector3d(9.84, -17.88, 2.32)
        maxs: Qt.vector3d(9.88, -13.28, 2.64)
    }

    PathCorner {
        targetname: "p1"
        target: "p2"
        position: Qt.vector3d(0, -16.88, 0)
        wait: 3
    }

    PathCorner {
        targetname: "p2"
        target: "p1"
        position: Qt.vector3d(0, -19.12, 0)
        wait: 2
    }

    Train {
        body: map.model_3
        target: "p1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.2
        dmg: 300
        mins: Qt.vector3d(-3.04, -18.32, -3.04)
        maxs: Qt.vector3d(3.04, -18.24, 3.04)
    }

    Rotating {
        body: map.model_4
        position: Qt.vector3d(0, -18.56, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 30
        fanfriction: 20
        dmg: 300
        volume: 10
        spawnflags: 1
    }

    Button {
        body: map.model_5
        target: "hatch1b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lip: 0.02
        wait: -1
        sounds: 9
        mins: Qt.vector3d(0.28, -17.42, -5.76)
        maxs: Qt.vector3d(0.36, -17.34, -5.74)
    }

    Rotating {
        body: map.model_6
        position: Qt.vector3d(0, -18.56, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 30
        fanfriction: 20
        dmg: 300
        volume: 10
        spawnflags: 3
    }

    Button {
        body: map.model_7
        target: "hatch1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lip: 0.02
        wait: -1
        sounds: 9
        mins: Qt.vector3d(0.28, -17.42, 5.74)
        maxs: Qt.vector3d(0.36, -17.34, 5.76)
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.32, -17.16, 0)
        message: "ambience/labdrone2.wav"
        looped: true
        health: 10
        volstart: 10
        fadein: 2
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.32, -17.36, 0)
        message: "ambience/pounder.wav"
        looped: true
        health: 8
        volstart: 8
        fadein: 2
        spawnflags: 1
    }

    ChangeLevelTrigger {
        body: map.model_9
        nextMap: "c3a2c"
        landmark: "c3a2_cf"
    }

    InfoLandmark {
        targetname: "c3a2_cf"
        position: Qt.vector3d(9.84, -17.84, 2.8)
    }

    ChangeLevelTrigger {
        body: map.model_10
        nextMap: "c3a2c"
        landmark: "c3a2_cf2"
    }

    Player {
        id: player
        position: Qt.vector3d(10.64, -17.44, 0.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TeleportTrigger {
        body: map.model_11
        target: "d02a"
    }

    InfoDecal {
        position: Qt.vector3d(8.96, -17.4, 2.96)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        position: Qt.vector3d(8.96, -17.76, 4.22)
        source: "decals/_scorch2.png"
    }

    ScientistDead {
        position: Qt.vector3d(9.72, -17.92, -0.2)
        eulerRotation: Qt.vector3d(0, -122, 0)
        pose: 1
        modelBody: -1
    }

    AmbientGeneric {
        position: Qt.vector3d(8.84, -17.36, -1.12)
        message: "ambience/techamb2.wav"
        looped: true
        health: 7
        volstart: 9
        fadein: 2
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(6.88, -17.36, -1.12)
        message: "ambience/techamb2.wav"
        looped: true
        health: 7
        volstart: 9
        fadein: 2
        spawnflags: 2
    }

    Breakable {
        body: map.model_12
        target: "c3a2f_mon01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        mins: Qt.vector3d(8, -17.04, -1.18)
        maxs: Qt.vector3d(8.48, -16.72, -0.92)
    }

    Light {
        targetname: "c3a2f_mon01"
        position: Qt.vector3d(8.24, -16.9, -1.02)
        style: 32
    }

    Light {
        targetname: "c3a2f_mon02"
        position: Qt.vector3d(7.76, -16.9, -1.02)
        style: 33
    }

    Light {
        targetname: "c3a2f_mon03"
        position: Qt.vector3d(7.28, -16.9, -1.02)
        style: 34
    }

    Breakable {
        body: map.model_13
        target: "c3a2f_mon03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        mins: Qt.vector3d(7.04, -17.04, -1.18)
        maxs: Qt.vector3d(7.52, -16.72, -0.92)
    }

    Breakable {
        body: map.model_14
        target: "c3a2f_mon02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        mins: Qt.vector3d(7.52, -17.04, -1.18)
        maxs: Qt.vector3d(8, -16.72, -0.92)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    HurtTrigger {
        body: map.model_16
        dmg: 80
        damagetype: 262144
        mins: Qt.vector3d(5.84, -19.16, 1.56)
        maxs: Qt.vector3d(8.92, -18.88, 4.44)
    }

    Ladder {
        brush: map.model_17
        mins: Qt.vector3d(6.36, -19.16, 1.48)
        maxs: Qt.vector3d(6.68, -16.64, 1.52)
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_19
        target: "c3a2f_mon04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        mins: Qt.vector3d(7.52, -17.4, 5.22)
        maxs: Qt.vector3d(8, -16.96, 5.24)
    }

    Breakable {
        body: map.model_20
        target: "c3a2f_mon05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        mins: Qt.vector3d(8, -17.4, 5.22)
        maxs: Qt.vector3d(8.48, -16.96, 5.24)
    }

    Light {
        targetname: "c3a2f_mon05"
        position: Qt.vector3d(8.24, -17.18, 5.12)
        style: 35
    }

    Light {
        targetname: "c3a2f_mon04"
        position: Qt.vector3d(7.76, -17.18, 5.12)
        style: 36
    }

    Healthkit {
        position: Qt.vector3d(6.28, -17.44, 4.8)
    }

    GaussclipItem {
        position: Qt.vector3d(6.64, -17.44, 4.8)
        eulerRotation: Qt.vector3d(0, -60, 0)
    }

    GaussclipItem {
        position: Qt.vector3d(7, -17.44, 4.8)
        eulerRotation: Qt.vector3d(0, -134, 0)
    }

    Spark {
        targetname: "c3a2f_mon03"
        position: Qt.vector3d(7.28, -16.92, -1.04)
        maxDelay: 3
        spawnflags: 32
    }

    Spark {
        targetname: "c3a2f_mon02"
        position: Qt.vector3d(7.76, -16.92, -1.04)
        maxDelay: 10
        spawnflags: 32
    }

    Spark {
        targetname: "c3a2f_mon01"
        position: Qt.vector3d(8.24, -16.92, -1.04)
        maxDelay: 7
        spawnflags: 32
    }

    Spark {
        targetname: "c3a2f_mon05"
        position: Qt.vector3d(8.24, -17.2, 5.2)
        maxDelay: 3
        spawnflags: 32
    }

    Spark {
        targetname: "c3a2f_mon04"
        position: Qt.vector3d(7.76, -17.2, 5.2)
        maxDelay: 5
        spawnflags: 32
    }

    Sprite {
        position: Qt.vector3d(-6.28, -17.36, 0)
        source: "sprites/exit1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Sprite {
        position: Qt.vector3d(0, -17.37, 0)
        source: "sprites/enter1.png"
        frameCount: 25
        framerate: 40
        rendermode: 5
        renderamt: 128
        rendercolor: "#000000"
        renderfx: 2
    }

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_22
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        lockedSound: 2
        mins: Qt.vector3d(-7.32, -17.92, -0.48)
        maxs: Qt.vector3d(-7.28, -16.96, 0.48)
    }

    Trigger {
        body: map.model_23
    }

    InfoLandmark {
        targetname: "c3a2_fc"
        position: Qt.vector3d(-6.56, -17.84, -4.16)
    }

    InfoLandmark {
        targetname: "c3a2_cf2"
        position: Qt.vector3d(-6.56, -17.84, -3.04)
    }

    TeleportDestination {
        targetname: "d08a"
        position: Qt.vector3d(-6.56, -17.92, -3.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_24
        nextMap: "c3a2c"
        landmark: "c3a2_fc"
    }

    MultipleTrigger {
        body: map.model_25
        target: "tele01f_mm"
        wait: 4
    }

    TeleportTrigger {
        body: map.model_26
        target: "d01b"
        delay: 2
        master: "tele01f_ms"
    }

    Fade {
        targetname: "tele_fade"
        position: Qt.vector3d(-6.68, -17.24, 0.52)
        rendercolor: "#00ff00"
        renderamt: 255
        holdtime: 0
        duration: 1
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "tele_sound1"
        position: Qt.vector3d(-6.92, -17.24, 0.52)
        message: "debris/beamstart8.wav"
        soundLength: 1.3
        health: 10
        volstart: 10
        spawnflags: 49
    }

    MultiSource {
        targetname: "tele10_ms"
        position: Qt.vector3d(-6.08, -17.48, -0.88)
    }

    MultiManager {
        targetname: "tele01f_mm"
        position: Qt.vector3d(-6.32, -17.48, -0.88)
        targets: [{ name: "tele01f_ms", delay: 0.2 }, { name: "tele01f_ms#1", delay: 0.3 }, { name: "tele_fade", delay: 0.1 }, { name: "tele_sound1", delay: 0 }]
    }

    TeleportDestination {
        targetname: "d01b"
        position: Qt.vector3d(-6.28, -17.4, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TeleportDestination {
        targetname: "d02a"
        position: Qt.vector3d(-6.56, -17.92, -4.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Water {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        skin: -3
        fogColor: "#295100"
        fogDensity: 0.3
        mins: Qt.vector3d(-4.64, -19.84, -4.64)
        maxs: Qt.vector3d(4.64, -19.36, 4.8)
    }

    HurtTrigger {
        body: map.model_28
        dmg: 90
        damagetype: 262144
        mins: Qt.vector3d(-4.64, -19.84, -4.64)
        maxs: Qt.vector3d(4.64, -19.4, 4.8)
    }

    Water {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#295100"
        fogDensity: 0.3
        mins: Qt.vector3d(5.76, -19.2, 1.44)
        maxs: Qt.vector3d(8.96, -18.84, 4.48)
    }

    Door {
        body: map.model_30
        targetname: "hatch1b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.1
        lip: 0.34
        wait: -1
        movesnd: 3
        stopsnd: 8
        mins: Qt.vector3d(-0.42, -17.28, 0.86)
        maxs: Qt.vector3d(0.42, -16.64, 1.08)
    }

    Door {
        body: map.model_31
        targetname: "hatch1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.1
        lip: 0.34
        wait: -1
        movesnd: 3
        stopsnd: 8
        mins: Qt.vector3d(-0.42, -17.92, 0.86)
        maxs: Qt.vector3d(0.42, -17.28, 1.08)
    }

    Door {
        body: map.model_32
        targetname: "hatch1b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.1
        lip: 0.34
        wait: -1
        movesnd: 3
        stopsnd: 8
        mins: Qt.vector3d(-0.42, -17.28, -1.08)
        maxs: Qt.vector3d(0.42, -16.64, -0.86)
    }

    Door {
        body: map.model_33
        targetname: "hatch1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.1
        lip: 0.34
        wait: -1
        movesnd: 3
        stopsnd: 8
        mins: Qt.vector3d(-0.42, -17.92, -1.08)
        maxs: Qt.vector3d(0.42, -17.28, -0.86)
    }

    InfoDecal {
        position: Qt.vector3d(9.32, -17.92, -0.84)
        source: "decals/_247.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.76, -17.92, -0.32)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.95, -17.92, 0.23)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.64, -17.92, 0.1)
        source: "decals/_blood8.png"
    }

    InfoDecal {
        position: Qt.vector3d(10.21, -17.92, 0.18)
        source: "decals/_blood8.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.01, -17.92, -0.66)
        source: "decals/_blood8.png"
    }

    InfoDecal {
        position: Qt.vector3d(9.45, -17.57, -1.24)
        source: "decals/_littleman.png"
    }
}
