import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Hazard Course"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/t0a0b1/maps/lightmap.png")
    }

    Assets.T0a0b1_map {
        id: map
    }

    Assets.T0a0b1_map_hull0 {
        id: hull
    }

    Assets.T0a0b1_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/t0a0b1/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#182608"
        fogDensity: 0.32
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

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_5
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_6
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(15.82, -3.98, -13.97)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(12.42, -3.98, -13.97)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(19.14, -3.98, -13.97)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(22.47, -3.5, -12.42)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(16.31, -0.4, -18.32)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(14.07, -0.4, -18.32)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MomentaryDoor {
        body: map.model_9
        targetname: "momentary"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        mins: Qt.vector3d(18.72, -6.16, -12.44)
        maxs: Qt.vector3d(21.76, -6, -12.36)
    }

    Pushable {
        body: map.model_10
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_12
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Pushable {
        body: map.model_13
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    ChangeLevelTrigger {
        body: map.model_14
        nextMap: "t0a0a"
        landmark: "t0a0at0a0b"
    }

    InfoLandmark {
        targetname: "t0a0at0a0b"
        position: Qt.vector3d(14.64, -0.36, -18.36)
    }

    Illusionary {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 25
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Pushable {
        body: map.model_19
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_20
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Pushable {
        body: map.model_21
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Ladder {
        brush: map.model_22
        mins: Qt.vector3d(11.08, -2.56, -13.48)
        maxs: Qt.vector3d(11.4, -1.68, -13.44)
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    CrowbarItem {
        position: Qt.vector3d(-4, -0.86, -14.5)
    }

    Breakable {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(-4.02, -1.28, -12.44)
        maxs: Qt.vector3d(-3.24, 0, -11.48)
    }

    Breakable {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(-4.2, -1.28, -12.44)
        maxs: Qt.vector3d(-3.58, 0, -12.4)
    }

    Breakable {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(-4.2, -1.28, -12.4)
        maxs: Qt.vector3d(-4.16, 0, -11.48)
    }

    Breakable {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(-4.16, -1.28, -12.4)
        maxs: Qt.vector3d(-3.28, 0, -11.48)
    }

    Breakable {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(-4.16, -1.28, -12.4)
        maxs: Qt.vector3d(-3.28, -1.24, -11.52)
    }

    Breakable {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(-3.78, -1.28, -11.26)
        maxs: Qt.vector3d(-3.03, -1.24, -10.9)
    }

    Breakable {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(-4.2, -1.28, -11.32)
        maxs: Qt.vector3d(-3.73, -1.24, -10.8)
    }

    Breakable {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(-3.24, -1.28, -11.26)
        maxs: Qt.vector3d(-3.2, -1.05, -11.12)
    }

    Breakable {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(-3.2, -1.28, -11.16)
        maxs: Qt.vector3d(-2.32, 0, -11.12)
    }

    Breakable {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(-3.2, -1.28, -12.04)
        maxs: Qt.vector3d(-2.32, -1.24, -11.16)
    }

    Breakable {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(-2.8, -1.28, -11)
        maxs: Qt.vector3d(-2.26, -1.24, -9.72)
    }

    Breakable {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(-3.24, -1.28, -12.28)
        maxs: Qt.vector3d(-2.28, -0.41, -12.01)
    }

    Breakable {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 1
        mins: Qt.vector3d(-2.32, -1.28, -12.04)
        maxs: Qt.vector3d(-2.28, -0.15, -11.48)
    }

    Breakable {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(-2.32, -1.28, -11.76)
        maxs: Qt.vector3d(-2.28, 0, -11.12)
    }

    Breakable {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        material: 1
        mins: Qt.vector3d(-4.24, -1.29, -11.44)
        maxs: Qt.vector3d(-3.3, -0.35, -11.28)
    }

    Breakable {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-3.76, -1.32, -13.44)
        maxs: Qt.vector3d(-2.48, -0.36, -12.48)
    }

    Breakable {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(4.72, -2.2, -16.8)
        maxs: Qt.vector3d(5.36, -1.08, -16.16)
    }

    Breakable {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(5.36, -2.2, -16.8)
        maxs: Qt.vector3d(6, -1.08, -16.16)
    }

    Breakable {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(2.32, -2.2, -16.8)
        maxs: Qt.vector3d(2.96, -1.08, -16.16)
    }

    Light {
        targetname: "td9l"
        position: Qt.vector3d(-1.24, -0.4, -14.52)
        style: 32
        spawnflags: 1
    }

    Door {
        body: map.model_43
        targetname: "td9"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.08
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-1.4, -1.28, -15)
        maxs: Qt.vector3d(-1.32, -0.32, -14.04)
    }

    OnceTrigger {
        body: map.model_44
        target: "td9"
    }

    MultiManager {
        targetname: "td9mm"
        position: Qt.vector3d(-0.68, -0.28, -14.56)
        targets: [{ name: "crate2", delay: 0 }, { name: "td9l", delay: 0 }, { name: "td9", delay: 0 }]
    }

    OnceTrigger {
        body: map.model_45
        target: "td9mm"
    }

    Breakable {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-4.46, -1.28, -14.94)
        maxs: Qt.vector3d(-3.94, -0.92, -14.02)
    }

    Illusionary {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_50
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_51
        mins: Qt.vector3d(-10.28, -2.72, -9.96)
        maxs: Qt.vector3d(-10.24, -1.28, -9.64)
    }

    Illusionary {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_53
        targetname: "darkroomfalldoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1
        lip: 0.04
        wait: 3
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        unlockedSound: 3
        mins: Qt.vector3d(-9.16, -1.36, -8.24)
        maxs: Qt.vector3d(-8.52, -0.32, -8.16)
    }

    MultipleTrigger {
        body: map.model_54
        target: "darkroomfalldoor"
    }

    Breakable {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-8.12, -0.92, -6.22)
        maxs: Qt.vector3d(-7.08, -0.56, -6.18)
    }

    Breakable {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-6.58, -0.92, -5.36)
        maxs: Qt.vector3d(-6.54, -0.56, -4.32)
    }

    LightSpot {
        targetname: "darkrooml"
        position: Qt.vector3d(-12.22, 0.03, -5.3)
        style: 33
    }

    Light {
        targetname: "darkrooml"
        position: Qt.vector3d(-12.22, 0.1, -5.28)
        style: 33
    }

    LightSpot {
        targetname: "darkrooml"
        position: Qt.vector3d(-12.22, 0.18, -5.3)
        style: 33
    }

    LightSpot {
        targetname: "darkrooml"
        position: Qt.vector3d(-12.22, 0.03, -9.18)
        style: 33
    }

    Light {
        targetname: "darkrooml"
        position: Qt.vector3d(-12.22, 0.1, -9.16)
        style: 33
    }

    LightSpot {
        targetname: "darkrooml"
        position: Qt.vector3d(-12.22, 0.18, -9.18)
        style: 33
    }

    LightSpot {
        targetname: "darkrooml"
        position: Qt.vector3d(-15.15, 0.03, -9.18)
        style: 33
    }

    Light {
        targetname: "darkrooml"
        position: Qt.vector3d(-15.15, 0.1, -9.16)
        style: 33
    }

    LightSpot {
        targetname: "darkrooml"
        position: Qt.vector3d(-15.15, 0.18, -9.18)
        style: 33
    }

    LightSpot {
        targetname: "darkrooml"
        position: Qt.vector3d(-15.15, 0.03, -5.31)
        style: 33
    }

    Light {
        targetname: "darkrooml"
        position: Qt.vector3d(-15.15, 0.1, -5.29)
        style: 33
    }

    LightSpot {
        targetname: "darkrooml"
        position: Qt.vector3d(-15.15, 0.18, -5.31)
        style: 33
    }

    Barney {
        targetname: "loutbarney"
        position: Qt.vector3d(-8.76, -1.28, -5.32)
        eulerRotation: Qt.vector3d(0, -43, 0)
        spawnflags: 258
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

    Door {
        body: map.model_59
        targetname: "barneydarkroom"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        lip: 0.04
        lockedSound: 2
        unlockedSound: 3
        mins: Qt.vector3d(-9.16, -1.36, -6.24)
        maxs: Qt.vector3d(-8.52, -0.32, -6.16)
    }

    Wall {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(-7.38, -4.1, 5.95)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(-13.06, -4.1, 5.95)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Illusionary {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Light {
        targetname: "td10l"
        position: Qt.vector3d(-10.2, -1, 7.4)
        style: 34
        spawnflags: 1
    }

    Door {
        body: map.model_66
        targetname: "td10"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.08
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(-10.68, -1.88, 7.48)
        maxs: Qt.vector3d(-9.72, -0.92, 7.56)
    }

    Illusionary {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_71
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_72
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_74
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(-13.06, -4.1, 1.61)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(-7.38, -4.1, 1.61)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    OnceTrigger {
        body: map.model_75
        target: "duckjumpmm"
    }

    ScriptedSentence {
        targetname: "sent_jumpgap"
        position: Qt.vector3d(10.84, -1.04, -16.72)
        entity: "gapholo"
        sentence: "!HOLO_JUMPGAP"
        duration: 7
        radius: 5.12
        soundLength: 7.6
    }

    MultiManager {
        targetname: "duckjumpmm"
        position: Qt.vector3d(11.08, -1.04, -16.72)
        targets: [{ name: "sent_pushbox", delay: 9 }, { name: "sent_jumpgap", delay: 0 }]
        spawnflags: 1
    }

    ScriptedSentence {
        targetname: "sent_pushbox"
        position: Qt.vector3d(10.6, -1.04, -16.72)
        entity: "gapholo"
        sentence: "!HOLO_PUSHBOX"
        duration: 9
        radius: 5.12
        soundLength: 9.5
    }

    OnceTrigger {
        body: map.model_76
        target: "sent_pullbox"
    }

    ScriptedSentence {
        targetname: "sent_pullbox"
        position: Qt.vector3d(4.08, -1.44, -11.56)
        entity: "pullboxholo"
        sentence: "!HOLO_PULLBOX"
        duration: 14
        radius: 5.12
        soundLength: 14.7
    }

    OnceTrigger {
        body: map.model_77
        target: "sent_breakbox"
    }

    ScriptedSentence {
        targetname: "sent_breakbox"
        position: Qt.vector3d(-1.84, -0.48, -14.6)
        entity: "breakboxholo"
        sentence: "!HOLO_BREAKBOX"
        duration: 11
        radius: 5.12
        soundLength: 9.5
    }

    OnceTrigger {
        body: map.model_78
        target: "flashlightmm"
    }

    AmbientGeneric {
        targetname: "sent_flashlight"
        position: Qt.vector3d(-4.44, -0.36, -7.4)
        message: "holo/tr_holo_flashlight.wav"
        soundLength: 2.8
        health: 9
        spawnflags: 49
    }

    OnceTrigger {
        body: map.model_79
        target: "sent_lightoff"
    }

    AmbientGeneric {
        targetname: "sent_lightoff"
        position: Qt.vector3d(-14.04, -0.52, -0.52)
        message: "holo/tr_holo_lightoff.wav"
        soundLength: 5.2
        health: 9
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "crate1"
        position: Qt.vector3d(0.28, -1.2, -15.84)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 56
    }

    InfoDecal {
        position: Qt.vector3d(0.29, -0.52, -16.2)
        source: "decals/_med%23s1.png"
    }

    Light {
        targetname: "crate1"
        position: Qt.vector3d(0.29, -0.54, -16.16)
        style: 35
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "crate2"
        position: Qt.vector3d(0.84, -1.2, -15.84)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 56
    }

    Light {
        targetname: "crate2"
        position: Qt.vector3d(0.85, -0.54, -16.16)
        style: 36
        spawnflags: 49
    }

    InfoDecal {
        position: Qt.vector3d(0.84, -0.53, -16.2)
        source: "decals/_med%23s2.png"
    }

    OnceTrigger {
        body: map.model_80
        target: "crate1"
    }

    AmbientGeneric {
        targetname: "gap1"
        position: Qt.vector3d(10.16, -1.36, -9.24)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 56
    }

    InfoDecal {
        position: Qt.vector3d(10.15, -0.68, -8.88)
        source: "decals/_med%23s1.png"
    }

    Light {
        targetname: "gap1"
        position: Qt.vector3d(10.16, -0.7, -8.92)
        style: 37
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_81
        target: "gap1"
    }

    Button {
        body: map.model_82
        target: "duckjumpmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(11.43, -1.44, -15.48)
        maxs: Qt.vector3d(11.53, -1.26, -15.36)
    }

    Wall {
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Hologram {
        targetname: "gapholo"
        position: Qt.vector3d(11.44, -1.28, -15.04)
        eulerRotation: Qt.vector3d(0, 4, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    Button {
        body: map.model_84
        target: "sent_pullbox"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(5.16, -1.92, -9.89)
        maxs: Qt.vector3d(5.28, -1.74, -9.79)
    }

    Wall {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Hologram {
        targetname: "pullboxholo"
        position: Qt.vector3d(4.96, -1.84, -9.82)
        eulerRotation: Qt.vector3d(0, -86, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    Button {
        body: map.model_86
        target: "sent_breakbox"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-3.88, -1.04, -13.81)
        maxs: Qt.vector3d(-3.76, -0.86, -13.71)
    }

    Wall {
        body: map.model_87
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Hologram {
        targetname: "breakboxholo"
        position: Qt.vector3d(-4.1, -0.96, -13.76)
        eulerRotation: Qt.vector3d(0, -82, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    ScriptedSequence {
        targetname: "lightsoff"
        position: Qt.vector3d(-9.52, -1.28, -4.8)
        entity: "loutbarney"
        play: "intropush"
        moveTo: 1
        radius: 5.12
        angle: 90
    }

    MultiManager {
        targetname: "flashlightmm"
        position: Qt.vector3d(-5.04, -0.8, -7.16)
        targets: [{ name: "darkrooml", delay: 3 }, { name: "sent_flashlight", delay: 0 }, { name: "lightsoff", delay: 0 }]
    }

    EnvSound {
        position: Qt.vector3d(13.8, -1.12, -18.28)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(11.16, -1.12, -18.28)
        radius: 0.64
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(8.88, -1.12, -10.08)
        radius: 0.64
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(7.2, -1.44, -10.12)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(6, -1.48, -10.12)
        radius: 0.64
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-2.32, -0.72, -14.52)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(-3.32, -0.72, -9.52)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(-3.28, -0.72, -8.12)
        radius: 0.64
    }

    EnvSound {
        position: Qt.vector3d(-9.36, -0.72, -7.16)
        radius: 0.64
    }

    EnvSound {
        position: Qt.vector3d(-10.76, -0.72, -7.16)
        radius: 0.64
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-16, -0.72, -3.12)
        radius: 0.64
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-16.04, -0.72, -1.96)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(-13.04, -0.72, -0.48)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(-11.76, -0.72, -0.48)
        radius: 0.64
        roomtype: 20
    }

    EnvSound {
        position: Qt.vector3d(-10.16, -1.28, 6.88)
        radius: 0.64
        roomtype: 20
    }

    EnvSound {
        position: Qt.vector3d(-10.16, -1.28, 8.24)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(-6.8, -1.28, 15.44)
        radius: 0.64
        roomtype: 2
    }

    Cockroach {
        targetname: "pullboxholo"
        position: Qt.vector3d(4.2, -2.2, -8.92)
        eulerRotation: Qt.vector3d(0, -86, 0)
        spawnflags: 2052
    }

    Cockroach {
        targetname: "pullboxholo"
        position: Qt.vector3d(4.64, -2.2, -10.32)
        eulerRotation: Qt.vector3d(0, -86, 0)
        spawnflags: 2052
    }

    Cockroach {
        targetname: "pullboxholo"
        position: Qt.vector3d(3.04, -2.2, -16.44)
        eulerRotation: Qt.vector3d(0, -86, 0)
        spawnflags: 2052
    }

    Cockroach {
        targetname: "pullboxholo"
        position: Qt.vector3d(-3.56, -1.28, -11.36)
        eulerRotation: Qt.vector3d(0, -86, 0)
        spawnflags: 2052
    }

    Cockroach {
        targetname: "pullboxholo"
        position: Qt.vector3d(-11.64, -1.28, -9.48)
        eulerRotation: Qt.vector3d(0, -124, 0)
        spawnflags: 2052
    }

    Cockroach {
        targetname: "pullboxholo"
        position: Qt.vector3d(-11.96, -1.28, -10)
        eulerRotation: Qt.vector3d(0, -124, 0)
        spawnflags: 2052
    }

    Cockroach {
        targetname: "pullboxholo"
        position: Qt.vector3d(-13.84, -1.28, -7.56)
        eulerRotation: Qt.vector3d(0, -124, 0)
        spawnflags: 2052
    }

    Cockroach {
        targetname: "pullboxholo"
        position: Qt.vector3d(-14.76, -1.28, -7.44)
        eulerRotation: Qt.vector3d(0, -124, 0)
        spawnflags: 2052
    }

    Cockroach {
        targetname: "pullboxholo"
        position: Qt.vector3d(-14.96, -1.28, -5.2)
        eulerRotation: Qt.vector3d(0, -124, 0)
        spawnflags: 2052
    }

    Cockroach {
        targetname: "pullboxholo"
        position: Qt.vector3d(-16.12, -1.28, -1.8)
        eulerRotation: Qt.vector3d(0, -124, 0)
        spawnflags: 2052
    }

    InfoDecal {
        position: Qt.vector3d(-15.81, -1.28, -0.56)
        source: "decals/_turn2a.png"
    }

    Battery {
        position: Qt.vector3d(-11.64, -1.28, -10.12)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Battery {
        position: Qt.vector3d(-13.88, -1.28, -7.52)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Battery {
        position: Qt.vector3d(-16, -1.28, -5)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Battery {
        position: Qt.vector3d(-8.84, -1.28, -8.52)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Wall {
        body: map.model_88
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    OnceTrigger {
        body: map.model_94
        target: "PUSHTEXT"
    }

    OnceTrigger {
        body: map.model_95
        target: "PULLTEXT"
    }

    OnceTrigger {
        body: map.model_96
        target: "CROWBARTEXT"
    }

    OnceTrigger {
        body: map.model_97
        target: "LITEONTEXT"
    }

    OnceTrigger {
        body: map.model_98
        target: "LITEOFFTEXT"
    }

    Wall {
        body: map.model_99
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_100
        mins: Qt.vector3d(9.2, -2.56, -13.48)
        maxs: Qt.vector3d(9.52, -1.68, -13.44)
    }

    InfoDecal {
        position: Qt.vector3d(4.22, -2.2, -10.76)
        source: "decals/_arrow2d.png"
    }

    Wall {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_102
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 2
        spawnflags: 256
        mins: Qt.vector3d(-3.64, -1.3, -10)
        maxs: Qt.vector3d(-3, -1.28, -9.5)
    }

    Illusionary {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_104
        mins: Qt.vector3d(-3.48, -2.32, -6.56)
        maxs: Qt.vector3d(-3.16, -1.28, -6.48)
    }

    Player {
        id: player
        position: Qt.vector3d(-3.36, -0.76, -14.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    OnceTrigger {
        body: map.model_105
    }

    InfoDecal {
        position: Qt.vector3d(4.17, -2.2, -12.63)
        source: "decals/_turn2c.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.32, -1.28, -10.15)
        source: "decals/_crouch.png"
    }

    InfoDecal {
        position: Qt.vector3d(-3.31, -1.28, -9.36)
        source: "decals/_break.png"
    }

    Message {
        targetname: "PUSHTEXT"
        position: Qt.vector3d(10.88, -0.64, -15.68)
        message: "HZPUSH"
    }

    Message {
        targetname: "PULLTEXT"
        position: Qt.vector3d(4.8, -1.6, -10.88)
        message: "HZPULL"
    }

    Message {
        targetname: "CROWBARTEXT"
        position: Qt.vector3d(-3.52, -0.64, -14.4)
        message: "HZCROWBAR"
    }

    Message {
        targetname: "LITEONTEXT"
        position: Qt.vector3d(-5.44, -0.64, -7.04)
        message: "HZLITEON"
    }

    Message {
        targetname: "LITEOFFTEXT"
        position: Qt.vector3d(-13.44, -0.64, -0.32)
        message: "HZLITEOFF"
    }

    Breakable {
        body: map.model_106
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 1
        mins: Qt.vector3d(-7.96, -1.28, -8.04)
        maxs: Qt.vector3d(-7.04, -0.92, -7.52)
    }

    Battery {
        position: Qt.vector3d(-7.76, -0.92, -7.6)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Battery {
        position: Qt.vector3d(-7.28, -0.92, -7.6)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Illusionary {
        body: map.model_107
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_108
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Light {
        targetname: "td11l"
        position: Qt.vector3d(-6.8, -1, 16.16)
        style: 38
        spawnflags: 1
    }

    InfoLandmark {
        targetname: "t0a0b12"
        position: Qt.vector3d(-8.32, -0.76, 9.84)
    }

    ChangeLevelTrigger {
        body: map.model_109
        nextMap: "t0a0b2"
        landmark: "t0a0b12"
    }

    OnceTrigger {
        body: map.model_110
        target: "td10"
    }
}
