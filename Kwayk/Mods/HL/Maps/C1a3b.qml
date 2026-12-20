import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "'We've Got Hostiles'"
    skyname: "dusk"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a3b/maps/lightmap.png")
    }

    Assets.C1a3b_map {
        id: map
    }

    Assets.C1a3b_map_hull0 {
        id: hull
    }

    Assets.C1a3b_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a3b/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(8.96, 6.88, -1.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-45, 0, 0)
    }

    InfoLandmark {
        targetname: "lm_c1a3_bc"
        position: Qt.vector3d(16.08, 3.36, 9.68)
    }

    ChangeLevelTrigger {
        body: map.model_4
        nextMap: "c1a3c"
        landmark: "lm_c1a3_bc"
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(8.48, 6.4, 2.88)
        maxs: Qt.vector3d(9.12, 7.52, 3.52)
    }

    Breakable {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(7.84, 6.4, 2.88)
        maxs: Qt.vector3d(8.48, 7.52, 3.52)
    }

    Breakable {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(12.64, 6.4, 7.2)
        maxs: Qt.vector3d(13.28, 7.52, 7.84)
    }

    Breakable {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(10.96, 6.4, 3.04)
        maxs: Qt.vector3d(11.6, 7.52, 3.68)
    }

    Breakable {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(6.08, 6.4, 6.56)
        maxs: Qt.vector3d(6.72, 7.52, 7.2)
    }

    Breakable {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(10.96, 6.4, 3.68)
        maxs: Qt.vector3d(11.6, 7.52, 4.32)
    }

    Breakable {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(5.44, 6.4, 1.28)
        maxs: Qt.vector3d(6.08, 7.52, 1.92)
    }

    Breakable {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(5.44, 6.4, 0.64)
        maxs: Qt.vector3d(6.08, 7.52, 1.28)
    }

    Breakable {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(12.96, 6.4, -2.08)
        maxs: Qt.vector3d(13.6, 7.52, -1.44)
    }

    Breakable {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(12.96, 6.4, -2.72)
        maxs: Qt.vector3d(13.6, 7.52, -2.08)
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_17
        mins: Qt.vector3d(16.04, 1.28, 9.12)
        maxs: Qt.vector3d(16.08, 6.56, 9.44)
    }

    MultipleTrigger {
        body: map.model_18
        target: "c1a3_mortar01"
        wait: 5
    }

    MortarField {
        body: map.model_19
        targetname: "c1a3_mortar01"
        control: 1
        count: 3
        spread: 1.28
        mins: Qt.vector3d(3.2, 15.84, 2.8)
        maxs: Qt.vector3d(12.88, 17.28, 6.48)
    }

    MultipleTrigger {
        body: map.model_20
        target: "c1a3_mortar02"
        wait: 5
    }

    MortarField {
        body: map.model_21
        targetname: "c1a3_mortar02"
        control: 1
        count: 3
        spread: 1.28
        mins: Qt.vector3d(6.8, 15.84, 8.64)
        maxs: Qt.vector3d(27.04, 17.28, 16.32)
    }

    MultipleTrigger {
        body: map.model_22
        target: "c1a3_mortar03"
        wait: 5
        delay: 3
    }

    MortarField {
        body: map.model_23
        targetname: "c1a3_mortar03"
        control: 1
        count: 3
        spread: 1.28
        mins: Qt.vector3d(13.04, 15.84, -3.64)
        maxs: Qt.vector3d(17.16, 17.28, 6.48)
    }

    MultipleTrigger {
        body: map.model_24
        target: "c1a3_mortar04"
        wait: 5
        delay: 2
    }

    MortarField {
        body: map.model_25
        targetname: "c1a3_mortar04"
        control: 1
        count: 3
        spread: 1.28
        mins: Qt.vector3d(13.28, 15.84, 8.24)
        maxs: Qt.vector3d(14.72, 17.28, 10.4)
    }

    OnceTrigger {
        body: map.model_26
        target: "c1a3_eleblast_mm"
    }

    InfoTarget {
        targetname: "a_2"
        position: Qt.vector3d(22.52, 18.08, 13.66)
    }

    PathCorner {
        targetname: "os3b"
        target: "os3c"
        position: Qt.vector3d(15.24, 11.52, -1.94)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    PathCorner {
        targetname: "os2"
        target: "os3a"
        position: Qt.vector3d(15.24, 17.04, -19.77)
        eulerRotation: Qt.vector3d(0, 180, 0)
        speed: 5
    }

    PathCorner {
        targetname: "os4"
        target: "os5"
        position: Qt.vector3d(15.56, 16.72, 11.59)
        eulerRotation: Qt.vector3d(0, 180, -10)
        speed: 5
    }

    PathCorner {
        targetname: "os5"
        target: "os6"
        position: Qt.vector3d(-1.76, 17.04, 28.87)
        eulerRotation: Qt.vector3d(0, 90, -20)
        speed: 5
    }

    PathCorner {
        targetname: "os1"
        target: "os2"
        position: Qt.vector3d(-0.64, 17.04, -27.52)
        eulerRotation: Qt.vector3d(0, -90, -10)
        speed: 5
    }

    HumanGrunt {
        netname: "c1a3_squad4"
        position: Qt.vector3d(7.04, 6.72, 9.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 32
    }

    Breakable {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(8.48, 6.4, 10.24)
        maxs: Qt.vector3d(9.12, 7.52, 10.88)
    }

    Breakable {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(7.68, 6.4, 10.24)
        maxs: Qt.vector3d(8.32, 7.52, 10.88)
    }

    Breakable {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(13.28, 6.4, 7.2)
        maxs: Qt.vector3d(13.92, 7.52, 7.84)
    }

    Breakable {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(18.24, 6.4, 6.4)
        maxs: Qt.vector3d(18.88, 7.52, 7.04)
    }

    Breakable {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(18.88, 6.4, 6.4)
        maxs: Qt.vector3d(19.52, 7.52, 7.04)
    }

    MultipleTrigger {
        body: map.model_32
        target: "c1a3_mortar02"
        wait: 5
        delay: 3
    }

    Glow {
        position: Qt.vector3d(8.48, 9.2, -1.36)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(6.48, 9.2, -1.36)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(6.48, 9.2, -2.96)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Explosion {
        targetname: "c1a3_eleblast"
        position: Qt.vector3d(9.84, 0.16, -1.6)
        magnitude: 100
        spawnflags: 1
    }

    MultiManager {
        targetname: "c1a3_eleblast_mm"
        position: Qt.vector3d(10.16, 0, -2.32)
        targets: [{ name: "c1a3_blight06#3", delay: 2.8 }, { name: "c1a3_blight06#2", delay: 2.3 }, { name: "c1a3_blight05#3", delay: 2.5 }, { name: "c1a3_blight05#2", delay: 2 }, { name: "c1a3_eleblast2", delay: 2 }, { name: "c1a3_elespark", delay: 2 }, { name: "c1a3_eleshake", delay: 0.2 }, { name: "c1a3_blight06#1", delay: 0.6 }, { name: "c1a3_blight06", delay: 0.1 }, { name: "c1a3_blight05#1", delay: 0.5 }, { name: "c1a3_blight05", delay: 0 }, { name: "c1a3_eleblast", delay: 0 }]
    }

    Light {
        targetname: "c1a3_blight05"
        position: Qt.vector3d(10.4, 1.28, -1.92)
        style: 32
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Light {
        targetname: "c1a3_blight06"
        position: Qt.vector3d(10.4, 1.08, -1.92)
        style: 33
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Shake {
        targetname: "c1a3_eleshake"
        position: Qt.vector3d(10.24, 0.24, -2.4)
        amplitude: 10
        frequency: 128
        duration: 4
        radius: 5
        spawnflags: 1
    }

    Spark {
        targetname: "c1a3_elespark"
        position: Qt.vector3d(10.24, 5.84, -2.56)
        maxDelay: 1
        spawnflags: 32
    }

    Spark {
        targetname: "c1a3_elespark"
        position: Qt.vector3d(10.24, 0.8, -1.28)
        maxDelay: 5
        spawnflags: 32
    }

    Explosion {
        targetname: "c1a3_eleblast2"
        position: Qt.vector3d(9.84, 0.16, -2.24)
        magnitude: 100
        spawnflags: 1
    }

    EnvSound {
        position: Qt.vector3d(9.12, 6.88, -1.92)
        radius: 1.28
    }

    PathCorner {
        targetname: "lift02c"
        target: "lift02b"
        position: Qt.vector3d(10.24, 6.08, -1.92)
        spawnflags: 1
    }

    PathCorner {
        targetname: "lift02a"
        target: "lift02b"
        position: Qt.vector3d(10.24, -0.08, -1.92)
    }

    ChangeLevelTrigger {
        body: map.model_33
        targetname: "c1a3b_changelevel"
        nextMap: "c1a3a"
        landmark: "lm_c1a3_ab"
    }

    PathCorner {
        targetname: "lift02b"
        target: "lift02c"
        position: Qt.vector3d(10.24, 2.48, -1.92)
    }

    MultiManager {
        targetname: "lift02_mmbottom"
        position: Qt.vector3d(10.88, 0.48, -2.16)
        targets: [{ name: "c1a3_liftdoor03", delay: 0 }, { name: "c1a3_lift02", delay: 1 }]
    }

    Button {
        body: map.model_34
        target: "lift02_mmbottom"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 10
        sounds: 9
        delay: 2
        spawnflags: 1
        mins: Qt.vector3d(11.04, 0.44, -1.96)
        maxs: Qt.vector3d(11.08, 0.52, -1.88)
    }

    InfoLandmark {
        targetname: "lm_c1a3_ab"
        position: Qt.vector3d(10.96, 2.48, -2.64)
    }

    Train {
        body: map.model_35
        targetname: "c1a3_lift02"
        target: "lift02a"
        globalname: "c1a3_lift2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.32
        movesnd: 6
        stopsnd: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(9.44, -0.16, -2.72)
        maxs: Qt.vector3d(11.04, 0, -1.12)
    }

    Trigger {
        body: map.model_36
    }

    MusicTrigger {
        body: map.model_37
        health: 2
    }

    Wall {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HurtTrigger {
        body: map.model_40
        dmg: 200
        damagetype: 256
    }

    HurtTrigger {
        body: map.model_41
        dmg: 200
        damagetype: 256
    }

    Wall {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HurtTrigger {
        body: map.model_44
        dmg: 200
        damagetype: 256
    }

    HealthCharger {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(10.08, 6.72, 2.16)
        maxs: Qt.vector3d(10.4, 7.2, 2.24)
    }

    PathCorner {
        targetname: "os3a"
        target: "os3b"
        position: Qt.vector3d(14.88, 14.48, -6.33)
        eulerRotation: Qt.vector3d(30, 180, 0)
        speed: 2
    }

    PathCorner {
        targetname: "os3c"
        target: "os4"
        position: Qt.vector3d(15.2, 14.48, 3.91)
        eulerRotation: Qt.vector3d(-10, 180, 0)
        speed: 2
    }

    PathCorner {
        targetname: "os6"
        target: "os1"
        position: Qt.vector3d(-20.48, 17.04, -2.56)
        eulerRotation: Qt.vector3d(0, 0, -20)
        speed: 5
    }

    Glow {
        position: Qt.vector3d(10.24, 9.2, 1.76)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Osprey {
        targetname: "osprey1"
        target: "os1"
        position: Qt.vector3d(-11.52, 14.4, -30.88)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(13.68, 7.36, 1.6)
        message: "ambience/sparks.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(17.2, 7.36, 6)
        message: "ambience/sparks.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(17.2, 7.36, 10.8)
        message: "ambience/sparks.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    MonsterMaker {
        position: Qt.vector3d(5.36, 6.41, -2.8)
        eulerRotation: Qt.vector3d(0, 109, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: -1
        maxLiveChildren: 10
        delay: 2
        spawnflags: 1
    }

    Spark {
        position: Qt.vector3d(17.36, 7.6, 11.6)
        maxDelay: 20
    }

    Spark {
        position: Qt.vector3d(17.36, 7.12, 5.12)
        maxDelay: 20
    }

    Spark {
        position: Qt.vector3d(14.24, 7.6, 1.52)
        maxDelay: 40
    }

    Breakable {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(10.4, 6.4, 0.8)
        maxs: Qt.vector3d(11.04, 7.52, 1.44)
    }

    HumanGrunt {
        netname: "c1a3_squad4"
        position: Qt.vector3d(6.56, 6.72, 11.84)
        eulerRotation: Qt.vector3d(0, -13, 0)
    }

    HumanGrunt {
        netname: "c1a3_squad4"
        position: Qt.vector3d(5.28, 6.72, 10.72)
        eulerRotation: Qt.vector3d(0, -30, 0)
    }

    HumanGrunt {
        netname: "c1a3_squad4"
        position: Qt.vector3d(16.64, 6.72, 11.84)
        eulerRotation: Qt.vector3d(0, 30, 0)
    }

    Glow {
        position: Qt.vector3d(16.27, 8.24, 2.4)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(16.64, 8.24, 2.77)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(16.27, 8.24, 15.2)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(5.49, 9.04, 8.32)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(4.48, 9.04, 9.33)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(14.68, 6.8, 9.28)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Wall {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
    }
}
