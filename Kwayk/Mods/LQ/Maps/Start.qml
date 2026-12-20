// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.SpatialAudio
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.LQ
import Kwayk.Mods.LQ.Assets

Map {
    id: root

    displayName: "Tainted Tech Threshold"
    worldtype: 2

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/start/maps/lightmap.png")
    }

    Start_map {
        id: map
    }

    Start_map_hull0 {
    }

    Start_map_clip {}

    Player {
        id: player
        position: Qt.vector3d(1.6, 4.24, 0)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    // func_wall
    Wall {
        body: map.model_1
    }

    Wall {
        body: map.model_2
    }

    PushTrigger {
        position: Qt.vector3d(-16.32, 1.68, 0)
        body: map.model_3
        mins: Qt.vector3d(-0.16, -1.52, -0.16)
        maxs: Qt.vector3d(0.16, 1.52, 0.16)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.5
    }

    PushTrigger {
        position: Qt.vector3d(-19.6, 3.58, 0)
        body: map.model_4
        mins: Qt.vector3d(-3.44, -0.1, -0.16)
        maxs: Qt.vector3d(3.44, 0.1, 0.16)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
    }

    PushTrigger {
        position: Qt.vector3d(-22.96, 2.38, 0)
        body: map.model_5
        mins: Qt.vector3d(-0.08, -1.1, -0.16)
        maxs: Qt.vector3d(0.08, 1.1, 0.16)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.5
    }

    Wall {
        body: map.model_18
    }

    Wall {
        body: map.model_19
    }

    Wall {
        body: map.model_20
    }

    Wall {
        body: map.model_21
    }

    Wall {
        body: map.model_23
    }

    Wall {
        body: map.model_27
    }

    Wall {
        body: map.model_28
    }

    Wall {
        spawnflags: 2048
        body: map.model_29
    }

    Wall {
        spawnflags: 1792
        body: map.model_30
    }

    MultipleTrigger {
        position: Qt.vector3d(-13.04, 0.64, 0)
        spawnflags: 2048
        mins: Qt.vector3d(-0.88, -0.64, -0.96)
        maxs: Qt.vector3d(0.88, 0.64, 0.96)
        body: map.model_6
        message: "easy skill"
        wait: 2
    }

    SetSkillTrigger {
        message: "0"
        body: map.model_7
    }

    SetSkillTrigger {
        message: "1"
        body: map.model_8
    }

    MultipleTrigger {
        position: Qt.vector3d(-9.6, 0.64, 2.56)
        spawnflags: 2048
        mins: Qt.vector3d(-0.96, -0.64, -0.96)
        maxs: Qt.vector3d(0.96, 0.64, 0.96)
        body: map.model_9
        message: "normal skill"
        wait: 2
    }

    MultipleTrigger {
        position: Qt.vector3d(-9.6, 0.64, -2.72)
        spawnflags: 2048
        mins: Qt.vector3d(-0.96, -0.64, -0.8)
        maxs: Qt.vector3d(0.96, 0.64, 0.8)
        body: map.model_10
        message: "hard skill"
        wait: 2
    }

    SetSkillTrigger {
        message: "2"
        body: map.model_11
    }

    MultipleTrigger {
        position: Qt.vector3d(-16.96, -1.92, -4.96)
        spawnflags: 2048
        mins: Qt.vector3d(-0.64, -0.64, -0.16)
        maxs: Qt.vector3d(0.64, 0.64, 0.16)
        body: map.model_12
        message: "nightmare!"
        wait: 2
    }

    TeleportDestination {
        position: Qt.vector3d(-21.6, 0.32, 0)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "tele_target_nightmare"
    }

    TeleportTrigger {
        position: Qt.vector3d(-16.96, -1.92, -0.88)
        target: "tele_target_nightmare"
        mins: Qt.vector3d(-0.64, -0.64, -0.08)
        maxs: Qt.vector3d(0.64, 0.64, 0.08)
        body: map.model_13
    }

    SetSkillTrigger {
        message: "3"
        body: map.model_14
    }

    // door + button
    Door {
        position: Qt.vector3d(-3.84, 1.76, 0)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_start"
        ownerName: "door_start"
        enemyName: "door_start"
        targetname: "door_start"
        movedir: Qt.vector3d(0, -1, 0)
        mins: Qt.vector3d(-0.64, -2.08, -1.28)
        maxs: Qt.vector3d(0.64, 2.08, 1.28)
        lip: 0.32
        speed: 1.5
        wait: -1
        sounds: 2
        spawnflags: 2048
        body: map.model_15
    }

    Button {
        position: Qt.vector3d(-4.54, 4.33, 0)
        eulerRotation: Qt.vector3d(0, 90, 0)
        mins: Qt.vector3d(-0.08, -0.11, -0.38)
        maxs: Qt.vector3d(0.08, 0.11, 0.38)
        wait: -1
        speed: 5
        sounds: 2
        spawnflags: 2048
        body: map.model_16
        target: "door_start"
    }

    ChangeLevelTrigger {
        position: Qt.vector3d(-28, 0.96, 0)
        spawnflags: 2049
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
        body: map.model_17
        map: "lq_e0m1"
    }

    SecretTrigger {
        position: Qt.vector3d(-16.96, -0.96, -5.8)
        mins: Qt.vector3d(-0.48, -0.08, -0.4)
        maxs: Qt.vector3d(0.48, 0.08, 0.4)
        body: map.model_22
    }

    // func_train + path_corners
    PathCorner {
        position: Qt.vector3d(-16.4, -0.72, -7.92)
        targetname: "pump3_2"
        target: "pump3_1"
        wait: 0.25
    }

    PathCorner {
        position: Qt.vector3d(-16.88, -0.72, -7.92)
        targetname: "pump2_2"
        target: "pump2_1"
        wait: 0.25
    }

    PathCorner {
        position: Qt.vector3d(-17.36, -0.72, -7.92)
        targetname: "pump1_2"
        target: "pump1_1"
        wait: 0.25
    }

    PathCorner {
        position: Qt.vector3d(-17.36, -1.18, -7.92)
        targetname: "pump1_1"
        target: "pump1_2"
        wait: 0
    }

    PathCorner {
        position: Qt.vector3d(-16.88, -1.18, -7.92)
        targetname: "pump2_1"
        target: "pump2_2"
        wait: 0
    }

    PathCorner {
        position: Qt.vector3d(-16.4, -1.18, -7.92)
        targetname: "pump3_1"
        target: "pump3_2"
        wait: 0
    }

    Train {
        position: Qt.vector3d(-16.96, -0.4, -8)
        target: "pump2_1"
        speed: 0.54
        sounds: 0
        body: map.model_24
        mins: Qt.vector3d(-0.08, -0.24, -0.08)
        maxs: Qt.vector3d(0.08, 0.24, 0.08)
    }

    Train {
        position: Qt.vector3d(-17.44, -0.4, -8)
        target: "pump1_1"
        speed: 0.46
        sounds: 0
        body: map.model_25
        mins: Qt.vector3d(-0.08, -0.24, -0.08)
        maxs: Qt.vector3d(0.08, 0.24, 0.08)
    }

    Train {
        position: Qt.vector3d(-16.48, -0.4, -8)
        target: "pump3_1"
        speed: 0.5
        sounds: 0
        body: map.model_26
        mins: Qt.vector3d(-0.08, -0.24, -0.08)
        maxs: Qt.vector3d(0.08, 0.24, 0.08)
    }

    Explobox {
        position: Qt.vector3d(-8.4, 0, -11.68)
    }

    Explobox {
        position: Qt.vector3d(-23.68, 0, -7.36)
    }

    Explobox {
        position: Qt.vector3d(-16.68, -0.8, -5.6)
    }

    Explobox {
        position: Qt.vector3d(-17.08, -0.8, -5.76)
    }

    Explobox {
        position: Qt.vector3d(-9.6, 0.32, -7.2)
    }

    Explobox {
        position: Qt.vector3d(-10.6, 0.32, -7.36)
    }

    Explobox {
        position: Qt.vector3d(-5.92, 0, -4.32)
        small: true
    }

    Explobox {
        position: Qt.vector3d(-16.76, -0.8, -5.92)
        small: true
    }

    Explobox {
        position: Qt.vector3d(-16.32, 0, -11.76)
    }

    Explobox {
        position: Qt.vector3d(-16.8, 0, -11)
    }

    Explobox {
        position: Qt.vector3d(-20.04, 0, -11)
    }

    AmbientCompHum {
        position: Qt.vector3d(-20.72, 0.8, 0)
    }

    Explobox {
        position: Qt.vector3d(-14.4, 0, -11.6)
    }

    Explobox {
        position: Qt.vector3d(-6.16, 0, -8.16)
    }

    AmbientDrone {
        position: Qt.vector3d(-28, 1.68, 0)
    }

    Explobox {
        position: Qt.vector3d(-7.16, 0, -11.84)
        small: true
    }

    AmbientDrip {
        position: Qt.vector3d(-18.8, -2.32, -3.76)
    }

    AmbientCompHum {
        position: Qt.vector3d(-14.64, 0.56, 13.36)
    }

    AmbientCompHum {
        position: Qt.vector3d(-14.64, 0.56, 13.36)
    }

    AmbientCompHum {
        position: Qt.vector3d(-18.48, 0.56, 13.36)
    }

    AmbientCompHum {
        position: Qt.vector3d(-9.84, 0.72, 8.24)
    }

    ViewThing {
        position: Qt.vector3d(-9.52, 0.24, -5.6)
        eulerRotation: Qt.vector3d(0, 180, 0)
        frame: 69
    }

    ViewThing {
        position: Qt.vector3d(-15.8, -0.68, -11)
        eulerRotation: Qt.vector3d(0, 45, 0)
        frame: 49
    }

    ViewThing {
        position: Qt.vector3d(-18.04, -2.3, -3.84)
        eulerRotation: Qt.vector3d(0, -135, 0)
        frame: 60
    }

    Crucified {
        position: Qt.vector3d(-15.69, -2.04, -0.99)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Crucified {
        position: Qt.vector3d(-18.25, -2.04, -0.99)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }
}
