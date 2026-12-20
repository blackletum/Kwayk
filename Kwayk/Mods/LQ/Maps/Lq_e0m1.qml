// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ
import Kwayk.Mods.LQ.Assets

Map {
    id: root

    displayName: "Baseless Base Banter"
    worldtype: 2

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/lq_e0m1/maps/lightmap.png")
    }

    Lq_e0m1_map {
        id: map
    }

    Lq_e0m1_map_hull0 {
    }

    Lq_e0m1_map_clip {}

    Player {
        id: player
        classname: "player"
        position: Qt.vector3d(-20.48, 3.04, -5.12)
        eulerRotation: Qt.vector3d(0, 15, 0)
    }

    Plat {
        position: Qt.vector3d(-1.28, -1.4, -2.56)
        targetname: "plat1"
        mins: Qt.vector3d(-0.64, -1.4, -0.64)
        maxs: Qt.vector3d(0.64, 1.4, 0.64)
        body: map.model_1
    }

    Button {
        position: Qt.vector3d(6.72, -2.88, -3.92)
        movedir: Qt.vector3d(0, -1, 0)
        mins: Qt.vector3d(-0.44, -0.32, -0.44)
        maxs: Qt.vector3d(0.44, 0.32, 0.44)
        wait: 0.05
        sounds: 1
        lip: 0.24
        body: map.model_2
    }

    Door {
        position: Qt.vector3d(4.96, -2.08, -6.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_3"
        targetname: "door_afterkey1"
        mins: Qt.vector3d(-0.08, -0.64, -0.4)
        maxs: Qt.vector3d(0.08, 0.64, 0.4)
        wait: -1
        sounds: 2
        lip: 0.24
        body: map.model_3
        ownerName: "door_3"
        enemyName: "door_4"
    }

    Door {
        position: Qt.vector3d(4.96, -2.08, -6.44)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_4"
        targetname: "door_afterkey1"
        mins: Qt.vector3d(-0.08, -0.64, -0.36)
        maxs: Qt.vector3d(0.08, 0.64, 0.36)
        wait: -1
        sounds: 2
        lip: 0.16
        body: map.model_4
        ownerName: "door_3"
        enemyName: "door_3"
    }

    OnceTrigger {
        position: Qt.vector3d(-0.68, -2.08, -2.96)
        target: "plat1"
        mins: Qt.vector3d(-1.16, -0.64, -1.04)
        maxs: Qt.vector3d(1.16, 0.64, 1.04)
        body: map.model_5
    }

    Door {
        position: Qt.vector3d(-0.28, 0.64, 9.92)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_6"
        mins: Qt.vector3d(-0.36, -0.64, -0.16)
        maxs: Qt.vector3d(0.36, 0.64, 0.16)
        wait: -1
        sounds: 2
        spawnflags: 2056
        lip: 0.16
        body: map.model_6
        ownerName: "door_6"
        enemyName: "door_7"
    }

    Door {
        position: Qt.vector3d(0.24, 0.64, 9.92)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_7"
        mins: Qt.vector3d(-0.4, -0.64, -0.16)
        maxs: Qt.vector3d(0.4, 0.64, 0.16)
        wait: -1
        sounds: 2
        spawnflags: 2056
        lip: 0.24
        body: map.model_7
        ownerName: "door_6"
        enemyName: "door_6"
    }

    ChangeLevelTrigger {
        position: Qt.vector3d(-7.04, 2.64, 14.08)
        map: "lq_e0m2"
        spawnflags: 2048
        mins: Qt.vector3d(-0.32, -0.72, -0.32)
        maxs: Qt.vector3d(0.32, 0.72, 0.32)
        body: map.model_8
    }

    SecretTrigger {
        position: Qt.vector3d(14.56, -2.72, 0.96)
        mins: Qt.vector3d(-0.48, -0.08, -0.48)
        maxs: Qt.vector3d(0.48, 0.08, 0.48)
        body: map.model_9
    }

    SecretDoor {
        position: Qt.vector3d(11.04, -3.92, 0.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        wait: -1
        t_length: 0.56
        mins: Qt.vector3d(-0.08, -0.4, -0.32)
        maxs: Qt.vector3d(0.08, 0.4, 0.32)
        body: map.model_10
    }

    TeleportDestination {
        position: Qt.vector3d(-1.28, 0.16, -2.4)
        eulerRotation: Qt.vector3d(0, -45, 0)
        targetname: "tele_repop1_1"
    }

    TeleportDestination {
        position: Qt.vector3d(-1.28, 0.16, 1.84)
        eulerRotation: Qt.vector3d(0, -15, 0)
        targetname: "tele_repop1_2"
    }

    TeleportDestination {
        position: Qt.vector3d(-1.12, 0.16, 3.28)
        eulerRotation: Qt.vector3d(0, -15, 0)
        targetname: "tele_repop1_3"
    }

    TeleportTrigger {
        position: Qt.vector3d(16.32, -9.56, 11.84)
        targetname: "repop1"
        target: "tele_repop1_1"
        spawnflags: 2
        mins: Qt.vector3d(-0.32, -0.04, -0.32)
        maxs: Qt.vector3d(0.32, 0.04, 0.32)
        body: map.model_11
    }

    TeleportTrigger {
        position: Qt.vector3d(16.32, -9.56, 10.56)
        targetname: "repop1"
        target: "tele_repop1_2"
        spawnflags: 2
        mins: Qt.vector3d(-0.32, -0.04, -0.32)
        maxs: Qt.vector3d(0.32, 0.04, 0.32)
        body: map.model_12
    }

    TeleportTrigger {
        position: Qt.vector3d(16.32, -9.56, 9.28)
        targetname: "repop1"
        target: "tele_repop1_3"
        spawnflags: 2
        mins: Qt.vector3d(-0.32, -0.04, -0.32)
        maxs: Qt.vector3d(0.32, 0.04, 0.32)
        body: map.model_13
    }

    OnceTrigger {
        position: Qt.vector3d(9.6, -1.36, -0.72)
        target: "repop1"
        mins: Qt.vector3d(-1.28, -2.96, -0.08)
        maxs: Qt.vector3d(1.28, 2.96, 0.08)
        body: map.model_14
    }

    Door {
        position: Qt.vector3d(-9.28, 0.32, -6.16)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_15"
        mins: Qt.vector3d(-0.16, -0.64, -0.4)
        maxs: Qt.vector3d(0.16, 0.64, 0.4)
        sounds: 2
        lip: 0.24
        body: map.model_15
        ownerName: "door_15"
        enemyName: "door_16"
    }

    Door {
        position: Qt.vector3d(-9.28, 0.32, -6.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_16"
        mins: Qt.vector3d(-0.16, -0.64, -0.36)
        maxs: Qt.vector3d(0.16, 0.64, 0.36)
        sounds: 2
        lip: 0.16
        body: map.model_16
        ownerName: "door_15"
        enemyName: "door_15"
    }

    DoorTrigger {
        ownerName: "door_15"
    }

    PathCorner {
        position: Qt.vector3d(-5.68, -0.08, -8.24)
        targetname: "path1_c1"
        target: "path1_c2"
    }

    PathCorner {
        position: Qt.vector3d(-5.68, -0.08, -4.88)
        targetname: "path1_c2"
        target: "path1_c1"
    }

    Wall {
        position: Qt.vector3d(-16.88, 0.72, -12.08)
        spawnflags: 1792
        mins: Qt.vector3d(-0.08, -1.04, -0.72)
        maxs: Qt.vector3d(0.08, 1.04, 0.72)
        body: map.model_17
    }

    PathCorner {
        position: Qt.vector3d(-4.08, 0.24, -0.88)
        targetname: "path2_c1"
        target: "path2_c2"
    }

    PathCorner {
        position: Qt.vector3d(0.88, 0.24, -0.88)
        targetname: "path2_c2"
        target: "path2_c1"
    }

    AmbientCompHum {
        position: Qt.vector3d(4.56, 3.12, 7.6)
    }

    InfoIntermission {
        position: Qt.vector3d(0.08, 0.64, 1.6)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Explobox {
        position: Qt.vector3d(-2.72, 0, -1.44)
    }

    Explobox {
        position: Qt.vector3d(-6.24, -0.32, -8.8)
    }

    Explobox {
        position: Qt.vector3d(-4.96, -0.32, -8.48)
    }

    Explobox {
        position: Qt.vector3d(-4.64, -0.32, -6.24)
    }

    Explobox {
        position: Qt.vector3d(-4.8, -0.32, -4.64)
    }

    Explobox {
        position: Qt.vector3d(-3.36, 0, -7.84)
    }

    Explobox {
        position: Qt.vector3d(3.12, 0, 3.6)
    }

    Explobox {
        position: Qt.vector3d(1.84, 0, 2.64)
    }

    Explobox {
        position: Qt.vector3d(-2.64, 0, 5.04)
    }

    Explobox {
        position: Qt.vector3d(0.64, 0, -1.44)
    }

    Button {
        position: Qt.vector3d(-8.48, 2.24, 2.84)
        eulerRotation: Qt.vector3d(0, 180, 0)
        target: "exit_door"
        mins: Qt.vector3d(-0.16, -0.16, -0.04)
        maxs: Qt.vector3d(0.16, 0.16, 0.04)
        wait: -1
        spawnflags: 2048
        body: map.model_18
    }

    Door {
        position: Qt.vector3d(-7.04, 2.4, 3.2)
        objectName: "door_19"
        targetname: "exit_door"
        movedir: Qt.vector3d(0, 1, 0)
        mins: Qt.vector3d(-0.8, -0.64, -0.08)
        maxs: Qt.vector3d(0.8, 0.64, 0.08)
        wait: -1
        speed: 0.25
        sounds: 2
        spawnflags: 2048
        body: map.model_19
        ownerName: "door_19"
        enemyName: "door_19"
    }

    OnceTrigger {
        position: Qt.vector3d(-1.28, 0.64, -2)
        target: "plat1"
        spawnflags: 1792
        mins: Qt.vector3d(-0.64, -0.64, -0.08)
        maxs: Qt.vector3d(0.64, 0.64, 0.08)
        body: map.model_20
    }

    OnceTrigger {
        position: Qt.vector3d(4.96, -2.08, -6.72)
        target: "door_afterkey1"
        spawnflags: 1792
        mins: Qt.vector3d(-0.48, -0.64, -0.64)
        maxs: Qt.vector3d(0.48, 0.64, 0.64)
        body: map.model_21
    }

    SecretDoor {
        position: Qt.vector3d(-2, -2.08, -6.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
        wait: -2
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        body: map.model_22
    }

    SecretTrigger {
        position: Qt.vector3d(-2.16, -2.08, -6.72)
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        body: map.model_23
    }

    SecretDoor {
        position: Qt.vector3d(8.32, 2.4, 5.37)
        eulerRotation: Qt.vector3d(0, 90, 0)
        wait: -1
        t_length: 0.48
        mins: Qt.vector3d(-0.32, -0.48, -0.03)
        maxs: Qt.vector3d(0.32, 0.48, 0.03)
        body: map.model_24
    }

    SecretTrigger {
        position: Qt.vector3d(8.32, 2.4, 5.24)
        mins: Qt.vector3d(-0.32, -0.48, -0.04)
        maxs: Qt.vector3d(0.32, 0.48, 0.04)
        body: map.model_25
    }


    // monsters

    Enforcer {
        position: Qt.vector3d(3.92, -2.48, -8.04)
        eulerRotation: Qt.vector3d(0, -120, 0)
        spawnflags: 1
    }

    Soldier {
        position: Qt.vector3d(2.08, -2.48, -2.96)
        eulerRotation: Qt.vector3d(0, -45, 0)
        spawnflags: 1
    }

    Soldier {
        position: Qt.vector3d(2.68, -2.48, -2.36)
        eulerRotation: Qt.vector3d(0, -45, 0)
        spawnflags: 1
    }

    Soldier {
        position: Qt.vector3d(1.28, -2.48, -2.64)
        eulerRotation: Qt.vector3d(0, -45, 0)
        spawnflags: 257
    }

    Enforcer {
        position: Qt.vector3d(0.6, -2.48, -3.68)
        eulerRotation: Qt.vector3d(0, -45, 0)
        spawnflags: 257
    }

    Soldier {
        position: Qt.vector3d(7.6, -1.2, 1.2)
        eulerRotation: Qt.vector3d(0, 165, 0)
    }

    Enforcer {
        position: Qt.vector3d(10.36, -2.48, -7.2)
        eulerRotation: Qt.vector3d(0, 165, 0)
    }

    Dog {
        position: Qt.vector3d(7.52, -1.2, 3.68)
        eulerRotation: Qt.vector3d(0, 165, 0)
        spawnflags: 1
    }

    Dog {
        position: Qt.vector3d(10.24, -1.2, 0.48)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 257
    }

    Soldier {
        position: Qt.vector3d(-1.44, 0.24, 6.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Soldier {
        position: Qt.vector3d(1.12, 0.24, 7.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Soldier {
        position: Qt.vector3d(4, -1.2, 4.8)
        eulerRotation: Qt.vector3d(0, 105, 0)
        spawnflags: 257
    }

    Soldier {
        position: Qt.vector3d(0, -2.48, -6.4)
        eulerRotation: Qt.vector3d(0, 165, 0)
        spawnflags: 1
    }

    Soldier {
        position: Qt.vector3d(4.32, 2, 5.6)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    Soldier {
        position: Qt.vector3d(3.84, 2, 6.24)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    Dog {
        position: Qt.vector3d(7.2, 2, 6.24)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 1
    }

    Soldier {
        position: Qt.vector3d(8.64, 2, 10.24)
        eulerRotation: Qt.vector3d(0, 165, 0)
        spawnflags: 1
    }

    Soldier {
        position: Qt.vector3d(-0.48, 2, 2.72)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Enforcer {
        position: Qt.vector3d(0.48, 2, 2.72)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 257
    }

    Enforcer {
        position: Qt.vector3d(-4, 2, 2.24)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 1
    }

    Enforcer {
        position: Qt.vector3d(-3.52, 2, 1.6)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 1
    }

    Enforcer {
        position: Qt.vector3d(-2.4, 2, 1.92)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 257
    }

    Dog {
        position: Qt.vector3d(-7.2, 1.36, 12.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Dog {
        position: Qt.vector3d(-6.4, 1.36, 11.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Enforcer {
        position: Qt.vector3d(-6.4, 2.16, 13.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Soldier {
        position: Qt.vector3d(-4.64, 2.16, 10.08)
        eulerRotation: Qt.vector3d(0, 105, 0)
        spawnflags: 1
    }

    Soldier {
        position: Qt.vector3d(-8.8, 2.16, 9.6)
        eulerRotation: Qt.vector3d(0, -105, 0)
        spawnflags: 1
    }

    Dog {
        position: Qt.vector3d(0, 0.24, 11.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Soldier {
        position: Qt.vector3d(-1.44, 0.24, 12.8)
        eulerRotation: Qt.vector3d(0, -30, 0)
        spawnflags: 257
    }

    Soldier {
        position: Qt.vector3d(-0.32, 0.24, 12.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 257
    }

    Soldier {
        position: Qt.vector3d(1.44, 0.24, 11.52)
        eulerRotation: Qt.vector3d(0, 45, 0)
        spawnflags: 1
    }

    Soldier {
        position: Qt.vector3d(0.32, 0.24, 12.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Soldier {
        position: Qt.vector3d(1.76, 0.24, 10.56)
        eulerRotation: Qt.vector3d(0, 105, 0)
        spawnflags: 1
    }

    Soldier {
        position: Qt.vector3d(3.84, 0.24, 4.16)
        eulerRotation: Qt.vector3d(0, 105, 0)
        spawnflags: 1
    }

    Dog {
        position: Qt.vector3d(-0.32, -1.2, 5.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Soldier {
        position: Qt.vector3d(-2.4, 0.24, 3.68)
        eulerRotation: Qt.vector3d(0, -150, 0)
        spawnflags: 1
    }

    Enforcer {
        position: Qt.vector3d(16.32, -9.28, 11.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Soldier {
        position: Qt.vector3d(16.32, -9.28, 10.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Soldier {
        position: Qt.vector3d(16.32, -9.28, 9.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Dog {
        position: Qt.vector3d(0.32, -1.2, 6.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 257
    }

    Dog {
        position: Qt.vector3d(2.34, 0.4, 10.66)
        eulerRotation: Qt.vector3d(0, 150, 0)
        spawnflags: 1
    }

    Soldier {
        position: Qt.vector3d(6.08, 2.32, 7.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 257
    }

    Soldier {
        position: Qt.vector3d(-11.84, 0.24, -12.32)
        eulerRotation: Qt.vector3d(0, 75, 0)
    }

    Dog {
        position: Qt.vector3d(-11.04, -0.08, -7.04)
        eulerRotation: Qt.vector3d(0, 30, 0)
        spawnflags: 257
    }

    Dog {
        position: Qt.vector3d(-11.84, -0.08, -7.2)
        eulerRotation: Qt.vector3d(0, 30, 0)
        spawnflags: 1
    }

    Dog {
        position: Qt.vector3d(-11.2, -0.08, -8)
        eulerRotation: Qt.vector3d(0, 30, 0)
        spawnflags: 1
    }

    Soldier {
        position: Qt.vector3d(-15.68, 0.56, -4.64)
        eulerRotation: Qt.vector3d(0, -45, 0)
        spawnflags: 1
    }

    Soldier {
        position: Qt.vector3d(-5.6, -0.08, -7.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        target: "path1_c1"
    }

    Soldier {
        position: Qt.vector3d(-3.36, 0.24, -0.8)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
        target: "path2_c1"
    }

    Dog {
        position: Qt.vector3d(-17.44, 0.24, -12.18)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 257
    }

    Enforcer {
        position: Qt.vector3d(7.36, -2.48, -1.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 257
    }

    Enforcer {
        position: Qt.vector3d(-7.68, 2.16, 14.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
    }

    Enforcer {
        position: Qt.vector3d(-5.76, 2, -1.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 257
    }

    Dog {
        position: Qt.vector3d(-9.12, 2, 0.32)
        eulerRotation: Qt.vector3d(0, -165, 0)
        spawnflags: 1
    }

    // items
    Key2 {
        position: Qt.vector3d(6.72, -2.48, -1.6)
        target: "door_afterkey1"
        spawnflags: 2048
    }

    Envirosuit {
        position: Qt.vector3d(5.36, -2.48, 1.68)
    }

    Health {
        position: Qt.vector3d(-1.52, -2.72, -7.88)
    }

    Shells {
        position: Qt.vector3d(0.24, -2.72, -7.96)
    }

    Spikes {
        position: Qt.vector3d(-0.12, -2.72, -0.12)
    }

    NailgunItem {
        position: Qt.vector3d(8, -2.56, -9.32)
    }

    Spikes {
        position: Qt.vector3d(9.52, -2.72, -8.24)
    }

    Health {
        position: Qt.vector3d(5.56, -1.44, 1.8)
    }

    Shells {
        position: Qt.vector3d(8.76, -2.72, -8.24)
    }

    Health {
        position: Qt.vector3d(-1.44, -1.44, 6.88)
    }

    Shells {
        position: Qt.vector3d(-1.44, -1.44, 4.96)
    }

    Health {
        position: Qt.vector3d(6.88, 1.28, 11.36)
    }

    Spikes {
        position: Qt.vector3d(6.88, 1.28, 13.28)
    }

    Shells {
        position: Qt.vector3d(7.52, 1.76, 8.48)
    }

    Shells {
        position: Qt.vector3d(-9.92, 1.92, 9.76)
    }

    Spikes {
        position: Qt.vector3d(-4.96, 1.12, 14.88)
    }

    Health {
        position: Qt.vector3d(-4, 1.92, 11.52)
    }

    Spikes {
        position: Qt.vector3d(7.36, 1.28, 13.28)
    }

    Spikes {
        position: Qt.vector3d(-0.96, -1.44, 4.96)
    }

    SuperShotgunItem {
        position: Qt.vector3d(16, -2.8, 0.96)
    }

    Shells {
        position: Qt.vector3d(13.6, -2.8, 1.12)
    }

    Shells {
        position: Qt.vector3d(-15.52, 0.32, -2.08)
    }

    Armor {
        position: Qt.vector3d(-5.76, 1.76, -0.48)
        skin: 0
    }

    RocketLauncherItem {
        position: Qt.vector3d(-7.04, 2, 14.08)
        spawnflags: 1792
    }

    Rockets {
        position: Qt.vector3d(-9.28, 1.6, 15.04)
        spawnflags: 1792
    }

    Rockets {
        position: Qt.vector3d(-9.6, 1.6, 15.04)
        spawnflags: 1792
    }

    SuperShotgunItem {
        position: Qt.vector3d(-3.84, 0, -6.4)
        spawnflags: 1792
    }

    Armor {
        position: Qt.vector3d(-1.12, 0, 13.76)
        skin: 0
        spawnflags: 1792
    }

    NailgunItem {
        position: Qt.vector3d(1.6, 0, 0)
        spawnflags: 1792
    }

    Armor {
        position: Qt.vector3d(-10.88, 0, -11.84)
        skin: 0
        spawnflags: 1792
    }

    SuperShotgunItem {
        position: Qt.vector3d(3.04, 2.08, 7.2)
        spawnflags: 1792
    }

    Armor {
        position: Qt.vector3d(-3.36, -2.72, -6.72)
        skin: 1
    }

    Spikes {
        position: Qt.vector3d(8.44, 1.92, 5.08)
    }
}
