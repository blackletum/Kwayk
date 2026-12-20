// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ
import Kwayk.Mods.LQ.Assets

Map {
    id: root

    displayName: "Great Greek Grinder"
    worldtype: 0

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/lq_e0m6/maps/lightmap.png")
    }

    Lq_e0m6_map {
        id: map
    }

    Lq_e0m6_map_hull0 {
    }

    Lq_e0m6_map_clip {}

    Player {
        id: player
        position: Qt.vector3d(35.84, 1.04, 0)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    CounterTrigger {
        position: Qt.vector3d(2.16, 2.16, -0.08)
        target: "door_silver_gold"
        targetname: "counter_silver_gold"
        count: 2
        delay: 1
    }

    Key2 {
        position: Qt.vector3d(3.16, 3.8, -17.28)
        spawnflags: 2048
    }

    Key1 {
        position: Qt.vector3d(-15.04, 0.72, 0)
        spawnflags: 2048
    }

    ChangeLevelTrigger {
        position: Qt.vector3d(25.84, -5.24, 17.84)
        body: map.model_17
        mins: Qt.vector3d(-0.16, -0.68, -0.24)
        maxs: Qt.vector3d(0.16, 0.68, 0.24)
        map: "lq_e0m7"
    }

    InfoIntermission {
        position: Qt.vector3d(35.12, 2.16, 0)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Armor {
        position: Qt.vector3d(11.2, 1.28, -15.36)
        skin: 1
    }

    Key1 {
        position: Qt.vector3d(7.68, 2.32, 16.64)
        spawnflags: 2048
    }

    Health {
        position: Qt.vector3d(0.64, 2.16, 20.8)
        spawnflags: 1
    }

    Health {
        position: Qt.vector3d(-0.96, 2.16, 20.8)
        spawnflags: 1
    }

    SuperShotgunItem {
        position: Qt.vector3d(30.72, 0.08, 0)
    }

    Shells {
        position: Qt.vector3d(29.6, 0.08, 0.16)
        spawnflags: 1
    }

    GrenadeLauncherItem {
        position: Qt.vector3d(11.2, 3.2, -17.28)
    }

    Rockets {
        position: Qt.vector3d(11.96, 3.36, -15.84)
        spawnflags: 1
    }

    Rockets {
        position: Qt.vector3d(10.6, 3.36, -15.84)
        spawnflags: 1
    }

    Shells {
        position: Qt.vector3d(28.64, 0, 5.6)
        spawnflags: 1
    }

    Spikes {
        position: Qt.vector3d(28.64, 0, -5.28)
        spawnflags: 1
    }

    NailgunItem {
        position: Qt.vector3d(-0.32, 1.28, 15.04)
    }

    Spikes {
        position: Qt.vector3d(0.16, 2.16, 20.8)
        spawnflags: 1
    }

    Spikes {
        position: Qt.vector3d(-0.48, 2.16, 20.8)
        spawnflags: 1025
    }

    Spikes {
        position: Qt.vector3d(-2.56, 0.68, -0.08)
        spawnflags: 1
    }

    Spikes {
        position: Qt.vector3d(-2.56, 0.68, 0.36)
        spawnflags: 1
    }

    Health {
        position: Qt.vector3d(-0.28, 0.64, 0.16)
    }

    Shells {
        position: Qt.vector3d(-12.88, 0.04, 3.8)
        spawnflags: 1
    }

    Rockets {
        position: Qt.vector3d(-14.16, 0.04, -1.56)
        spawnflags: 1
    }

    Health {
        position: Qt.vector3d(-21.24, 0.04, -3.32)
    }

    Rockets {
        position: Qt.vector3d(6.88, -1.76, -20.64)
        spawnflags: 1
    }

    Rockets {
        position: Qt.vector3d(6.88, -1.76, -19.36)
        spawnflags: 1
    }

    SuperDamage {
        position: Qt.vector3d(-1.6, -0.4, -16)
    }

    Shells {
        position: Qt.vector3d(10.72, 0.8, -14.36)
        spawnflags: 1
    }

    Spikes {
        position: Qt.vector3d(12, 0.8, -14.36)
        spawnflags: 1
    }

    Shells {
        position: Qt.vector3d(13.28, 0.8, 1.76)
        spawnflags: 1
    }

    Shells {
        position: Qt.vector3d(13.28, 0.8, -1.44)
        spawnflags: 1
    }

    Health {
        position: Qt.vector3d(-4, 3.2, -10.4)
    }

    LightningItem {
        position: Qt.vector3d(-7.36, 0.16, 7.36)
    }

    Cells {
        position: Qt.vector3d(-7.12, 0.16, 6.8)
        spawnflags: 1
    }

    Cells {
        position: Qt.vector3d(-7.12, 0.16, 8.24)
        spawnflags: 1
    }

    Cells {
        position: Qt.vector3d(-16.24, 0.08, 5.6)
        spawnflags: 1
    }

    TeleportDestination {
        position: Qt.vector3d(6.08, -1.6, 0.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "tele_pop_center1"
    }

    TeleportDestination {
        position: Qt.vector3d(7.68, -1.6, 0.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "tele_pop_center2"
    }

    TeleportDestination {
        position: Qt.vector3d(8.64, -1.6, -0.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "tele_pop_center3"
    }

    TeleportTrigger {
        position: Qt.vector3d(22.08, -0.88, -13.28)
        body: map.model_24
        mins: Qt.vector3d(-0.48, -0.08, -0.48)
        maxs: Qt.vector3d(0.48, 0.08, 0.48)
        target: "tele_pop_center1"
        targetname: "pop_basement_arena"
        spawnflags: 2
    }

    TeleportTrigger {
        position: Qt.vector3d(20.96, -0.88, -13.28)
        body: map.model_25
        mins: Qt.vector3d(-0.48, -0.08, -0.48)
        maxs: Qt.vector3d(0.48, 0.08, 0.48)
        target: "tele_pop_center2"
        targetname: "pop_basement_arena"
        spawnflags: 2
    }

    TeleportTrigger {
        position: Qt.vector3d(19.84, -0.88, -13.28)
        body: map.model_26
        mins: Qt.vector3d(-0.48, -0.08, -0.48)
        maxs: Qt.vector3d(0.48, 0.08, 0.48)
        target: "tele_pop_center3"
        targetname: "pop_basement_arena"
        spawnflags: 2
    }

    OnceTrigger {
        position: Qt.vector3d(-7.92, 0.8, -9.92)
        body: map.model_27
        mins: Qt.vector3d(-0.08, -0.8, -0.96)
        maxs: Qt.vector3d(0.08, 0.8, 0.96)
        target: "pop_basement_arena"
    }

    Cells {
        position: Qt.vector3d(8.08, -2.16, -8.92)
        spawnflags: 1
    }

    Health {
        position: Qt.vector3d(-14.24, 0.16, 1.12)
    }

    Shells {
        position: Qt.vector3d(-2.72, 0, -18.08)
        spawnflags: 1
    }

    Health {
        position: Qt.vector3d(18.88, -1.92, 12.96)
    }

    Shells {
        position: Qt.vector3d(18.88, -1.6, 12.32)
        spawnflags: 1
    }

    Spikes {
        position: Qt.vector3d(18.88, -1.6, 13.6)
        spawnflags: 1
    }

    Shells {
        position: Qt.vector3d(8.08, -2.16, -12)
        spawnflags: 1
    }

    OnceTrigger {
        position: Qt.vector3d(-15.6, 0.88, 2.56)
        body: map.model_28
        mins: Qt.vector3d(-0.08, -0.88, -0.64)
        maxs: Qt.vector3d(0.08, 0.88, 0.64)
        target: "bob"
    }

    Button {
        position: Qt.vector3d(-2.24, 2.4, -19.24)
        eulerRotation: Qt.vector3d(0, 180, 0)
        body: map.model_30
        mins: Qt.vector3d(-0.16, -0.16, -0.04)
        maxs: Qt.vector3d(0.16, 0.16, 0.04)
        target: "door_secret1"
        wait: -1
        lip: 0.04
        health: 1
    }

    SecretTrigger {
        position: Qt.vector3d(-1.68, -0.4, -16)
        body: map.model_31
        mins: Qt.vector3d(-0.24, -0.24, -1.92)
        maxs: Qt.vector3d(0.24, 0.24, 1.92)
        spawnflags: 2048
    }

    Health {
        position: Qt.vector3d(0, -1.76, -15.04)
        spawnflags: 1
    }

    Health {
        position: Qt.vector3d(0, -1.76, -16.64)
        spawnflags: 1
    }

    AmbientDrip {
        position: Qt.vector3d(9.68, -0.56, -15.44)
    }

    SecretTrigger {
        position: Qt.vector3d(-1.94, 3.52, -8)
        body: map.model_33
        mins: Qt.vector3d(-0.62, -0.32, -0.04)
        maxs: Qt.vector3d(0.62, 0.32, 0.04)
        spawnflags: 2048
    }

    RocketLauncherItem {
        position: Qt.vector3d(0.6, 1.92, 10.88)
    }

    SecretTrigger {
        position: Qt.vector3d(0.62, 2.24, 11.34)
        body: map.model_35
        mins: Qt.vector3d(-0.62, -0.32, -0.14)
        maxs: Qt.vector3d(0.62, 0.32, 0.14)
        spawnflags: 2048
    }

    Rockets {
        position: Qt.vector3d(0.36, 1.92, 10.6)
    }

    Rockets {
        position: Qt.vector3d(1.24, 1.92, 10.6)
    }

    Wall {
        position: Qt.vector3d(7.68, -1.28, 4.56)
        body: map.model_36
        mins: Qt.vector3d(-0.64, -0.64, -0.08)
        maxs: Qt.vector3d(0.64, 0.64, 0.08)
        spawnflags: 1792
    }

    Wall {
        position: Qt.vector3d(7.68, -1.2, 0)
        body: map.model_37
        mins: Qt.vector3d(-0.4, -0.56, -0.08)
        maxs: Qt.vector3d(0.4, 0.56, 0.08)
        spawnflags: 1792
    }

    Wall {
        position: Qt.vector3d(7.68, -1.2, 0)
        body: map.model_38
        mins: Qt.vector3d(-0.24, -0.4, -0.04)
        maxs: Qt.vector3d(0.24, 0.4, 0.04)
        spawnflags: 1792
    }

    TeleportTrigger {
        position: Qt.vector3d(7.68, -1.36, -0.16)
        body: map.model_39
        mins: Qt.vector3d(-0.32, -0.56, -0.08)
        maxs: Qt.vector3d(0.32, 0.56, 0.08)
        target: "tele_dm1"
        spawnflags: 1792
    }

    TeleportDestination {
        position: Qt.vector3d(11.68, 0.88, 7.36)
        eulerRotation: Qt.vector3d(0, 180, 0)
        targetname: "tele_dm1"
    }

    TeleportDestination {
        position: Qt.vector3d(11.2, 0.88, -7.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "tele_dm2"
    }

    TeleportTrigger {
        position: Qt.vector3d(7.68, -1.36, 0.16)
        body: map.model_40
        mins: Qt.vector3d(-0.32, -0.56, -0.08)
        maxs: Qt.vector3d(0.32, 0.56, 0.08)
        target: "tele_dm2"
        spawnflags: 1792
    }

    Wall {
        position: Qt.vector3d(-8.8, 0.72, -5.6)
        body: map.model_41
        mins: Qt.vector3d(-0.4, -0.56, -0.08)
        maxs: Qt.vector3d(0.4, 0.56, 0.08)
        spawnflags: 1792
    }

    TeleportTrigger {
        position: Qt.vector3d(-8.8, 0.56, -5.44)
        body: map.model_42
        mins: Qt.vector3d(-0.32, -0.56, -0.08)
        maxs: Qt.vector3d(0.32, 0.56, 0.08)
        target: "tele_dm3"
        spawnflags: 1792
    }

    TeleportDestination {
        position: Qt.vector3d(-9.04, 0.24, -6.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "tele_dm3"
    }

    Wall {
        position: Qt.vector3d(-8.8, 0.72, -5.6)
        body: map.model_43
        mins: Qt.vector3d(-0.24, -0.4, -0.04)
        maxs: Qt.vector3d(0.24, 0.4, 0.04)
        spawnflags: 1792
    }

    // doors
    Door {
        position: Qt.vector3d(19.52, 1.28, -0.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_1"
        body: map.model_1
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        sounds: 1
        ownerName: "door_1"
        enemyName: "door_2"
    }

    Door {
        position: Qt.vector3d(19.52, 1.28, 0.32)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_2"
        body: map.model_2
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        sounds: 1
        ownerName: "door_1"
        enemyName: "door_1"
    }

    Door {
        position: Qt.vector3d(8, 1.28, -6.08)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_3"
        body: map.model_3
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_3"
        enemyName: "door_4"
    }

    Door {
        position: Qt.vector3d(7.36, 1.28, -6.08)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_4"
        body: map.model_4
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_3"
        enemyName: "door_3"
    }

    Door {
        position: Qt.vector3d(2.56, 1.12, 1.12)
        objectName: "door_5"
        body: map.model_5
        mins: Qt.vector3d(-0.16, -0.48, -0.16)
        maxs: Qt.vector3d(0.16, 0.48, 0.16)
        movedir: Qt.vector3d(0, -1, 0)
        target: "counter_silver_gold"
        spawnflags: 2064
        wait: -1
        speed: 0.2
        sounds: 3
        lip: 0.32
        ownerName: "door_5"
        enemyName: "door_5"
    }

    Door {
        position: Qt.vector3d(2.56, 1.12, -1.12)
        objectName: "door_6"
        body: map.model_6
        mins: Qt.vector3d(-0.16, -0.48, -0.16)
        maxs: Qt.vector3d(0.16, 0.48, 0.16)
        movedir: Qt.vector3d(0, -1, 0)
        target: "counter_silver_gold"
        spawnflags: 2056
        wait: -1
        speed: 0.2
        sounds: 3
        lip: 0.32
        ownerName: "door_6"
        enemyName: "door_6"
    }

    Door {
        position: Qt.vector3d(8, 1.28, 6.08)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_7"
        body: map.model_7
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_7"
        enemyName: "door_8"
    }

    Door {
        position: Qt.vector3d(7.36, 1.28, 6.08)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_8"
        body: map.model_8
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_7"
        enemyName: "door_7"
    }

    Door {
        position: Qt.vector3d(1.6, 1.28, -0.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_9"
        body: map.model_9
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        targetname: "door_silver_gold"
        spawnflags: 2048
        wait: -1
        speed: 0.2
        sounds: 1
        ownerName: "door_9"
        enemyName: "door_10"
    }

    Door {
        position: Qt.vector3d(1.6, 1.28, 0.32)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_10"
        body: map.model_10
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        targetname: "door_silver_gold"
        spawnflags: 2048
        wait: -1
        speed: 0.2
        sounds: 1
        ownerName: "door_9"
        enemyName: "door_9"
    }

    Door {
        position: Qt.vector3d(-0.32, 3.84, -13.76)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_11"
        body: map.model_11
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_11"
        enemyName: "door_12"
    }

    Door {
        position: Qt.vector3d(-0.96, 3.84, -13.76)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_12"
        body: map.model_12
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_11"
        enemyName: "door_11"
    }

    Door {
        position: Qt.vector3d(-4.8, 1.28, -0.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_13"
        body: map.model_13
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        sounds: 1
        ownerName: "door_13"
        enemyName: "door_14"
    }

    Door {
        position: Qt.vector3d(-4.8, 1.28, 0.32)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_14"
        body: map.model_14
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        sounds: 1
        ownerName: "door_13"
        enemyName: "door_13"
    }

    Door {
        position: Qt.vector3d(-9.28, 0.64, -8.64)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_15"
        body: map.model_15
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        spawnflags: 2064
        sounds: 1
        ownerName: "door_15"
        enemyName: "door_16"
    }

    Door {
        position: Qt.vector3d(-8.64, 0.64, -8.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_16"
        body: map.model_16
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        spawnflags: 2064
        sounds: 1
        ownerName: "door_15"
        enemyName: "door_15"
    }

    Door {
        position: Qt.vector3d(13.76, 1.28, -0.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_18"
        body: map.model_18
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        sounds: 1
        ownerName: "door_18"
        enemyName: "door_19"
    }

    Door {
        position: Qt.vector3d(13.76, 1.28, 0.32)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_19"
        body: map.model_19
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        sounds: 1
        ownerName: "door_18"
        enemyName: "door_18"
    }

    Door {
        position: Qt.vector3d(7.36, 3.84, -17.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_20"
        body: map.model_20
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        sounds: 1
        ownerName: "door_20"
        enemyName: "door_21"
    }

    Door {
        position: Qt.vector3d(7.36, 3.84, -16.96)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_21"
        body: map.model_21
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
        sounds: 1
        ownerName: "door_20"
        enemyName: "door_20"
    }

    Door {
        position: Qt.vector3d(8, 1.28, 11.84)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_22"
        body: map.model_22
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_22"
        enemyName: "door_23"
    }

    Door {
        position: Qt.vector3d(7.36, 1.28, 11.84)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_23"
        body: map.model_23
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_22"
        enemyName: "door_22"
    }

    Door {
        position: Qt.vector3d(-2.08, 0.96, -16)
        objectName: "door_29"
        body: map.model_29
        mins: Qt.vector3d(-0.08, -0.64, -0.88)
        maxs: Qt.vector3d(0.08, 0.64, 0.88)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "door_secret1"
        spawnflags: 0
        wait: -1
        speed: 0.2
        sounds: 1
        lip: 0.16
        ownerName: "door_29"
        enemyName: "door_29"
    }

    SecretDoor {
        position: Qt.vector3d(-1.92, 3.52, -8.2)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_32"
        body: map.model_32
        mins: Qt.vector3d(-0.64, -0.32, -0.08)
        maxs: Qt.vector3d(0.64, 0.32, 0.08)
        spawnflags: 2048
        wait: 5
        sounds: 1
    }

    SecretDoor {
        position: Qt.vector3d(0.64, 2.24, 12.04)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_34"
        body: map.model_34
        mins: Qt.vector3d(-0.64, -0.32, -0.08)
        maxs: Qt.vector3d(0.64, 0.32, 0.08)
        spawnflags: 2048
        wait: 5
        sounds: 1
    }

    DoorTrigger {
        ownerName: "door_1"
    }

    DoorTrigger {
        ownerName: "door_3"
    }

    DoorTrigger {
        ownerName: "door_7"
    }

    DoorTrigger {
        ownerName: "door_11"
    }

    DoorTrigger {
        ownerName: "door_13"
    }

    DoorTrigger {
        ownerName: "door_18"
    }

    DoorTrigger {
        ownerName: "door_20"
    }

    DoorTrigger {
        ownerName: "door_22"
    }


    Flame {
        position: Qt.vector3d(17.32, 1.4, 1.92)
    }

    Flame {
        position: Qt.vector3d(17.32, 1.4, -1.92)
    }

    Flame {
        position: Qt.vector3d(15.96, 1.4, 1.92)
    }

    Flame {
        position: Qt.vector3d(15.96, 1.4, -1.92)
    }

    Flame {
        position: Qt.vector3d(-0.6, 1.4, -1.92)
    }

    Flame {
        position: Qt.vector3d(-0.6, 1.4, 1.92)
    }

    Flame {
        position: Qt.vector3d(-2.6, 1.4, -1.92)
    }

    Flame {
        position: Qt.vector3d(-2.6, 1.4, 1.92)
    }

    Flame {
        position: Qt.vector3d(5.8, -1.16, -6.4)
    }

    Flame {
        position: Qt.vector3d(5.8, -1.16, 6.72)
    }

    Flame {
        position: Qt.vector3d(12.12, -1.16, 10.24)
    }

    Flame {
        position: Qt.vector3d(5.16, 1.4, 7.36)
    }

    Flame {
        position: Qt.vector3d(5.16, 1.4, 10.56)
    }

    Flame {
        position: Qt.vector3d(5.16, 1.4, -7.36)
    }

    Flame {
        position: Qt.vector3d(5.16, 3.48, -9.64)
    }

    Flame {
        position: Qt.vector3d(-10.2, 0.76, -9.92)
    }

    Flame {
        position: Qt.vector3d(-2.6, 0.76, -9.92)
    }

    Flame {
        position: Qt.vector3d(-4.44, 0.76, -17.92)
    }

    Flame {
        position: Qt.vector3d(7, -1, -20.16)
    }

    Flame {
        position: Qt.vector3d(3.2, -1.16, -14.12)
    }

    Flame {
        position: Qt.vector3d(0.64, 0.12, -19.24)
    }

    Flame {
        position: Qt.vector3d(7.72, -1.64, -10.56)
    }

    Flame {
        position: Qt.vector3d(7, 3.96, -18.56)
    }

    Flame {
        position: Qt.vector3d(12.12, 1.4, -8.96)
    }

    Flame {
        position: Qt.vector3d(3.2, 3.96, -14.12)
    }

    Flame {
        position: Qt.vector3d(1.28, 3.96, -20.44)
    }

    Flame {
        position: Qt.vector3d(11.48, -1.16, -6.4)
    }

    Flame {
        position: Qt.vector3d(10.28, 1.56, -13.44)
    }

    Flame {
        position: Qt.vector3d(11.2, 3.96, -14.76)
    }

    Flame {
        position: Qt.vector3d(9.6, 3.96, -18.52)
    }

    Flame {
        position: Qt.vector3d(7, 3.96, -16)
    }

    Flame {
        position: Qt.vector3d(0.64, 3.96, -8.36)
    }

    Flame {
        position: Qt.vector3d(0.64, 3.96, -13.4)
    }

    Flame {
        position: Qt.vector3d(-7.68, 0.76, -8.28)
    }

    Flame {
        position: Qt.vector3d(-1.6, 1.4, 3.88)
    }

    Flame {
        position: Qt.vector3d(-1.6, 1.4, -3.88)
    }

    Flame {
        position: Qt.vector3d(-5.16, 1.4, -1.92)
    }

    Flame {
        position: Qt.vector3d(-5.16, 1.4, 1.92)
    }

    Flame {
        position: Qt.vector3d(12.12, 1.4, 8.96)
    }

    Flame {
        position: Qt.vector3d(2.56, 2.2, 12.2)
    }

    Flame {
        position: Qt.vector3d(0.96, 2.84, 21.08)
    }

    Flame {
        position: Qt.vector3d(-1.6, 2.84, 21.08)
    }

    Flame {
        position: Qt.vector3d(9.6, 2.84, 19.8)
    }

    Flame {
        position: Qt.vector3d(10.84, 2.84, 17.92)
    }

    Flame {
        position: Qt.vector3d(10.84, 2.84, 14.08)
    }

    Flame {
        position: Qt.vector3d(5.76, 2.84, 19.8)
    }

    Flame {
        position: Qt.vector3d(7, -1, -14.72)
    }

    Flame {
        position: Qt.vector3d(-1.28, 2.2, 12.2)
    }

    Flame {
        position: Qt.vector3d(9.92, -1.64, -17.88)
    }

    Flame {
        position: Qt.vector3d(12.8, -1.8, 19.16)
    }

    Flame {
        position: Qt.vector3d(16.32, -3.72, 11.56)
    }

    Flame {
        position: Qt.vector3d(18.56, -3.72, 13.4)
    }

    Flame {
        position: Qt.vector3d(19.72, -4.68, 19.84)
    }

    Flame {
        position: Qt.vector3d(25.56, -4.68, 23.48)
    }

    Flame {
        position: Qt.vector3d(-4.44, 3.96, -15.36)
    }

    Flame {
        position: Qt.vector3d(12.12, -1.64, -10.56)
    }

    Flame {
        position: Qt.vector3d(12.12, -1.64, -15.36)
    }

    Flame {
        position: Qt.vector3d(10.28, -1.16, 14.72)
    }

    Flame {
        position: Qt.vector3d(20.52, -3.88, 15.52)
    }

    Flame {
        position: Qt.vector3d(15.32, -2.44, 16)
    }

    Flame {
        position: Qt.vector3d(17.28, -1, 14.04)
    }

    Flame {
        position: Qt.vector3d(13.12, -1, 11.56)
    }

    Flame {
        position: Qt.vector3d(-4.44, 3.96, -19.2)
    }

    // patrol paths

    PathCorner {
        position: Qt.vector3d(-10.8, 3.12, 2.32)
        targetname: "path1_c1"
        target: "path1_c2"
    }

    PathCorner {
        position: Qt.vector3d(-16.24, 3.12, 2.32)
        targetname: "path1_c2"
        target: "path1_c3"
    }

    PathCorner {
        position: Qt.vector3d(-16.24, 3.12, -1.84)
        targetname: "path1_c3"
        target: "path1_c4"
    }

    PathCorner {
        position: Qt.vector3d(-10.8, 3.12, -1.84)
        targetname: "path1_c4"
        target: "path1_c1"
    }

    PathCorner {
        position: Qt.vector3d(11.6, 1.04, 4.24)
        targetname: "path2_c1"
        target: "path2_c2"
    }

    PathCorner {
        position: Qt.vector3d(3.6, 1.04, 4.24)
        targetname: "path2_c2"
        target: "path2_c3"
    }

    PathCorner {
        position: Qt.vector3d(3.6, 1.04, -4.08)
        targetname: "path2_c3"
        target: "path2_c4"
    }

    PathCorner {
        position: Qt.vector3d(11.92, 1.04, -4.08)
        targetname: "path2_c4"
        target: "path2_c1"
    }

    PathCorner {
        position: Qt.vector3d(20.4, 1.04, 2.96)
        targetname: "path3_c1"
        target: "path3_c2"
    }

    PathCorner {
        position: Qt.vector3d(20.4, 1.04, -3.12)
        targetname: "path3_c2"
        target: "path3_c1"
    }

    // monsters

    Shambler {
        position: Qt.vector3d(-20.24, 0.4, 2.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 1
        targetname: "bob"
    }

    Ogre {
        position: Qt.vector3d(2.59, 3.48, -8.94)
        eulerRotation: Qt.vector3d(0, 45, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(25.6, 0.24, 0.16)
        eulerRotation: Qt.vector3d(0, -105, 0)
    }

    Ogre {
        position: Qt.vector3d(24.8, 0.88, -2.4)
        eulerRotation: Qt.vector3d(0, -105, 0)
    }

    HellKnight {
        position: Qt.vector3d(-0.64, 3.44, -15.04)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(0.16, 3.44, -16.32)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-1.28, 3.44, -16.32)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Demon {
        position: Qt.vector3d(3.04, 2.64, -10.56)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 256
    }

    Dog {
        position: Qt.vector3d(35.36, 0.24, 5.12)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Dog {
        position: Qt.vector3d(35.04, 0.24, 5.92)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 257
    }

    Dog {
        position: Qt.vector3d(35.04, 0.24, -5.12)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 257
    }

    Dog {
        position: Qt.vector3d(35.36, 0.24, -5.92)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(20.48, 0.88, 3.52)
        eulerRotation: Qt.vector3d(0, -45, 0)
        target: "path3_c1"
    }

    Knight {
        position: Qt.vector3d(21.12, 0.88, -0.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 256
    }

    Dog {
        position: Qt.vector3d(-20.6, 0.24, 7.88)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Dog {
        position: Qt.vector3d(-20.44, 0.24, 7.2)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 256
    }

    Dog {
        position: Qt.vector3d(-19.68, 0.24, 7.96)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Dog {
        position: Qt.vector3d(-19.68, 0.24, 7.28)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Demon {
        position: Qt.vector3d(-7.48, 0.28, -7.36)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Ogre {
        position: Qt.vector3d(-11.84, 0.28, 2.52)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Shambler {
        position: Qt.vector3d(-14.56, 0.4, -0.96)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 257
    }

    Ogre {
        position: Qt.vector3d(-17.44, 0.4, -3.52)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 1
    }

    Dog {
        position: Qt.vector3d(-19.04, 0.24, -0.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Dog {
        position: Qt.vector3d(-19.84, 0.24, 0.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Dog {
        position: Qt.vector3d(-19.04, 0.24, -1.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-12.48, 0.4, -4.48)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-12, 0.4, -4.16)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-12.8, 0.4, -3.84)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Wizard {
        position: Qt.vector3d(6.24, 4.08, 1.12)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 1
    }

    Wizard {
        position: Qt.vector3d(5.44, 4.08, 0.48)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 1
    }

    Wizard {
        position: Qt.vector3d(6.08, 4.08, -1.28)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 1
    }

    Wizard {
        position: Qt.vector3d(5.92, 4.08, -0.32)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 257
    }

    Knight {
        position: Qt.vector3d(9.28, 0.72, 0.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 0
    }

    Knight {
        position: Qt.vector3d(9.12, 0.72, -1.28)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 0
    }

    Knight {
        position: Qt.vector3d(9.6, 0.72, -0.48)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 0
    }

    Knight {
        position: Qt.vector3d(12.48, 1.04, 3.04)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 0
        target: "path2_c1"
    }

    Zombie {
        position: Qt.vector3d(11.2, -2.16, -14.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(10.56, -2.16, -15.04)
        eulerRotation: Qt.vector3d(0, 60, 0)
    }

    Zombie {
        position: Qt.vector3d(10.56, -2.16, -14.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(10.72, -2.16, -13.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(11.2, -2.16, -9.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(10.56, -2.16, -9.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(8.16, -1.92, -11.6)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Zombie {
        position: Qt.vector3d(6.24, -1.52, -6.4)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    HellKnight {
        position: Qt.vector3d(-3.84, 0.4, -14.24)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Ogre {
        position: Qt.vector3d(10.24, 2.32, 13.28)
        eulerRotation: Qt.vector3d(0, 135, 0)
        spawnflags: 257
    }

    HellKnight {
        position: Qt.vector3d(5.28, 0.88, 14.4)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Knight {
        position: Qt.vector3d(1.12, 1.52, 14.88)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Knight {
        position: Qt.vector3d(1.44, 1.52, 14.24)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Knight {
        position: Qt.vector3d(1.44, 1.52, 15.36)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 256
    }

    Ogre {
        position: Qt.vector3d(6.4, 2.32, 17.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wizard {
        position: Qt.vector3d(-11.84, 3.12, 1.92)
        eulerRotation: Qt.vector3d(0, -90, 0)
        target: "path1_c1"
    }

    Wizard {
        position: Qt.vector3d(-16.96, 3.12, -1.76)
        eulerRotation: Qt.vector3d(0, -90, 0)
        target: "path1_c3"
    }

    Knight {
        position: Qt.vector3d(-22.56, 0.4, -6.08)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-21.92, 0.4, -6.08)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-22.24, 0.4, -5.28)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    HellKnight {
        position: Qt.vector3d(-22.4, 0.4, -3.84)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Dog {
        position: Qt.vector3d(-10.39, 0.32, 6.73)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 1
    }

    Shambler {
        position: Qt.vector3d(20.96, -0.56, -13.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Demon {
        position: Qt.vector3d(22.08, -0.56, -13.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
    }

    Demon {
        position: Qt.vector3d(19.84, -0.56, -13.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
    }

    Ogre {
        position: Qt.vector3d(5.12, -1.68, -16.8)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Ogre {
        position: Qt.vector3d(4.32, -1.68, -15.36)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Ogre {
        position: Qt.vector3d(4.8, -1.68, -20.16)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Crucified {
        position: Qt.vector3d(7.03, -0.32, -16)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    HellKnight {
        position: Qt.vector3d(17.28, -1.36, 13.64)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 256
    }

    Ogre {
        position: Qt.vector3d(12.64, -1.36, 14.88)
        eulerRotation: Qt.vector3d(0, 30, 0)
    }

    Knight {
        position: Qt.vector3d(20.16, -4.24, 12.32)
        eulerRotation: Qt.vector3d(0, 60, 0)
    }

    Knight {
        position: Qt.vector3d(19.36, -4.24, 12.16)
        eulerRotation: Qt.vector3d(0, 60, 0)
    }

    Knight {
        position: Qt.vector3d(20.96, -4.24, 12.64)
        eulerRotation: Qt.vector3d(0, 60, 0)
        spawnflags: 256
    }

    Wizard {
        position: Qt.vector3d(24.8, -4.24, 22.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wizard {
        position: Qt.vector3d(24, -4.24, 22.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(21.12, -5.2, 22.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ogre {
        position: Qt.vector3d(8.48, 3.52, -17.28)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(6.32, 3.44, -17.28)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Zombie {
        position: Qt.vector3d(17.16, -1.28, 11.72)
        eulerRotation: Qt.vector3d(0, 120, 0)
    }

    Zombie {
        position: Qt.vector3d(15.16, -1.28, 12.44)
        eulerRotation: Qt.vector3d(0, 120, 0)
    }

}
