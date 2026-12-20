import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Apprehension"
    startdark: true
    sounds: 1

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a3e/maps/lightmap.png")
    }

    Assets.C2a3e_map {
        id: map
    }

    Assets.C2a3e_map_hull0 {
        id: hull
    }

    Assets.C2a3e_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a3e/meshes/solid_0_hull0_mesh.mesh")
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-80, 0, 0)
    }

    Breakable {
        body: map.model_2
        targetname: "box01"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 75
        material: 1
        spawnflags: 1
        mins: Qt.vector3d(-1.4, 4.68, 27.76)
        maxs: Qt.vector3d(-0.44, 5.96, 28.72)
    }

    Breakable {
        body: map.model_3
        targetname: "box04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 75
        material: 1
        mins: Qt.vector3d(-3.24, 4.68, 26.84)
        maxs: Qt.vector3d(-2.28, 5.96, 27.8)
    }

    Breakable {
        body: map.model_4
        targetname: "box02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 75
        material: 1
        spawnflags: 1
        mins: Qt.vector3d(-2.24, 4.68, 26.52)
        maxs: Qt.vector3d(-0.96, 5.64, 27.48)
    }

    OnceTrigger {
        body: map.model_5
        target: "compactormm"
    }

    PathTrack {
        targetname: "2wall01"
        target: "2wall02"
        position: Qt.vector3d(-1.6, 4.68, 25.72)
    }

    PathTrack {
        targetname: "2wall04"
        position: Qt.vector3d(-1.6, 4.68, 27.2)
    }

    PathTrack {
        targetname: "1wall05"
        position: Qt.vector3d(-1.6, 4.68, 27.44)
        message: "compactorshake"
    }

    PathTrack {
        targetname: "1wall01"
        target: "1wall02"
        position: Qt.vector3d(-1.6, 4.68, 28.92)
    }

    MultiManager {
        targetname: "compactor"
        position: Qt.vector3d(0.28, 5.2, 26.8)
        targets: [{ name: "wall2", delay: 0 }, { name: "wall1", delay: 0 }]
    }

    TrackTrain {
        body: map.model_6
        targetname: "wall1"
        target: "1wall01"
        position: Qt.vector3d(-10.64, 14, -1.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.05
        height: 0.04
        wheels: 5.08
        dmg: 1000
        sounds: 2
    }

    PathTrack {
        targetname: "1wall02"
        target: "1wall03"
        position: Qt.vector3d(-1.6, 4.68, 28.72)
        message: "box01"
    }

    PathTrack {
        targetname: "2wall02"
        target: "2wall03"
        position: Qt.vector3d(-1.6, 4.68, 26.52)
        message: "box02"
    }

    PathTrack {
        targetname: "2wall03"
        target: "2wall04"
        position: Qt.vector3d(-1.6, 4.68, 26.66)
        message: "box03"
    }

    Breakable {
        body: map.model_7
        targetname: "box03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 6
        spawnflags: 1
        mins: Qt.vector3d(-0.28, 4.68, 26.68)
        maxs: Qt.vector3d(0.82, 5, 27.86)
    }

    PathTrack {
        targetname: "1wall03"
        target: "1wall04"
        position: Qt.vector3d(-1.6, 4.68, 27.8)
        message: "box04"
    }

    Breakable {
        body: map.model_8
        targetname: "box05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 257
        mins: Qt.vector3d(-4, 4.68, 26.98)
        maxs: Qt.vector3d(-3.36, 5.8, 27.62)
    }

    PathTrack {
        targetname: "1wall04"
        target: "1wall05"
        position: Qt.vector3d(-1.6, 4.68, 27.62)
        message: "box05"
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_10
        mins: Qt.vector3d(-4, 4.68, 25.36)
        maxs: Qt.vector3d(-3.68, 7.72, 25.4)
    }

    Ladder {
        brush: map.model_11
        mins: Qt.vector3d(0.48, 4.68, 29.08)
        maxs: Qt.vector3d(0.8, 7.72, 29.12)
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-75, 0, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-75, 0, 0)
    }

    TrackTrain {
        body: map.model_13
        targetname: "wall2"
        target: "2wall01"
        position: Qt.vector3d(-18.48, 14, -0.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.05
        height: 0.04
        wheels: 5.08
        dmg: 1000
        sounds: 2
        volume: 10
    }

    ChangeLevelTrigger {
        body: map.model_14
        nextMap: "c2a4"
        landmark: "c2a3d4"
    }

    Breakable {
        body: map.model_15
        targetname: "box03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 1
        spawnflags: 1
        mins: Qt.vector3d(-0.52, 4.68, 27.24)
        maxs: Qt.vector3d(0.03, 5.44, 27.72)
    }

    Breakable {
        body: map.model_16
        targetname: "box03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 1
        spawnflags: 1
        mins: Qt.vector3d(-0.8, 4.68, 26.64)
        maxs: Qt.vector3d(-0.2, 5.14, 27.1)
    }

    Breakable {
        body: map.model_17
        targetname: "box03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(-0.64, 4.9, 26.66)
        maxs: Qt.vector3d(-0.32, 5.22, 26.98)
    }

    CameraTrigger {
        targetname: "camera_drag"
        target: "camera_target"
        position: Qt.vector3d(11.6, 25.36, -13.52)
        wait: 19
        eulerRotation: Qt.vector3d(90, 0, 0)
        spawnflags: 4
    }

    HumanGrunt {
        targetname: "drag_grunt1"
        position: Qt.vector3d(10.8, 25.04, -13.92)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 130
    }

    HumanGrunt {
        targetname: "drag_grunt2"
        position: Qt.vector3d(10.8, 25.04, -13.12)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 130
    }

    Train {
        body: map.model_18
        targetname: "camera_target"
        target: "target_path"
        position: Qt.vector3d(18.48, 27.92, -13.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.16, -0.28, -0.16)
        maxs: Qt.vector3d(0.16, -0.04, 0.16)
    }

    MultiManager {
        targetname: "draggers"
        position: Qt.vector3d(26.88, 25.12, -12.88)
        targets: [{ name: "snoop6", delay: 13.6 }, { name: "snoop5", delay: 11 }, { name: "snoop4", delay: 8.4 }, { name: "snoop3", delay: 4.9 }, { name: "snoop2", delay: 3.1 }, { name: "snoop1", delay: 1 }]
    }

    ScriptedSentence {
        targetname: "snoop1"
        position: Qt.vector3d(26.48, 25.04, -14.4)
        entity: "drag_grunt1"
        sentence: "!HG_DRAG1A"
        duration: 1.9
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 10
        soundLength: 2.2
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "snoop2"
        position: Qt.vector3d(25.84, 25.04, -14.4)
        entity: "drag_grunt2"
        sentence: "!HG_DRAG2A"
        duration: 1.6
        refire: 3
        radius: 5.12
        attenuation: 3
        soundLength: 1.9
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "snoop3"
        position: Qt.vector3d(25.2, 25.04, -14.4)
        entity: "drag_grunt1"
        sentence: "!HG_DRAG3A"
        duration: 3.2
        refire: 3
        radius: 5.12
        attenuation: 3
        soundLength: 3.5
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "snoop4"
        position: Qt.vector3d(24.56, 25.04, -14.4)
        entity: "drag_grunt2"
        sentence: "!HG_DRAG4A"
        duration: 2.4
        refire: 3
        radius: 5.12
        attenuation: 3
        soundLength: 2.7
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "snoop5"
        position: Qt.vector3d(23.92, 25.04, -14.4)
        entity: "drag_grunt1"
        sentence: "!HG_DRAG5A"
        duration: 1.9
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 10
        soundLength: 2.2
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "snoop6"
        position: Qt.vector3d(23.28, 25.04, -14.4)
        entity: "drag_grunt2"
        sentence: "!HG_DRAG6A"
        duration: 1.9
        refire: 3
        radius: 5.12
        attenuation: 3
        soundLength: 3
        spawnflags: 5
    }

    MultiManager {
        targetname: "wottadrag"
        position: Qt.vector3d(26.88, 25.12, -12.64)
        targets: [{ name: "fadeout", delay: 15 }, { name: "hallway", delay: 0 }, { name: "camera_drag", delay: 0 }, { name: "laugh1", delay: 22 }, { name: "intro_box", delay: 24 }, { name: "compactor_clang", delay: 24 }, { name: "fadein2", delay: 22 }, { name: "compactor_teleport", delay: 18 }, { name: "fadein", delay: 0 }, { name: "camera_target", delay: 0 }, { name: "draggers", delay: 2 }]
    }

    InfoLandmark {
        targetname: "c2a3de"
        position: Qt.vector3d(25.44, 24.96, -17.16)
    }

    Train {
        body: map.model_19
        targetname: "hallway"
        target: "hall1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.64
        spawnflags: 8
        mins: Qt.vector3d(6.24, 24.88, -14.8)
        maxs: Qt.vector3d(26.96, 28.4, -12.4)
    }

    Fade {
        targetname: "fadein"
        position: Qt.vector3d(26.56, 25.12, -12.88)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 2
        duration: 3
        spawnflags: 1
    }

    ChangeLevelTrigger {
        body: map.model_20
        nextMap: "c2a3d"
        landmark: "c2a3de"
        spawnflags: 2
    }

    PathCorner {
        targetname: "target_path"
        target: "target_path01"
        position: Qt.vector3d(11.53, 26.88, -13)
    }

    PathCorner {
        targetname: "target_path01"
        target: "target_path02"
        position: Qt.vector3d(11.53, 26.88, -14.16)
    }

    PathCorner {
        targetname: "target_path02"
        target: "target_path03"
        position: Qt.vector3d(11.53, 26.88, -13.12)
    }

    PathCorner {
        targetname: "target_path03"
        target: "target_path04"
        position: Qt.vector3d(11.53, 26.88, -13.84)
    }

    PathCorner {
        targetname: "target_path04"
        position: Qt.vector3d(11.53, 26.88, -13.44)
    }

    Fade {
        targetname: "fadeout"
        position: Qt.vector3d(25.84, 25.12, -12.64)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 10
        duration: 2
    }

    TeleportDestination {
        targetname: "dest_compactor"
        position: Qt.vector3d(-3.76, 6.96, 26.16)
        eulerRotation: Qt.vector3d(0, -100, 0)
    }

    TeleportTrigger {
        body: map.model_21
        target: "dest_compactor"
        master: "compactor_teleport"
    }

    MultiSource {
        targetname: "compactor_teleport"
        position: Qt.vector3d(25.2, 25.12, -12.64)
    }

    Fade {
        targetname: "fadein2"
        position: Qt.vector3d(25.6, 25.12, -12.64)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 2
        duration: 3
        spawnflags: 1
    }

    Breakable {
        body: map.model_22
        targetname: "intro_box"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 1
        mins: Qt.vector3d(-4, 4.68, 25.92)
        maxs: Qt.vector3d(-3.36, 6.44, 26.56)
    }

    AmbientGeneric {
        targetname: "compactor_clang"
        position: Qt.vector3d(26.56, 25.12, -12.64)
        message: "/DOORS/doorstop8.wav"
        soundLength: 1.4
        health: 10
        fadein: 2
        spawnflags: 33
    }

    Player {
        id: player
        position: Qt.vector3d(-3.76, 7.04, 26.24)
        eulerRotation: Qt.vector3d(0, 166, 0)
    }

    CrowbarItem {
        position: Qt.vector3d(1.04, 7.12, 26.24)
        eulerRotation: Qt.vector3d(0, -100, 0)
    }

    Breakable {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        spawnflags: 386
        mins: Qt.vector3d(-1.64, 4.64, 27.96)
        maxs: Qt.vector3d(-0.92, 4.68, 28.68)
    }

    MultiManager {
        targetname: "compactormm"
        position: Qt.vector3d(-2.72, 4.68, 26.32)
        targets: [{ name: "compactorsound", delay: 2 }, { name: "compactor", delay: 4 }]
    }

    AmbientGeneric {
        targetname: "compactorsound"
        position: Qt.vector3d(-2.44, 4.84, 26.32)
        message: "Ambience/LOADER_HYDRA1.WAV"
        soundLength: 1.2
        health: 10
        spawnflags: 56
    }

    Wall {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "dest_grunt2"
        position: Qt.vector3d(11.68, 25.04, -13.12)
        entity: "drag_grunt2"
        play: "walk1"
        idle: "dragright"
        moveTo: 4
        radius: 10.24
        angle: 270
        spawnflags: 96
    }

    ScriptedSequence {
        targetname: "dest_grunt1"
        position: Qt.vector3d(11.68, 25.04, -13.92)
        entity: "drag_grunt1"
        play: "walk1"
        idle: "dragleft"
        moveTo: 4
        radius: 10.24
        angle: 270
        spawnflags: 96
    }

    PathCorner {
        targetname: "hall1"
        target: "hall2"
        position: Qt.vector3d(17.28, 26.64, -13.6)
    }

    PathCorner {
        targetname: "hall2"
        position: Qt.vector3d(6.48, 26.64, -13.6)
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-70, -5, 0)
    }

    InfoLandmark {
        targetname: "c2a3d4"
        position: Qt.vector3d(-1.28, 1.92, 22.52)
    }

    Trigger {
        body: map.model_26
    }

    Breakable {
        body: map.model_27
        targetname: "box03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 6
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-0.4, 4.68, 26.68)
        maxs: Qt.vector3d(0.8, 5, 27.84)
    }

    Breakable {
        body: map.model_28
        targetname: "box04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 75
        material: 1
        mins: Qt.vector3d(-2.64, 5.96, 27.28)
        maxs: Qt.vector3d(-2.32, 6.28, 27.6)
    }

    Breakable {
        body: map.model_29
        targetname: "box04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 75
        material: 1
        mins: Qt.vector3d(-3.2, 5.96, 27.32)
        maxs: Qt.vector3d(-2.72, 6.44, 27.8)
    }

    Breakable {
        body: map.model_30
        targetname: "box04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 75
        material: 1
        mins: Qt.vector3d(-2.8, 5.96, 26.76)
        maxs: Qt.vector3d(-2.32, 6.44, 27.24)
    }

    Breakable {
        body: map.model_31
        targetname: "box04"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 75
        material: 1
        mins: Qt.vector3d(-3.36, 6.44, 27.32)
        maxs: Qt.vector3d(-3.04, 6.76, 27.64)
    }

    Breakable {
        body: map.model_32
        targetname: "box05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        mins: Qt.vector3d(-4, 5.8, 26.98)
        maxs: Qt.vector3d(-3.36, 6.44, 27.62)
    }

    Breakable {
        body: map.model_33
        targetname: "box05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        mins: Qt.vector3d(-3.94, 6.44, 27.08)
        maxs: Qt.vector3d(-3.46, 6.92, 27.56)
    }

    PushTrigger {
        brush: map.model_34
        targetname: "breakfall"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 5
        mins: Qt.vector3d(-1.44, 1.84, 28.08)
        maxs: Qt.vector3d(-1.12, 4.16, 28.64)
    }

    OnceTrigger {
        body: map.model_35
        target: "breakfall"
    }

    Breakable {
        body: map.model_36
        targetname: "box05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        mins: Qt.vector3d(-4, 6.92, 26.96)
        maxs: Qt.vector3d(-3.54, 7, 27.7)
    }

    Breakable {
        body: map.model_37
        targetname: "box05"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        mins: Qt.vector3d(-4, 7, 26.88)
        maxs: Qt.vector3d(-3.74, 7.08, 27.56)
    }

    Breakable {
        body: map.model_38
        targetname: "intro_box"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4, 5.92, 25.84)
        maxs: Qt.vector3d(-3.36, 7.68, 25.92)
    }

    Breakable {
        body: map.model_39
        targetname: "intro_box"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-4, 5.92, 26.56)
        maxs: Qt.vector3d(-3.36, 7.68, 26.64)
    }

    Breakable {
        body: map.model_40
        targetname: "intro_box"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-3.36, 5.92, 25.84)
        maxs: Qt.vector3d(-3.28, 7.68, 26.64)
    }
}
