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
        value: Qt.resolvedUrl("../Assets/maps/c3a2a/maps/lightmap.png")
    }

    Assets.C3a2a_map {
        id: map
    }

    Assets.C3a2a_map_hull0 {
        id: hull
    }

    Assets.C3a2a_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c3a2a/meshes/solid_0_hull0_mesh.mesh")
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_7
        target: "nothing"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 3
        spawnflags: 65
        mins: Qt.vector3d(3, 0.44, 15.82)
        maxs: Qt.vector3d(3.08, 0.56, 15.84)
    }

    Ladder {
        brush: map.model_8
        mins: Qt.vector3d(-6.4, -2.56, -4.08)
        maxs: Qt.vector3d(-6.08, 0.8, -4.04)
    }

    Player {
        id: player
        position: Qt.vector3d(5.44, 0.56, 14.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    Breakable {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 7
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-2.68, -2, 25.92)
        maxs: Qt.vector3d(-2.6, -1.68, 28.16)
    }

    Breakable {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 7
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-1.08, -2, 24)
        maxs: Qt.vector3d(-1, -1.68, 25.28)
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Water {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 128
        rendercolor: "#003296"
        mins: Qt.vector3d(-4.8, -5.12, 11.68)
        maxs: Qt.vector3d(4.8, -3.2, 14.08)
    }

    Water {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 128
        rendercolor: "#003296"
        mins: Qt.vector3d(-0.64, -5.12, 14.08)
        maxs: Qt.vector3d(0.64, -3.52, 15.2)
    }

    Water {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 128
        rendercolor: "#003296"
        mins: Qt.vector3d(-0.64, -5.12, 10.08)
        maxs: Qt.vector3d(0.64, -3.52, 11.68)
    }

    Train {
        body: map.model_22
        targetname: "tank1water"
        target: "t1w0"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        spawnflags: 9
        rendermode: 2
        renderamt: 128
        rendercolor: "#003296"
        mins: Qt.vector3d(-10.72, -6.56, -2.56)
        maxs: Qt.vector3d(-6.56, -4.32, 2.56)
    }

    Ladder {
        brush: map.model_23
        mins: Qt.vector3d(-0.16, -5.1, 28.36)
        maxs: Qt.vector3d(0.16, 0, 28.4)
    }

    Water {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 128
        rendercolor: "#003296"
        mins: Qt.vector3d(-0.32, -5.12, 15.2)
        maxs: Qt.vector3d(0.32, -4.12, 23.68)
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        lip: 0.04
        wait: 5
        movesnd: 5
        stopsnd: 5
        mins: Qt.vector3d(-7.84, -2.56, 5.04)
        maxs: Qt.vector3d(-6.88, -1.6, 5.2)
    }

    Door {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.04
        wait: 5
        movesnd: 5
        stopsnd: 5
        mins: Qt.vector3d(4.48, 0, 26.72)
        maxs: Qt.vector3d(4.64, 0.96, 27.68)
    }

    Door {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        lip: 0.04
        wait: 5
        movesnd: 5
        stopsnd: 5
        mins: Qt.vector3d(-4.64, -2.56, 28)
        maxs: Qt.vector3d(-4.48, -1.6, 28.96)
    }

    Wall {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        lip: 0.04
        wait: 5
        movesnd: 5
        stopsnd: 5
        mins: Qt.vector3d(6.88, -2.56, 5.04)
        maxs: Qt.vector3d(7.84, -1.6, 5.2)
    }

    Ladder {
        brush: map.model_32
        mins: Qt.vector3d(20.8, -5.1, -0.56)
        maxs: Qt.vector3d(21.12, 0, -0.52)
    }

    Door {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        lip: 0.08
        wait: 5
        movesnd: 5
        stopsnd: 5
        mins: Qt.vector3d(13.2, 0, -0.48)
        maxs: Qt.vector3d(13.36, 0.96, 0.48)
    }

    Wall {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ladder {
        brush: map.model_36
        mins: Qt.vector3d(6.08, -2.56, -4.08)
        maxs: Qt.vector3d(6.4, 0.8, -4.04)
    }

    Wall {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Train {
        body: map.model_38
        targetname: "tank2water"
        target: "t2w0"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        spawnflags: 9
        rendermode: 2
        renderamt: 128
        rendercolor: "#003296"
        mins: Qt.vector3d(6.56, -6.56, -2.56)
        maxs: Qt.vector3d(10.72, -4.32, 2.56)
    }

    Water {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 128
        rendercolor: "#003296"
        mins: Qt.vector3d(17.6, -5.12, -0.32)
        maxs: Qt.vector3d(19.04, -4.16, 0.32)
    }

    Ladder {
        brush: map.model_40
        mins: Qt.vector3d(-10.64, -5.12, 0.64)
        maxs: Qt.vector3d(-10.6, -2.56, 0.96)
    }

    PathCorner {
        targetname: "p1w0"
        target: "p1w2"
        position: Qt.vector3d(-20.24, -6.56, 1.28)
        spawnflags: 1
    }

    PathCorner {
        targetname: "p1w2"
        position: Qt.vector3d(-20.24, -2.72, 1.28)
        spawnflags: 1
    }

    Train {
        body: map.model_41
        targetname: "pump0water"
        target: "p0w0"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        spawnflags: 8
        rendermode: 2
        renderamt: 128
        rendercolor: "#003296"
        mins: Qt.vector3d(-2.56, -8.96, 23.68)
        maxs: Qt.vector3d(2.56, -4.16, 28.48)
    }

    PathCorner {
        targetname: "p0w1"
        target: "p0w2"
        position: Qt.vector3d(0, -4.4, 26.08)
        spawnflags: 1
    }

    PathCorner {
        targetname: "p0w0"
        target: "p0w1"
        position: Qt.vector3d(0, -6.56, 26.08)
        spawnflags: 1
    }

    PathCorner {
        targetname: "p0w2"
        position: Qt.vector3d(0, -2.72, 26.08)
        spawnflags: 1
    }

    Train {
        body: map.model_42
        targetname: "pump2water"
        target: "p2w0"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.4
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        spawnflags: 8
        rendermode: 2
        renderamt: 128
        rendercolor: "#003296"
        mins: Qt.vector3d(19.04, -8.96, -0.64)
        maxs: Qt.vector3d(21.44, -4.16, 3.2)
    }

    PathCorner {
        targetname: "p2w0"
        target: "p2w2"
        position: Qt.vector3d(20.24, -6.56, 1.28)
        spawnflags: 1
    }

    PathCorner {
        targetname: "p2w2"
        position: Qt.vector3d(20.24, -2.72, 1.28)
        spawnflags: 1
    }

    AlienGrunt {
        position: Qt.vector3d(-1.92, 0.32, 24.4)
        eulerRotation: Qt.vector3d(0, -106, 0)
    }

    AlienSlave {
        position: Qt.vector3d(-2.32, -2.23, 12.64)
        eulerRotation: Qt.vector3d(0, -121, 0)
    }

    AlienGrunt {
        position: Qt.vector3d(11.8, -2.23, -2.36)
        eulerRotation: Qt.vector3d(0, 177, 0)
    }

    AlienGrunt {
        position: Qt.vector3d(-12.74, 0.16, -0.02)
        eulerRotation: Qt.vector3d(0, -68, 0)
    }

    Water {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 128
        rendercolor: "#003296"
        mins: Qt.vector3d(-0.32, -4.96, 3)
        maxs: Qt.vector3d(0.32, -4.16, 7.2)
    }

    ChangeLevelTrigger {
        body: map.model_44
        nextMap: "c3a2b"
        landmark: "c3a2_ab"
    }

    InfoLandmark {
        targetname: "c3a2_ab"
        position: Qt.vector3d(0, -5.04, 8.56)
    }

    Water {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 128
        rendercolor: "#003296"
        mins: Qt.vector3d(-1.6, -5.12, 7.2)
        maxs: Qt.vector3d(1.6, -4.08, 10.08)
    }

    Ladder {
        brush: map.model_46
        mins: Qt.vector3d(-1.36, -3.36, 11.76)
        maxs: Qt.vector3d(-1.04, -2.56, 11.8)
    }

    Ladder {
        brush: map.model_47
        mins: Qt.vector3d(1.04, -3.36, 11.76)
        maxs: Qt.vector3d(1.36, -2.56, 11.8)
    }

    MultiManager {
        targetname: "mm1"
        position: Qt.vector3d(-24.08, 0.72, 1.16)
        targets: [{ name: "p1save_ms", delay: 0 }, { name: "spk02_tr1", delay: 1 }, { name: "c3a2_spawn02", delay: 10 }, { name: "c3a2_spawn01", delay: 5 }, { name: "p1_lights", delay: 0 }, { name: "p1_shake", delay: 0.5 }, { name: "p1_status2", delay: 5 }, { name: "p1_status1", delay: 3 }, { name: "pump1soundb", delay: 1 }, { name: "pump1sound", delay: 0 }, { name: "tank1water", delay: 0 }, { name: "c3a2global1", delay: 0 }, { name: "pump1water", delay: 0 }]
    }

    MultiSource {
        targetname: "ms4"
        target: "mm6"
        position: Qt.vector3d(1.84, 0.56, 23.44)
        globalstate: "c3a2global4"
    }

    MultiManager {
        targetname: "mm6"
        position: Qt.vector3d(1.84, 0.56, 23.12)
        targets: [{ name: "pump0water", delay: 0 }, { name: "c3a2global4", delay: 0 }]
    }

    MultiSource {
        targetname: "ms3"
        target: "mm5"
        position: Qt.vector3d(1.52, 0.56, 23.44)
        globalstate: "c3a2global3"
    }

    MultiManager {
        targetname: "mm5"
        position: Qt.vector3d(1.52, 0.56, 23.12)
        targets: [{ name: "pump0water", delay: 0 }, { name: "c3a2global3", delay: 0 }]
    }

    EnvGlobal {
        targetname: "c3a2global1"
        position: Qt.vector3d(2.48, 0.56, 23.44)
        globalstate: "c3a2global1"
    }

    EnvGlobal {
        targetname: "c3a2global3"
        position: Qt.vector3d(2.8, 0.56, 23.44)
        globalstate: "c3a2global3"
    }

    EnvGlobal {
        targetname: "c3a2global4"
        position: Qt.vector3d(2.8, 0.56, 23.12)
        globalstate: "c3a2global4"
    }

    EnvGlobal {
        targetname: "c3a2global2"
        position: Qt.vector3d(2.48, 0.56, 23.12)
        globalstate: "c3a2global2"
    }

    MultipleTrigger {
        body: map.model_48
        target: "ms3"
        wait: 1
    }

    MultipleTrigger {
        body: map.model_49
        target: "ms4"
        wait: 1
    }

    MultiManager {
        targetname: "mm2"
        position: Qt.vector3d(24.08, 0.72, 1.2)
        targets: [{ name: "p2save_ms", delay: 0 }, { name: "spk02_tr2", delay: 2 }, { name: "p2_shake", delay: 0.5 }, { name: "p2_lights", delay: 0 }, { name: "p2_status2", delay: 5 }, { name: "p2_status1", delay: 3 }, { name: "pump2soundb", delay: 1 }, { name: "pump2sound", delay: 0 }, { name: "tank2water", delay: 0 }, { name: "c3a2global2", delay: 0 }, { name: "pump2water", delay: 0 }]
    }

    Wall {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    PathCorner {
        targetname: "t1w1"
        position: Qt.vector3d(-8.64, -4, 0)
        spawnflags: 1
    }

    PathCorner {
        targetname: "t1w0"
        target: "t1w1"
        position: Qt.vector3d(-8.64, -5.44, 0)
        spawnflags: 1
    }

    Wall {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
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

    PathCorner {
        targetname: "t2w1"
        position: Qt.vector3d(8.64, -4, 0)
        spawnflags: 1
    }

    PathCorner {
        targetname: "t2w0"
        target: "t2w1"
        position: Qt.vector3d(8.64, -5.44, 0)
        spawnflags: 1
    }

    Wall {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_60
        mins: Qt.vector3d(10.6, -5.12, 0.64)
        maxs: Qt.vector3d(10.64, -2.56, 0.96)
    }

    Door {
        body: map.model_61
        targetname: "c3a2a_ele02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.6
        lip: 0.32
        wait: -1
        movesnd: 2
        stopsnd: 5
        spawnflags: 36
        mins: Qt.vector3d(3.16, 0, 15.88)
        maxs: Qt.vector3d(3.84, 1.2, 15.96)
    }

    Door {
        body: map.model_62
        targetname: "c3a2a_ele02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.6
        lip: 0.04
        wait: -1
        movesnd: 2
        stopsnd: 5
        spawnflags: 36
        mins: Qt.vector3d(3.84, 0, 15.88)
        maxs: Qt.vector3d(4.52, 1.2, 15.96)
    }

    MultipleTrigger {
        body: map.model_63
        target: "c3a2a_ele02"
        wait: 10
    }

    Train {
        body: map.model_64
        target: "crane02a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.1
        dmg: 20
        movesnd: 10
        volume: 0.4
        mins: Qt.vector3d(6.88, -2.84, -2.72)
        maxs: Qt.vector3d(7.84, -0.48, 3.04)
    }

    PathCorner {
        targetname: "crane02a"
        target: "crane02b"
        position: Qt.vector3d(7.08, -1.66, 0.16)
    }

    PathCorner {
        targetname: "crane02b"
        target: "crane02a"
        position: Qt.vector3d(10.16, -1.66, 0.16)
    }

    AmbientGeneric {
        targetname: "pump2sound"
        position: Qt.vector3d(24.32, 0.36, 1.28)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "pump1sound"
        position: Qt.vector3d(-24.32, 0.36, 1.32)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "pump1soundb"
        position: Qt.vector3d(-21.32, -4.76, 2.08)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 8
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "pump2soundb"
        position: Qt.vector3d(21.28, -4.76, 2.56)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 8
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "pump1soundb"
        position: Qt.vector3d(-8.64, -4.76, 0.48)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 4
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "pump2soundb"
        position: Qt.vector3d(8.64, -4.76, 0.24)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 4
        spawnflags: 24
    }

    PathCorner {
        targetname: "lift2"
        target: "lift2"
        position: Qt.vector3d(3.84, 0.64, 16.92)
        spawnflags: 1
    }

    ChangeLevelTrigger {
        body: map.model_65
        nextMap: "c3a2"
        landmark: "c3a2f"
    }

    AmbientGeneric {
        position: Qt.vector3d(0, -4.76, 27.04)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 4
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-0.02, -4.76, 11.86)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 4
        spawnflags: 8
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

    EnvSound {
        position: Qt.vector3d(3.84, 0.56, 16.88)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(2.56, 0.56, 15.44)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(0.02, 0.56, 15.22)
        radius: 2
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(5.12, 0.56, 15.44)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(0, 0.56, 17.04)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(5.52, 0.56, 27.2)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(3.68, 0.56, 27.2)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-5.6, -2.16, 28.48)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(-3.52, -2.16, 28.48)
        radius: 1.28
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(-5.6, 0.24, 10.16)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(-5.6, 0.56, 11.92)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(5.6, 0.56, 11.92)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(5.6, 0.24, 10.16)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(2.4, -2.16, 11.76)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(2.4, -2, 10)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(2.4, -2.16, 14)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(2.4, -2.16, 15.28)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(-2.4, -2.16, 14)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-2.4, -2.16, 15.28)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(-2.4, -2.16, 11.76)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-2.4, -2, 10)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(-7.36, -2.08, 5.76)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(-7.36, -2.16, 4.24)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(7.36, -2.16, 4.24)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(7.36, -2.08, 5.76)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(12.4, 0.48, 0)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(13.92, 0.48, 0)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(23.84, 0.24, 2.88)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-12.4, 0.48, 0)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(-14.08, 0.48, 0)
        radius: 1.28
        roomtype: 3
    }

    EnvSound {
        position: Qt.vector3d(0, -4.56, 24.24)
        radius: 1.28
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(0, -4.56, 22.64)
        radius: 0.64
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(0, -4.56, 10.88)
        radius: 0.64
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(0, -4.56, 8.72)
        radius: 1.92
        roomtype: 2
    }

    InfoDecal {
        position: Qt.vector3d(0.47, -1.92, 23.68)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.95, -0.87, 28.48)
        source: "decals/_crack1.png"
    }

    AlienGrunt {
        position: Qt.vector3d(-3.36, 0.32, 27.04)
        eulerRotation: Qt.vector3d(0, -75, 0)
    }

    InfoLandmark {
        targetname: "c3a2f"
        target: "c3a2as"
        position: Qt.vector3d(2.96, 5.04, 17.84)
    }

    PathCorner {
        targetname: "lift1"
        target: "lift2"
        position: Qt.vector3d(3.84, 10.88, 16.96)
        spawnflags: 1
    }

    PathCorner {
        targetname: "lift2"
        target: "lift1"
        position: Qt.vector3d(3.84, 0.64, 16.92)
        spawnflags: 1
    }

    Train {
        body: map.model_68
        targetname: "c3a2lift"
        target: "lift1"
        globalname: "c3a2lift"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        movesnd: 6
        stopsnd: 3
        volume: 0.85
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(3.04, 10.16, 16.08)
        maxs: Qt.vector3d(4.64, 11.6, 17.76)
    }

    MultipleTrigger {
        body: map.model_69
        target: "c3a2lift"
        wait: 30
        delay: 3
    }

    MultipleTrigger {
        body: map.model_70
        target: "c3a2_ele02"
        wait: 10
    }

    Breakable {
        body: map.model_71
        targetname: "c3a2a_ele02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        spawnflags: 257
        rendermode: 2
        renderamt: 96
        rendercolor: "#78783c"
        mins: Qt.vector3d(4.08, 0.08, 15.9)
        maxs: Qt.vector3d(4.44, 0.72, 15.94)
    }

    Wall {
        body: map.model_72
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_73
        mins: Qt.vector3d(22.32, 0, -1.36)
        maxs: Qt.vector3d(22.64, 1.92, -1.32)
    }

    Ladder {
        brush: map.model_74
        mins: Qt.vector3d(-21.12, -5.1, -0.56)
        maxs: Qt.vector3d(-20.8, 0, -0.52)
    }

    Door {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        lip: 0.08
        wait: 5
        movesnd: 5
        stopsnd: 5
        mins: Qt.vector3d(-13.36, 0, -0.48)
        maxs: Qt.vector3d(-13.2, 0.96, 0.48)
    }

    Water {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 128
        rendercolor: "#003296"
        mins: Qt.vector3d(-19.04, -5.12, -0.32)
        maxs: Qt.vector3d(-17.6, -4.16, 0.32)
    }

    Train {
        body: map.model_77
        targetname: "pump1water"
        target: "p1w0"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.4
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        spawnflags: 8
        rendermode: 2
        renderamt: 128
        rendercolor: "#003296"
        mins: Qt.vector3d(-21.44, -8.96, -0.64)
        maxs: Qt.vector3d(-19.04, -4.16, 3.2)
    }

    Wall {
        body: map.model_78
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_80
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_82
        mins: Qt.vector3d(-22.64, 0, -1.36)
        maxs: Qt.vector3d(-22.32, 1.92, -1.32)
    }

    Wall {
        body: map.model_83
        targetname: "p1_status1"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_84
        targetname: "p1_status2"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_85
        targetname: "p2_status2"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_86
        targetname: "p2_status1"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_87
        target: "mm1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.2
        lip: 0.05
        wait: -1
        sounds: 8
        spawnflags: 8
        mins: Qt.vector3d(-24.19, 0.58, 1.47)
        maxs: Qt.vector3d(-24.14, 0.6, 1.51)
    }

    Button {
        body: map.model_88
        target: "mm2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.2
        lip: 0.05
        wait: -1
        sounds: 8
        spawnflags: 8
        mins: Qt.vector3d(24.14, 0.58, 1.47)
        maxs: Qt.vector3d(24.19, 0.6, 1.51)
    }

    Light {
        targetname: "p2_lights"
        position: Qt.vector3d(24, 0.96, 1.4)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "p2_lights"
        position: Qt.vector3d(24, 1.6, 1.4)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "p2_lights"
        position: Qt.vector3d(24.16, 0.96, 2.76)
        style: 32
        spawnflags: 1
    }

    Light {
        targetname: "p1_lights"
        position: Qt.vector3d(-24.32, 0.96, 1.4)
        style: 33
        spawnflags: 1
    }

    Light {
        targetname: "p1_lights"
        position: Qt.vector3d(-24.32, 1.6, 1.4)
        style: 33
        spawnflags: 1
    }

    Light {
        targetname: "p1_lights"
        position: Qt.vector3d(-24.16, 0.96, 2.76)
        style: 33
        spawnflags: 1
    }

    Door {
        body: map.model_89
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-21.46, 1.28, -1.44)
        maxs: Qt.vector3d(-21.44, 1.6, 0.96)
    }

    Door {
        body: map.model_90
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(21.44, 1.28, -1.44)
        maxs: Qt.vector3d(21.46, 1.6, 0.96)
    }

    Shake {
        targetname: "p1_shake"
        position: Qt.vector3d(-23.76, 0.44, 1.24)
        amplitude: 0.1
        frequency: 255
        duration: 2
        radius: 5
    }

    Shake {
        targetname: "p2_shake"
        position: Qt.vector3d(23.76, 0.4, 1.16)
        amplitude: 0.1
        frequency: 255
        duration: 2
        radius: 5
    }

    AlienGrunt {
        position: Qt.vector3d(-11.36, -2.28, -1.2)
        eulerRotation: Qt.vector3d(0, -148, 0)
    }

    AlienGrunt {
        position: Qt.vector3d(6.56, -2.23, -3.52)
        eulerRotation: Qt.vector3d(0, -173, 0)
    }

    OnceTrigger {
        body: map.model_91
        target: "argue"
        delay: 1
    }

    InfoDecal {
        position: Qt.vector3d(0.54, 0, 15.54)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.48, 0, 15.59)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.26, 0, 15.6)
        source: "decals/_bloodhand3.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.23, 0, 15.72)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.2, 0, 15.88)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.16, 0, 16.19)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.08, 0, 16.6)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.23, 0, 16.71)
        source: "decals/_blood3.png"
    }

    AlienSlave {
        targetname: "abbott"
        position: Qt.vector3d(0.4, 0, 16.98)
        eulerRotation: Qt.vector3d(0, 117, 0)
    }

    ScriptedSequence {
        targetname: "jib"
        position: Qt.vector3d(0.4, 0, 17.3)
        entity: "abbott"
        play: "jibber"
        radius: 5.12
        angle: 98
        spawnflags: 22
    }

    AlienSlave {
        targetname: "costello"
        position: Qt.vector3d(-0.24, 0, 17.12)
        eulerRotation: Qt.vector3d(0, -114, 0)
    }

    ScriptedSequence {
        targetname: "jab"
        position: Qt.vector3d(-0.32, 0, 17.48)
        entity: "costello"
        play: "jabber"
        radius: 5.12
        angle: 281
        spawnflags: 22
    }

    InfoDecal {
        position: Qt.vector3d(0.08, 0, 16.67)
        source: "decals/_bigblood2.png"
    }

    ScientistDead {
        position: Qt.vector3d(0.08, 0, 16.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        modelBody: -1
    }

    EnvSound {
        position: Qt.vector3d(0, 0.56, 17.04)
        radius: 1.28
        roomtype: 3
    }

    InfoDecal {
        position: Qt.vector3d(0.11, 0, 16.98)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(0.04, 0, 16.99)
        source: "decals/_bigblood2.png"
    }

    MultiManager {
        targetname: "argue"
        position: Qt.vector3d(-2.64, -1.84, 16.74)
        targets: [{ name: "argue2", delay: 2.2 }, { name: "jab", delay: 0.7 }, { name: "jib", delay: 0 }]
    }

    MultiManager {
        targetname: "argue2"
        position: Qt.vector3d(-2.64, -1.84, 16.98)
        targets: [{ name: "argue3", delay: 2.3 }, { name: "jab", delay: 0.8 }, { name: "jib", delay: 0 }]
    }

    MultiManager {
        targetname: "argue3"
        position: Qt.vector3d(-2.86, -1.84, 17)
        targets: [{ name: "argue4", delay: 3 }, { name: "jab", delay: 0.6 }, { name: "jib", delay: 0 }]
    }

    AutoTrigger {
        target: "reinf"
        position: Qt.vector3d(-2.96, -1.84, 16.72)
        triggerstate: 1
        delay: 9
        spawnflags: 1
    }

    MultiManager {
        targetname: "argue4"
        position: Qt.vector3d(-3.1, -1.84, 17)
        targets: [{ name: "jab", delay: 0.9 }, { name: "jib", delay: 0 }]
    }

    InfoDecal {
        position: Qt.vector3d(7.66, -1.4, 10.52)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.99, -1.48, 10.52)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.32, -2.56, 10.6)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(8.04, -2.56, 9.83)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.56, -1.65, 9.43)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(6.81, -1.49, 8.08)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.8, -2.4, 9.36)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.4, -1.42, 10.32)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.09, -1.12, 8.93)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(7.38, -2.56, 8.16)
        source: "decals/_scorch1.png"
    }

    Breakable {
        body: map.model_92
        targetname: "c3a2_debris01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        mins: Qt.vector3d(6.8, -1.8, 10.64)
        maxs: Qt.vector3d(8, -1.36, 11.16)
    }

    MultiManager {
        targetname: "c3a2_break01"
        position: Qt.vector3d(6.88, -2.2, 15.64)
        targets: [{ name: "c3a2_debris01b", delay: 3 }, { name: "c3a2_explosion", delay: 0 }, { name: "c3a2_shaking01", delay: 0 }, { name: "c3a2_debris01", delay: 0.5 }]
    }

    Shake {
        targetname: "c3a2_shaking01"
        position: Qt.vector3d(6.92, -2.36, 15.4)
        amplitude: 6
        frequency: 5
        duration: 2
        radius: 5
        spawnflags: 1
    }

    Explosion {
        targetname: "c3a2_explosion"
        position: Qt.vector3d(7.36, -2.04, 10.76)
        magnitude: 150
    }

    OnceTrigger {
        body: map.model_93
        target: "c3a2_break01"
    }

    MultipleTrigger {
        body: map.model_94
        target: "spawnin02_mm"
        wait: 120
        delay: 1
    }

    Scientist {
        targetname: "c3a2a_scitalk"
        position: Qt.vector3d(-2.88, -2.32, 24.16)
        eulerRotation: Qt.vector3d(0, 144, 0)
        modelBody: -1
        spawnflags: 2
    }

    Light {
        targetname: "smtele_light03"
        position: Qt.vector3d(-21.92, 1.96, 0.16)
        style: 34
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite03a"
        position: Qt.vector3d(-21.92, 1.96, 0.16)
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
        position: Qt.vector3d(-21.92, 1.96, 0.16)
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
        position: Qt.vector3d(-21.92, 1.96, 0.16)
        targets: [{ name: "smtele_beams03", delay: 0 }, { name: "smtele_light03#1", delay: 1 }, { name: "smtele_sprite03a", delay: 0 }, { name: "smtele_light03", delay: 0 }, { name: "smtele_beams03#1", delay: 1 }, { name: "smtele_sound03b", delay: 0.5 }, { name: "smtele_sprite03b", delay: 0 }, { name: "smtele_sound03a", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "smtele_sound03a"
        position: Qt.vector3d(-21.92, 1.96, 0.16)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound03b"
        position: Qt.vector3d(-21.92, 1.96, 0.16)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams03"
        position: Qt.vector3d(-21.92, 1.96, 0.16)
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
        position: Qt.vector3d(-21.92, 1.52, 0.16)
        eulerRotation: Qt.vector3d(0, 135, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 2
        maxLiveChildren: 1
        delay: 2
    }

    Breakable {
        body: map.model_95
        targetname: "c3a2_debris01b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 4
        mins: Qt.vector3d(6.8, -1.8, 8.96)
        maxs: Qt.vector3d(8, -1.36, 9.48)
    }

    Wall {
        body: map.model_96
        targetname: "p2_status1"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_97
        targetname: "p2_status2"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_98
        targetname: "p1_status2"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_99
        targetname: "p1_status1"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_100
        targetname: "p1_status1"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_101
        targetname: "p1_status2"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_102
        targetname: "p2_status2"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_103
        targetname: "p2_status1"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        targetname: "c3a2_steam01"
        position: Qt.vector3d(15.66, 1.2, -0.28)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 7
        spawnflags: 2
    }

    Sprite {
        position: Qt.vector3d(15.66, 1.28, -0.08)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        targetname: "c3a2_steam01"
        position: Qt.vector3d(15.66, 1.08, -0.08)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        targetname: "c3a2_steam01"
        position: Qt.vector3d(15.66, 0.8, -0.08)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    HurtTrigger {
        body: map.model_104
        targetname: "c3a2_steam01"
        dmg: 10
        damagetype: 8
    }

    InfoDecal {
        position: Qt.vector3d(15.42, 1.44, 0.31)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.07, 0, -0.28)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(15.28, 0.95, 0.96)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.12, 1.05, -0.8)
        source: "decals/_scorch1.png"
    }

    Wall {
        body: map.model_105
        targetname: "p2_status1"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_106
        targetname: "p2_status2"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_107
        targetname: "p1_status2"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_108
        targetname: "p1_status1"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Light {
        targetname: "smtele_light01"
        position: Qt.vector3d(-7.34, -1.84, 14.9)
        style: 35
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite01a"
        position: Qt.vector3d(-7.34, -1.84, 14.9)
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
        targetname: "smtele_sprite01b"
        position: Qt.vector3d(-7.34, -1.84, 14.9)
        source: "sprites/xflare1.png"
        frameCount: 20
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#b8fad6"
        renderfx: 14
        spawnflags: 2
    }

    MonsterMaker {
        targetname: "c3a2_spawn01"
        target: "c3a2_01mm"
        position: Qt.vector3d(-7.34, -2.32, 14.9)
        eulerRotation: Qt.vector3d(0, -9, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound01a"
        position: Qt.vector3d(-7.34, -1.84, 14.9)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound01b"
        position: Qt.vector3d(-7.34, -1.84, 14.9)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams01"
        position: Qt.vector3d(-7.34, -1.84, 14.9)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams01"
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

    MultiManager {
        targetname: "c3a2_01mm"
        position: Qt.vector3d(-7.34, -1.84, 14.9)
        targets: [{ name: "smtele_beams01", delay: 0 }, { name: "smtele_light01", delay: 0 }, { name: "smtele_beams01#1", delay: 1 }, { name: "smtele_light01#1", delay: 1 }, { name: "smtele_sound01b", delay: 0.5 }, { name: "smtele_sprite01a", delay: 0 }, { name: "smtele_sprite01b", delay: 0 }, { name: "smtele_sound01a", delay: 0 }]
    }

    Light {
        targetname: "smtele_light05"
        position: Qt.vector3d(-5.6, 0.72, 11.6)
        style: 36
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite05a"
        position: Qt.vector3d(-5.6, 0.72, 11.6)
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
        targetname: "smtele_sprite05b"
        position: Qt.vector3d(-5.6, 0.72, 11.6)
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
        targetname: "c3a2_05mm"
        position: Qt.vector3d(-5.6, 0.72, 11.6)
        targets: [{ name: "smtele_sound05b", delay: 0.5 }, { name: "smtele_sprite05b", delay: 0 }, { name: "smtele_light05", delay: 0 }, { name: "smtele_beams05#1", delay: 1 }, { name: "smtele_beams05", delay: 0 }, { name: "smtele_light05#1", delay: 1 }, { name: "smtele_sprite05a", delay: 0 }, { name: "smtele_sound05a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "c3a2_spawn05"
        target: "c3a2_05mm"
        position: Qt.vector3d(-5.6, 0.24, 11.6)
        eulerRotation: Qt.vector3d(0, -106, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 3
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound05a"
        position: Qt.vector3d(-5.6, 0.72, 11.6)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound05b"
        position: Qt.vector3d(-5.6, 0.72, 11.6)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams05"
        position: Qt.vector3d(-5.6, 0.72, 11.6)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams05"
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

    Light {
        targetname: "smtele_light06"
        position: Qt.vector3d(5.54, 0.72, 13.76)
        style: 37
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite06a"
        position: Qt.vector3d(5.54, 0.72, 13.76)
        source: "sprites/fexplo1.png"
        frameCount: 19
        framerate: 10
        rendermode: 3
        renderamt: 255
        rendercolor: "#4dd282"
        renderfx: 14
        spawnflags: 2
    }

    MultiManager {
        targetname: "c3a2_06mm"
        position: Qt.vector3d(5.54, 0.72, 13.76)
        targets: [{ name: "smtele_sprite06b", delay: 0 }, { name: "smtele_light06", delay: 0 }, { name: "smtele_sound06b", delay: 0.5 }, { name: "smtele_beams06#1", delay: 1 }, { name: "smtele_beams06", delay: 0 }, { name: "smtele_light06#1", delay: 1 }, { name: "smtele_sprite06a", delay: 0 }, { name: "smtele_sound06a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "c3a2_spawn06"
        target: "c3a2_06mm"
        position: Qt.vector3d(5.54, 0.24, 13.76)
        eulerRotation: Qt.vector3d(0, 126, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 3
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound06a"
        position: Qt.vector3d(5.54, 0.72, 13.76)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound06b"
        position: Qt.vector3d(5.54, 0.72, 13.76)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams06"
        position: Qt.vector3d(5.54, 0.72, 13.76)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams06"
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

    Light {
        targetname: "smtele_light07"
        position: Qt.vector3d(3.52, 0.68, 28.4)
        style: 38
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite07a"
        position: Qt.vector3d(3.52, 0.68, 28.4)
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
        targetname: "smtele_sprite07b"
        position: Qt.vector3d(3.52, 0.68, 28.4)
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
        targetname: "c3a2_07mm"
        position: Qt.vector3d(3.52, 0.68, 28.4)
        targets: [{ name: "smtele_sprite07a", delay: 0 }, { name: "smtele_light07#1", delay: 1 }, { name: "smtele_beams07", delay: 0 }, { name: "smtele_beams07#1", delay: 1 }, { name: "smtele_sound07b", delay: 0.5 }, { name: "smtele_light07", delay: 0 }, { name: "smtele_sprite07b", delay: 0 }, { name: "smtele_sound07a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "c3a2_spawn07"
        target: "c3a2_07mm"
        position: Qt.vector3d(3.52, 0.2, 28.4)
        eulerRotation: Qt.vector3d(0, 42, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound07a"
        position: Qt.vector3d(3.52, 0.68, 28.4)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound07b"
        position: Qt.vector3d(3.52, 0.68, 28.4)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams07"
        position: Qt.vector3d(3.52, 0.68, 28.4)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams07"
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

    Breakable {
        body: map.model_109
        target: "exp_crate01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 2
        mins: Qt.vector3d(-6.4, -1.28, 5.44)
        maxs: Qt.vector3d(-5.76, -0.8, 6.08)
    }

    Explosion {
        targetname: "exp_crate01"
        position: Qt.vector3d(-6.08, -1.04, 5.76)
        magnitude: 100
    }

    Breakable {
        body: map.model_110
        target: "exp_crate02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 2
        mins: Qt.vector3d(-2.72, -1.28, 5.76)
        maxs: Qt.vector3d(-2.08, -0.8, 6.4)
    }

    Explosion {
        targetname: "exp_crate02"
        position: Qt.vector3d(-2.4, -1.04, 6.08)
        magnitude: 100
    }

    Breakable {
        body: map.model_111
        target: "exp_crate03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 2
        mins: Qt.vector3d(7.92, -2.56, 3.44)
        maxs: Qt.vector3d(8.56, -2.08, 4.08)
    }

    Explosion {
        targetname: "exp_crate03"
        position: Qt.vector3d(8.24, -2.32, 3.76)
        magnitude: 100
    }

    Explosion {
        targetname: "exp_crate04"
        position: Qt.vector3d(8.96, -2.32, -2.88)
        magnitude: 100
    }

    Breakable {
        body: map.model_112
        target: "exp_crate04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 2
        mins: Qt.vector3d(8.64, -2.56, -3.2)
        maxs: Qt.vector3d(9.28, -2.08, -2.56)
    }

    Explosion {
        targetname: "exp_crate05"
        position: Qt.vector3d(0.72, 0.24, 19)
        magnitude: 100
    }

    Breakable {
        body: map.model_113
        target: "exp_crate05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 2
        mins: Qt.vector3d(0.4, 0, 18.68)
        maxs: Qt.vector3d(1.04, 0.48, 19.32)
    }

    Breakable {
        body: map.model_114
        target: "exp_crate06"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 2
        mins: Qt.vector3d(-1.92, 0, 15.12)
        maxs: Qt.vector3d(-1.28, 0.48, 15.76)
    }

    Explosion {
        targetname: "exp_crate06"
        position: Qt.vector3d(-1.6, 0.24, 15.44)
        magnitude: 100
    }

    Light {
        targetname: "smtele_light08"
        position: Qt.vector3d(1.76, 0.68, 24.16)
        style: 39
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite08a"
        position: Qt.vector3d(1.76, 0.68, 24.16)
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
        targetname: "smtele_sprite08b"
        position: Qt.vector3d(1.76, 0.68, 24.16)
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
        targetname: "c3a2_08mm"
        position: Qt.vector3d(1.76, 0.68, 24.16)
        targets: [{ name: "smtele_sprite08b", delay: 0 }, { name: "smtele_sound08b", delay: 0.5 }, { name: "smtele_light08#1", delay: 1 }, { name: "smtele_sprite08a", delay: 0 }, { name: "smtele_beams08", delay: 0 }, { name: "smtele_beams08#1", delay: 1 }, { name: "smtele_light08", delay: 0 }, { name: "smtele_sound08a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "c3a2_spawn08"
        target: "c3a2_08mm"
        position: Qt.vector3d(1.76, 0.2, 24.16)
        eulerRotation: Qt.vector3d(0, -148, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 2
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound08a"
        position: Qt.vector3d(1.76, 0.68, 24.16)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound08b"
        position: Qt.vector3d(1.76, 0.68, 24.16)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams08"
        position: Qt.vector3d(1.76, 0.68, 24.16)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams08"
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
        position: Qt.vector3d(-3.06, -2.12, 23.08)
        eulerRotation: Qt.vector3d(0, -48, 0)
    }

    GaussclipItem {
        position: Qt.vector3d(-3.06, -2.52, 23.08)
        eulerRotation: Qt.vector3d(0, 15, 0)
    }

    HealthCharger {
        body: map.model_115
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-2.56, -2.24, 22.88)
        maxs: Qt.vector3d(-2.24, -1.76, 22.96)
    }

    ArmorCharger {
        body: map.model_116
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-1.92, -2.24, 22.88)
        maxs: Qt.vector3d(-1.6, -1.76, 22.96)
    }

    Breakable {
        body: map.model_117
        targetname: "c3a2a_ele02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        spawnflags: 257
        rendermode: 2
        renderamt: 96
        rendercolor: "#78783c"
        mins: Qt.vector3d(4.22, 0.68, 15.9)
        maxs: Qt.vector3d(4.44, 1.2, 15.94)
    }

    InfoDecal {
        position: Qt.vector3d(4.53, 0.65, 15.84)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.47, 0, 15.64)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(3.12, 0.61, 15.84)
        source: "decals/_scorch1.png"
    }

    Trigger {
        body: map.model_118
    }

    MultipleTrigger {
        body: map.model_119
        target: "spawnin01_mm"
        wait: 60
        delay: 3
    }

    MultiManager {
        targetname: "spawnin01_mm"
        position: Qt.vector3d(1.06, 0.86, 14.42)
        targets: [{ name: "c3a2_spawn06#1", delay: 11 }, { name: "c3a2_spawn06", delay: 10 }, { name: "c3a2_spawn05#1", delay: 6 }, { name: "c3a2_spawn05", delay: 5 }]
    }

    MultiManager {
        targetname: "spawnin02_mm"
        position: Qt.vector3d(-7.72, -2.22, 13.06)
        targets: [{ name: "c3a2_spawn01#1", delay: 1 }, { name: "c3a2_spawn01", delay: 0 }]
    }

    OnceTrigger {
        body: map.model_120
        target: "spawnin03_mm"
        delay: 3
    }

    MultiManager {
        targetname: "spawnin03_mm"
        position: Qt.vector3d(4, 0.86, 26.24)
        targets: [{ name: "c3a2_spawn08#1", delay: 6 }, { name: "c3a2_spawn08", delay: 5 }, { name: "c3a2_spawn07#1", delay: 11 }, { name: "c3a2_spawn07", delay: 10 }]
    }

    OnceTrigger {
        body: map.model_121
        target: "spawnin03_mm"
        delay: 3
    }

    ScientistDead {
        position: Qt.vector3d(-3.98, 0, 24.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
        pose: 2
        modelBody: 3
    }

    InfoDecal {
        position: Qt.vector3d(-4.16, 0.47, 24.59)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.94, 0, 24.54)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.76, 0, 24.64)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.66, 0, 24.71)
        source: "decals/_bigblood2.png"
    }

    Healthkit {
        position: Qt.vector3d(-3.82, 0.24, 24.28)
    }

    OnceTrigger {
        body: map.model_122
        target: "spawnin04_mm"
    }

    MultiManager {
        targetname: "spawnin04_mm"
        position: Qt.vector3d(-23.56, 0.1, -0.02)
        targets: [{ name: "c3a2_spawn03#1", delay: 9 }, { name: "c3a2_spawn03", delay: 8 }, { name: "c3a2_spawn02#1", delay: 4 }, { name: "c3a2_spawn02", delay: 3 }]
    }

    Light {
        targetname: "smtele_light02"
        position: Qt.vector3d(-26.64, 0.68, 1.28)
        style: 40
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite02a"
        position: Qt.vector3d(-26.64, 0.68, 1.28)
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
        position: Qt.vector3d(-26.64, 0.68, 1.28)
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
        position: Qt.vector3d(-26.64, 0.68, 1.28)
        targets: [{ name: "smtele_sprite02b", delay: 0 }, { name: "smtele_sound02b", delay: 0.5 }, { name: "smtele_light02#1", delay: 1 }, { name: "smtele_beams02#1", delay: 1 }, { name: "smtele_beams02", delay: 0 }, { name: "smtele_light02", delay: 0 }, { name: "smtele_sprite02a", delay: 0 }, { name: "smtele_sound02a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "c3a2_spawn02"
        target: "c3a2_02mm"
        position: Qt.vector3d(-26.64, 0.24, 1.28)
        eulerRotation: Qt.vector3d(0, -94, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 2
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound02a"
        position: Qt.vector3d(-26.64, 0.68, 1.28)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound02b"
        position: Qt.vector3d(-26.64, 0.68, 1.28)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams02"
        position: Qt.vector3d(-26.64, 0.68, 1.28)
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

    OnceTrigger {
        body: map.model_123
        target: "spawnin04_mm"
    }

    Barnacle {
        position: Qt.vector3d(21.9, 3.84, 0.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(22.02, 3.84, 2.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(23.68, 3.84, 0.66)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(11.64, 1.28, 1.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(5.44, 1.28, 2)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(5.52, 1.28, 0.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Headcrab {
        position: Qt.vector3d(21, 1.46, 3.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Headcrab {
        position: Qt.vector3d(24.7, 1.46, 3.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Headcrab {
        position: Qt.vector3d(22.88, 0.4, 0.96)
        eulerRotation: Qt.vector3d(0, 30, 0)
    }

    AlienGrunt {
        position: Qt.vector3d(-10.96, -2.28, 3.44)
        eulerRotation: Qt.vector3d(0, -76, 0)
    }

    Headcrab {
        position: Qt.vector3d(-22.32, 1.44, 3.68)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Headcrab {
        position: Qt.vector3d(-23.92, 1.76, 0.16)
        eulerRotation: Qt.vector3d(0, 9, 0)
    }

    Breakable {
        body: map.model_124
        targetname: "c3a2_spawn20"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(4.96, -0.08, -2.52)
        maxs: Qt.vector3d(5.76, 0, -0.8)
    }

    OnceTrigger {
        body: map.model_125
        target: "c3a2_spawn20"
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(-3.58, -1.72, 23.08)
    }

    CrossbowAmmoItem {
        position: Qt.vector3d(-3.24, -1.72, 23.08)
    }

    GlockclipItem {
        position: Qt.vector3d(-3.58, -2.12, 23.08)
    }

    Wall {
        body: map.model_126
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_127
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ScriptedSentence {
        targetname: "reactor_spk01"
        position: Qt.vector3d(-3.84, -2.24, 25.52)
        entity: "c3a2a_scitalk"
        sentence: "!SC_FLOOD"
        listener: "Player"
        duration: 3
        refire: 3
        radius: 10.24
        attenuation: 1
        volume: 10
        soundLength: 8.8
        spawnflags: 4
    }

    ScriptedSentence {
        targetname: "reactor_spk02"
        position: Qt.vector3d(-3.84, -2.24, 25.12)
        entity: "c3a2a_scitalk"
        sentence: "!SC_LINGER"
        listener: "Player"
        duration: 3
        refire: 3
        radius: 10.24
        attenuation: 1
        volume: 10
        soundLength: 8.3
        spawnflags: 4
    }

    OnceTrigger {
        body: map.model_128
        targetname: "spk01"
        target: "reactor_spk01"
    }

    OnceTrigger {
        body: map.model_129
        target: "reactor_spk02"
        killtarget: "spk01"
        master: "reactor_spk02_ms"
    }

    MultiSource {
        targetname: "reactor_spk02_ms"
        position: Qt.vector3d(-4, -2.08, 26.64)
    }

    RelayTrigger {
        targetname: "spk02_tr1"
        target: "reactor_spk02_ms"
        position: Qt.vector3d(-4, -2.08, 27.84)
        triggerstate: 1
    }

    RelayTrigger {
        targetname: "spk02_tr2"
        target: "reactor_spk02_ms"
        position: Qt.vector3d(-4, -2.08, 27.6)
    }

    Trigger {
        body: map.model_130
    }

    MultiSource {
        targetname: "p2save_ms"
        position: Qt.vector3d(25.92, 0.4, 0.17)
    }

    Trigger {
        body: map.model_131
    }

    MultiSource {
        targetname: "p1save_ms"
        position: Qt.vector3d(-22.36, 0.4, 0.68)
    }

    Sprite {
        targetname: "p2_status1"
        position: Qt.vector3d(27.67, 0.66, 0.88)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    Sprite {
        targetname: "p2_status2"
        position: Qt.vector3d(27.67, 0.66, 0.69)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    Sprite {
        targetname: "p1_status2"
        position: Qt.vector3d(27.67, 0.66, 0.17)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    Sprite {
        targetname: "p1_status1"
        position: Qt.vector3d(27.67, 0.66, -0.02)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    Sprite {
        targetname: "p1_status1"
        position: Qt.vector3d(-27.67, 0.66, 0.97)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    Sprite {
        targetname: "p1_status2"
        position: Qt.vector3d(-27.67, 0.66, 0.78)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    Sprite {
        targetname: "p2_status2"
        position: Qt.vector3d(-27.67, 0.66, 0.27)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    Sprite {
        targetname: "p2_status1"
        position: Qt.vector3d(-27.67, 0.66, 0.08)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    Sprite {
        targetname: "p1_status1"
        position: Qt.vector3d(-4.15, -1.98, 24.65)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    Sprite {
        targetname: "p1_status2"
        position: Qt.vector3d(-4.15, -1.98, 24.46)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    Sprite {
        targetname: "p2_status2"
        position: Qt.vector3d(-4.15, -1.98, 23.95)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    Sprite {
        targetname: "p2_status1"
        position: Qt.vector3d(-4.15, -1.98, 23.76)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    Sprite {
        targetname: "p1_status1"
        position: Qt.vector3d(6.39, 0.58, 13.9)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    Sprite {
        targetname: "p1_status2"
        position: Qt.vector3d(6.39, 0.58, 14.09)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    Sprite {
        targetname: "p2_status2"
        position: Qt.vector3d(6.39, 0.58, 14.61)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    Sprite {
        targetname: "p2_status1"
        position: Qt.vector3d(6.39, 0.58, 14.8)
        source: "sprites/glow02.png"
        framerate: 10
        rendermode: 3
        renderamt: 128
        rendercolor: "#00c400"
    }

    ScientistDead {
        position: Qt.vector3d(24.48, 0, 1.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        pose: 2
        modelBody: 3
    }

    InfoDecal {
        position: Qt.vector3d(24.66, 0, 1.2)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(24.69, 0.63, 1.52)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(25.49, 0, 1)
        source: "decals/_blood2.png"
    }

    Battery {
        position: Qt.vector3d(24.88, 0.16, 1.2)
        eulerRotation: Qt.vector3d(0, -62, 0)
    }

    Battery {
        position: Qt.vector3d(25.2, 0.16, 1.28)
        eulerRotation: Qt.vector3d(0, 33, 0)
    }

    ScientistDead {
        position: Qt.vector3d(2.96, 0, 14.8)
        eulerRotation: Qt.vector3d(0, 19, 0)
        pose: 1
        modelBody: -1
    }

    InfoDecal {
        position: Qt.vector3d(2.99, 0, 14.75)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(2.44, 0, 14.82)
        source: "decals/_blood2.png"
    }

    ScientistDead {
        position: Qt.vector3d(-7.52, -2.56, 16.48)
        eulerRotation: Qt.vector3d(0, -124, 0)
        pose: 1
        modelBody: -1
    }

    ScientistDead {
        position: Qt.vector3d(-6.8, -2.56, 16.8)
        eulerRotation: Qt.vector3d(0, -4, 0)
        modelBody: -1
    }

    InfoDecal {
        position: Qt.vector3d(-7.47, -2.56, 16.42)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.77, -2.56, 16.79)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.37, -2.01, 17.44)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.16, -1.73, 16.75)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.16, -1.98, 15.95)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.16, -1.91, 16.21)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.16, -1.97, 17.04)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.86, -1.77, 17.44)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.16, -2.01, 16.76)
        source: "decals/_blood7.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.16, -1.78, 16.45)
        source: "decals/_blood7.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.05, -2.08, 17.44)
        source: "decals/_blood7.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.55, -1.7, 17.44)
        source: "decals/_blood7.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.96, -2.56, 16.25)
        source: "decals/_blood7.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.81, -2.56, 15.84)
        source: "decals/_blood7.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.26, -2.56, 17.03)
        source: "decals/_blood7.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.14, -2.56, 16.78)
        source: "decals/_blood1.png"
    }

    Barney {
        position: Qt.vector3d(-5.76, -0.01, 23.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-5.5, 0.63, 20.16)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-5.16, 0.57, 20.16)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.48, 0.68, 20.16)
        source: "decals/_blood7.png"
    }

    Wall {
        body: map.model_132
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_133
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    GlockclipItem {
        position: Qt.vector3d(-5.71, 0.5, 22.72)
        eulerRotation: Qt.vector3d(0, -50, 0)
    }

    RotatingButton {
        body: map.model_134
        target: "c3a2_steam01"
        position: Qt.vector3d(13.79, 0.59, 0.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 40
        wait: 2
        sounds: 21
        spawnflags: 96
        mins: Qt.vector3d(-0.11, -0.11, -0.04)
        maxs: Qt.vector3d(0.11, 0.11, 0.04)
    }

    AmbientGeneric {
        targetname: "c3a2_rumbles"
        position: Qt.vector3d(-4.62, -0.66, 5.64)
        message: "ambience/rocket_groan1.wav"
        soundLength: 3.6
        health: 10
        volstart: 10
        spawnflags: 49
    }

    Shake {
        targetname: "c3a2_rumbles"
        position: Qt.vector3d(-4.62, -0.62, 5.4)
        amplitude: 2
        frequency: 2.5
        duration: 5
        radius: 5
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_135
        target: "c3a2_rumbles"
        delay: 2
    }

    OnceTrigger {
        body: map.model_136
        target: "c3a2_rumbles"
    }

    Wall {
        body: map.model_137
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-3.52, -2.52, 23.08)
        eulerRotation: Qt.vector3d(0, -54, 0)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-3.98, -2.52, 23.08)
        eulerRotation: Qt.vector3d(0, -141, 0)
    }

    ScientistDead {
        position: Qt.vector3d(11.78, -2.56, 2.8)
        eulerRotation: Qt.vector3d(0, -41, 0)
        modelBody: 3
    }

    Healthkit {
        position: Qt.vector3d(11.94, -2.32, 2.44)
    }

    InfoDecal {
        position: Qt.vector3d(11.73, -2.56, 2.59)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.32, -1.86, 2.2)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(12.32, -2.02, 2.73)
        source: "decals/_blood5.png"
    }

    Healthkit {
        position: Qt.vector3d(12.06, -2.32, 2.12)
    }

    Light {
        targetname: "smtele_light20"
        position: Qt.vector3d(5.46, 0.72, -1.56)
        style: 41
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Sprite {
        targetname: "smtele_sprite20a"
        position: Qt.vector3d(5.46, 0.72, -1.56)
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
        targetname: "smtele_sprite20b"
        position: Qt.vector3d(5.46, 0.72, -1.56)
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
        targetname: "c3a2_20mm"
        position: Qt.vector3d(5.46, 0.72, -1.56)
        targets: [{ name: "smtele_sound20b", delay: 0.5 }, { name: "smtele_sprite20b", delay: 0 }, { name: "smtele_light20", delay: 0 }, { name: "smtele_beams20#1", delay: 1 }, { name: "smtele_beams20", delay: 0 }, { name: "smtele_light20#1", delay: 1 }, { name: "smtele_sprite20a", delay: 0 }, { name: "smtele_sound20a", delay: 0 }]
    }

    MonsterMaker {
        targetname: "c3a2_spawn20"
        target: "c3a2_20mm"
        position: Qt.vector3d(5.46, 0.24, -1.56)
        eulerRotation: Qt.vector3d(0, -106, 0)
        monstertype: "monster_alien_grunt"
        monsterComponent: AlienGrunt {}
        mins: Qt.vector3d(-0.32, 0, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
        monstercount: 1
        maxLiveChildren: 1
        delay: 2
    }

    AmbientGeneric {
        targetname: "smtele_sound20a"
        position: Qt.vector3d(5.46, 0.72, -1.56)
        message: "debris/beamstart2.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "smtele_sound20b"
        position: Qt.vector3d(5.46, 0.72, -1.56)
        message: "debris/beamstart7.wav"
        soundLength: 1.8
        health: 10
        spawnflags: 52
    }

    Beam {
        targetname: "smtele_beams20"
        position: Qt.vector3d(5.46, 0.72, -1.56)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "smtele_beams20"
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
}
