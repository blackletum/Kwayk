// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ
import Kwayk.Mods.LQ.Assets

Map {
    id: root

    displayName: "Beyond Baneful Boundaries"
    worldtype: 1

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/lq_e0m7/maps/lightmap.png")
    }

    Lq_e0m7_map {
        id: map
    }

    Lq_e0m7_map_hull0 {
    }

    Lq_e0m7_map_clip {}

    Player {
        id: player
        position: Qt.vector3d(19.96, 7.68, 0)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    OnceTrigger {
        position: Qt.vector3d(-0.64, 0.64, 0)
        body: map.model_1
        mins: Qt.vector3d(-0.32, -0.64, -1.28)
        maxs: Qt.vector3d(0.32, 0.64, 1.28)
        target: "bigdoor"
        spawnflags: 2048
    }

    Flame {
        position: Qt.vector3d(-4.16, 0.76, 1.88)
    }

    Flame {
        position: Qt.vector3d(-5.44, 0.76, -1.88)
    }

    Flame {
        position: Qt.vector3d(-2.88, 0.76, -1.88)
    }

    Train {
        position: Qt.vector3d(-1.6, 0.96, 0.64)
        body: map.model_2
        mins: Qt.vector3d(-0.32, -0.96, -0.64)
        maxs: Qt.vector3d(0.32, 0.96, 0.64)
        target: "bigdoor_pl1"
        targetname: "bigdoor"
        spawnflags: 2048
        speed: 0.5
        sounds: 1
    }

    Train {
        position: Qt.vector3d(-1.6, 0.96, -0.64)
        body: map.model_3
        mins: Qt.vector3d(-0.32, -0.96, -0.64)
        maxs: Qt.vector3d(0.32, 0.96, 0.64)
        target: "bigdoor_pr1"
        targetname: "bigdoor"
        spawnflags: 2048
        speed: 0.5
        sounds: 1
    }

    PathCorner {
        position: Qt.vector3d(-1.28, 0, 1.28)
        targetname: "bigdoor_pl1"
        target: "bigdoor_pl2"
    }

    PathCorner {
        position: Qt.vector3d(-8, 0, 1.28)
        targetname: "bigdoor_pl2"
        target: "bigdoor_pl3"
        wait: 2
    }

    PathCorner {
        position: Qt.vector3d(-8, 0, 2.56)
        targetname: "bigdoor_pl3"
        target: "bigdoor_pl1"
        wait: -1
    }

    PathCorner {
        position: Qt.vector3d(-1.28, 0, 0)
        targetname: "bigdoor_pr1"
        target: "bigdoor_pr2"
    }

    PathCorner {
        position: Qt.vector3d(-8, 0, 0)
        targetname: "bigdoor_pr2"
        target: "bigdoor_pr3"
        wait: 2
    }

    PathCorner {
        position: Qt.vector3d(-8, 0, -1.28)
        targetname: "bigdoor_pr3"
        target: "bigdoor_pr1"
        wait: -1
    }

    PathCorner {
        position: Qt.vector3d(-9.84, 0.24, 1.68)
        targetname: "path1_1"
        target: "path1_2"
    }

    PathCorner {
        position: Qt.vector3d(-9.84, 0.24, -1.84)
        targetname: "path1_2"
        target: "path1_1"
    }

    PathCorner {
        position: Qt.vector3d(-26.96, -8.56, 1.2)
        targetname: "shamblerpath1"
        target: "shamblerpath2"
    }

    PathCorner {
        position: Qt.vector3d(-16.08, -8.56, 1.2)
        targetname: "shamblerpath2"
        target: "shamblerpath3"
    }

    PathCorner {
        position: Qt.vector3d(-16.08, -8.56, -2.96)
        targetname: "shamblerpath3"
        target: "shamblerpath4"
    }

    PathCorner {
        position: Qt.vector3d(-26.8, -8.56, -2.96)
        targetname: "shamblerpath4"
        target: "shamblerpath1"
    }

    Flame {
        position: Qt.vector3d(-11.52, 0.92, 2.6)
    }

    Flame {
        position: Qt.vector3d(-11.56, 0.92, -2.6)
    }

    Flame {
        position: Qt.vector3d(-12.2, 0.92, 1.28)
    }

    Flame {
        position: Qt.vector3d(0, 0.92, -2.52)
    }

    Flame {
        position: Qt.vector3d(0, 0.92, 2.52)
    }

    Flame {
        position: Qt.vector3d(5.76, 0.92, 2.52)
    }

    Flame {
        position: Qt.vector3d(5.76, 0.92, -2.52)
    }

    SuperShotgunItem {
        position: Qt.vector3d(4.8, 0.16, -2)
        spawnflags: 2048
    }

    SuperNailgunItem {
        position: Qt.vector3d(3.52, 0.16, -2)
        spawnflags: 2048
    }

    RocketLauncherItem {
        position: Qt.vector3d(0.96, 0.16, -2)
        spawnflags: 2048
    }

    LightningItem {
        position: Qt.vector3d(2.24, 0.16, -2)
        spawnflags: 0
    }

    Rockets {
        position: Qt.vector3d(4.88, 0.16, 2.16)
        spawnflags: 1
    }

    Spikes {
        position: Qt.vector3d(3.68, 0.16, 2.16)
        spawnflags: 1
    }

    Cells {
        position: Qt.vector3d(2.4, 0.16, 2.16)
        spawnflags: 1
    }

    Armor {
        position: Qt.vector3d(0.96, 0.16, 2)
        skin: 0
    }

    Flame {
        position: Qt.vector3d(8, 1.08, 1.8)
    }

    Flame {
        position: Qt.vector3d(-24.64, -0.36, -2.2)
    }

    Flame {
        position: Qt.vector3d(-15.36, 0.76, 1.24)
    }

    Flame {
        position: Qt.vector3d(-17.92, 0.28, -4.44)
    }

    Flame {
        position: Qt.vector3d(-17.92, 0.28, 4.44)
    }

    Flame {
        position: Qt.vector3d(-23.64, -0.36, -3.2)
    }

    Flame {
        position: Qt.vector3d(-19.24, -0.36, -2.56)
    }

    Flame {
        position: Qt.vector3d(-19.24, -0.36, 2.56)
    }

    Wall {
        position: Qt.vector3d(-8.32, 0.96, 1.36)
        body: map.model_4
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        spawnflags: 1792
    }

    Wall {
        position: Qt.vector3d(-8.32, 0.96, -1.36)
        body: map.model_5
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        spawnflags: 1792
    }

    Flame {
        position: Qt.vector3d(-18.6, -1, -8)
    }

    Flame {
        position: Qt.vector3d(-22.72, -1, -10.2)
    }

    Flame {
        position: Qt.vector3d(-24.6, -7.4, -8)
    }

    Flame {
        position: Qt.vector3d(-19.84, -7.4, -5.48)
    }

    Flame {
        position: Qt.vector3d(-22.4, -7.4, -10.52)
    }

    OnceTrigger {
        position: Qt.vector3d(-21.44, -1.64, -8)
        body: map.model_7
        mins: Qt.vector3d(-1.6, -0.28, -1.28)
        maxs: Qt.vector3d(1.6, 0.28, 1.28)
        target: "elevator"
        spawnflags: 2048
        delay: 1
    }

    Flame {
        position: Qt.vector3d(-18.28, -7.4, -8)
    }

    Flame {
        position: Qt.vector3d(-23.04, -7.4, -5.48)
    }

    Flame {
        position: Qt.vector3d(-12.2, 0.92, -1.28)
    }

    Shells {
        position: Qt.vector3d(-11.68, 0, -0.48)
    }

    Spikes {
        position: Qt.vector3d(-11.68, 0, 0.8)
    }

    Shells {
        position: Qt.vector3d(-24, -1.28, -1.76)
    }

    Health {
        position: Qt.vector3d(-11.68, 0, 0.16)
    }

    Flame {
        position: Qt.vector3d(8, 1.08, -1.88)
    }

    Flame {
        position: Qt.vector3d(-20.16, -1, -10.2)
    }

    Flame {
        position: Qt.vector3d(-20.48, -7.4, -10.52)
    }

    TeleportTrigger {
        position: Qt.vector3d(-21.44, -7.68, -11.4)
        body: map.model_10
        mins: Qt.vector3d(-0.32, -0.64, -0.04)
        maxs: Qt.vector3d(0.32, 0.64, 0.04)
        target: "tele_up"
    }

    TeleportDestination {
        position: Qt.vector3d(-21.44, -7.52, -9.92)
        eulerRotation: Qt.vector3d(0, 180, 0)
        targetname: "tele_down"
    }

    TeleportDestination {
        position: Qt.vector3d(-21.44, -0.88, -7.12)
        eulerRotation: Qt.vector3d(0, 180, 0)
        targetname: "tele_up"
    }

    TeleportTrigger {
        position: Qt.vector3d(-21.44, -1.28, -11.08)
        body: map.model_11
        mins: Qt.vector3d(-0.32, -0.64, -0.04)
        maxs: Qt.vector3d(0.32, 0.64, 0.04)
        target: "tele_down"
    }

    Rockets {
        position: Qt.vector3d(-25.2, -1.2, 2.32)
        spawnflags: 1
    }

    Cells {
        position: Qt.vector3d(-25.2, -1.2, 0.64)
        spawnflags: 1
    }

    Health {
        position: Qt.vector3d(-19.36, -1.28, 2.56)
    }

    Rockets {
        position: Qt.vector3d(-25.2, -1.2, 1.84)
        spawnflags: 1
    }

    Cells {
        position: Qt.vector3d(-25.2, -1.2, 0.16)
        spawnflags: 1
    }

    Shells {
        position: Qt.vector3d(-24.48, -1.28, -1.76)
    }

    Health {
        position: Qt.vector3d(-19.36, -1.28, 2.08)
    }

    OnceTrigger {
        position: Qt.vector3d(9.28, 7.6, 0)
        body: map.model_12
        mins: Qt.vector3d(-0.48, -0.08, -0.48)
        maxs: Qt.vector3d(0.48, 0.08, 0.48)
        target: "elevator_entry"
        delay: 1
    }

    TeleportTrigger {
        position: Qt.vector3d(17.6, 5.2, 0)
        body: map.model_13
        mins: Qt.vector3d(-6.72, -0.08, -4.48)
        maxs: Qt.vector3d(6.72, 0.08, 4.48)
        target: "tele_start"
    }

    TeleportDestination {
        position: Qt.vector3d(20.6, 8, 0)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "tele_start"
    }

    TeleportTrigger {
        position: Qt.vector3d(7.68, 5.2, 3.04)
        body: map.model_14
        mins: Qt.vector3d(-3.2, -0.08, -1.44)
        maxs: Qt.vector3d(3.2, 0.08, 1.44)
        target: "tele_start"
    }

    TeleportTrigger {
        position: Qt.vector3d(7.68, 5.2, -3.04)
        body: map.model_15
        mins: Qt.vector3d(-3.2, -0.08, -1.44)
        maxs: Qt.vector3d(3.2, 0.08, 1.44)
        target: "tele_start"
    }

    TeleportTrigger {
        position: Qt.vector3d(6.08, 5.2, 0)
        body: map.model_16
        mins: Qt.vector3d(-1.6, -0.08, -1.6)
        maxs: Qt.vector3d(1.6, 0.08, 1.6)
        target: "tele_start"
    }

    OnceTrigger {
        position: Qt.vector3d(18.8, 7.52, 0)
        body: map.model_18
        mins: Qt.vector3d(-0.24, -0.16, -0.64)
        maxs: Qt.vector3d(0.24, 0.16, 0.64)
        target: "door_void1"
    }

    OnceTrigger {
        position: Qt.vector3d(16.96, 7.52, 0)
        body: map.model_21
        mins: Qt.vector3d(-0.48, -0.16, -0.64)
        maxs: Qt.vector3d(0.48, 0.16, 0.64)
        target: "door_void2"
    }

    OnceTrigger {
        position: Qt.vector3d(14.72, 7.52, 0)
        body: map.model_22
        mins: Qt.vector3d(-0.48, -0.16, -0.64)
        maxs: Qt.vector3d(0.48, 0.16, 0.64)
        target: "door_void3"
    }

    Flame {
        position: Qt.vector3d(9.28, 7.96, -1.12)
    }

    Flame {
        position: Qt.vector3d(9.28, 7.96, 1.12)
    }

    Flame {
        position: Qt.vector3d(-1.32, 0.76, 2.88)
    }

    SecretTrigger {
        position: Qt.vector3d(-4.72, 0.64, 2.88)
        body: map.model_24
        mins: Qt.vector3d(-0.08, -0.64, -0.32)
        maxs: Qt.vector3d(0.08, 0.64, 0.32)
    }

    Flame {
        position: Qt.vector3d(-1.32, 0.76, 5.12)
    }

    SuperDamage {
        position: Qt.vector3d(-5.44, 0.4, 5.12)
    }

    AmbientCompHum {
        position: Qt.vector3d(-21.12, -0.08, 4.56)
    }

    InfoIntermission {
        position: Qt.vector3d(23.88, 9.89, 0.24)
        eulerRotation: Qt.vector3d(0, -90, -90)
    }

    Plat {
        position: Qt.vector3d(-21.44, -9.28, 3.68)
        body: map.model_25
        mins: Qt.vector3d(-1.28, -0.32, -0.16)
        maxs: Qt.vector3d(1.28, 0.32, 0.16)
        targetname: "bossdeath"
        sounds: 2
    }

    RelayTrigger {
        position: Qt.vector3d(-20.72, -6.96, -10.48)
        target: "door_exit"
        targetname: "bossdeath"
    }

    Flame {
        position: Qt.vector3d(-18.56, -8.04, -1.64)
    }

    Flame {
        position: Qt.vector3d(-24.32, -8.04, -1.64)
    }

    Flame {
        position: Qt.vector3d(-24.32, -8.04, -0.28)
    }

    Flame {
        position: Qt.vector3d(-18.56, -8.04, -0.28)
    }

    Flame {
        position: Qt.vector3d(-24.32, -8.04, -4.12)
    }

    Flame {
        position: Qt.vector3d(-18.56, -8.04, -4.12)
    }

    Flame {
        position: Qt.vector3d(-24.32, -8.04, 2.2)
    }

    Flame {
        position: Qt.vector3d(-18.56, -8.04, 2.2)
    }

    Flame {
        position: Qt.vector3d(-22.68, -8.52, 4.96)
    }

    Flame {
        position: Qt.vector3d(-20.2, -8.52, 4.96)
    }

    Flame {
        position: Qt.vector3d(-17.24, -8.04, -0.96)
    }

    Flame {
        position: Qt.vector3d(-25.64, -8.04, -0.96)
    }

    Armor {
        position: Qt.vector3d(-21.44, -9.44, 5.12)
        skin: 0
    }

    Spikes {
        position: Qt.vector3d(-21.92, -8.96, -1.12)
        spawnflags: 1
    }

    Spikes {
        position: Qt.vector3d(-20.64, -8.96, -1.12)
        spawnflags: 1
    }

    ChangeLevelTrigger {
        position: Qt.vector3d(-21.44, -7.12, 17.68)
        body: map.model_28
        mins: Qt.vector3d(-1.28, -0.72, -0.08)
        maxs: Qt.vector3d(1.28, 0.72, 0.08)
        map: "start"
    }

    Button {
        position: Qt.vector3d(-24.32, -7.8, 11.52)
        body: map.model_30
        mins: Qt.vector3d(-0.32, -0.04, -0.32)
        maxs: Qt.vector3d(0.32, 0.04, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        target: "terminator_counter"
        wait: -1
        sounds: 2
    }

    Button {
        position: Qt.vector3d(-21.44, -9.56, 15.36)
        body: map.model_32
        mins: Qt.vector3d(-0.32, -0.04, -0.32)
        maxs: Qt.vector3d(0.32, 0.04, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        target: "elevator_bossarena"
        wait: -1
        sounds: 2
    }

    Button {
        position: Qt.vector3d(-18.56, -7.8, 11.52)
        body: map.model_34
        mins: Qt.vector3d(-0.32, -0.04, -0.32)
        maxs: Qt.vector3d(0.32, 0.04, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        target: "terminator_counter"
        wait: -1
        sounds: 2
    }

    Plat {
        position: Qt.vector3d(-14.56, -8.72, 11.52)
        body: map.model_35
        mins: Qt.vector3d(-0.48, -0.88, -1.92)
        maxs: Qt.vector3d(0.48, 0.88, 1.92)
        targetname: "elevator_bossarena"
        speed: 0.65
        sounds: 2
    }

    Plat {
        position: Qt.vector3d(-28.32, -8.72, 11.52)
        body: map.model_37
        mins: Qt.vector3d(-0.48, -0.88, -1.92)
        maxs: Qt.vector3d(0.48, 0.88, 1.92)
        targetname: "elevator_bossarena"
        speed: 0.65
        sounds: 2
    }

    Flame {
        position: Qt.vector3d(-18.88, -8.68, 14.44)
    }

    Flame {
        position: Qt.vector3d(-24, -8.68, 14.44)
    }

    Flame {
        position: Qt.vector3d(-24, -8.68, 8.6)
    }

    Flame {
        position: Qt.vector3d(-18.88, -8.68, 8.6)
    }

    CounterTrigger {
        position: Qt.vector3d(-21.52, -7.68, 11.92)
        target: "terminator"
        targetname: "terminator_counter"
        count: 2
    }

    Shalrath {
        position: Qt.vector3d(-21.44, -8.4, 11.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "boss"
        target: "bossdeath"
        armortype: 1
        armorvalue: 3000
        effects: Defs.efBrightfield
    }

    HurtTrigger {
        position: Qt.vector3d(-21.52, -10.88, 11.52)
        body: map.model_27
        mins: Qt.vector3d(-0.88, -0.48, -0.8)
        maxs: Qt.vector3d(0.88, 0.48, 0.8)
        dmg: 50000
    }

    HurtTrigger {
        position: Qt.vector3d(-21.52, -10, 11.52)
        body: map.model_31
        mins: Qt.vector3d(-0.88, -0.08, -0.8)
        maxs: Qt.vector3d(0.88, 0.08, 0.8)
        dmg: 0.1
    }

    HurtTrigger {
        position: Qt.vector3d(-21.52, -9.68, 11.52)
        body: map.model_33
        mins: Qt.vector3d(-0.88, -0.08, -0.8)
        maxs: Qt.vector3d(0.88, 0.08, 0.8)
        dmg: 0.1
    }

    Shells {
        position: Qt.vector3d(-25.92, -9.6, 8.32)
        spawnflags: 1
    }

    Shells {
        position: Qt.vector3d(-16.64, -9.6, 7.84)
        spawnflags: 1
    }

    Health {
        position: Qt.vector3d(-20, -9.6, 16.16)
    }

    Health {
        position: Qt.vector3d(-22.56, -9.6, 16.16)
    }

    OnceTrigger {
        position: Qt.vector3d(-21.44, -9.52, 4.96)
        body: map.model_40
        mins: Qt.vector3d(-1.28, -0.08, -1.12)
        maxs: Qt.vector3d(1.28, 0.08, 1.12)
        target: "bossdoor"
    }

    RelayTrigger {
        position: Qt.vector3d(-22, -8.72, 10.96)
        targetname: "bossdeath"
        killtarget: "boss"
        delay: 3
    }

    AmbientCompHum {
        position: Qt.vector3d(-21.52, -5.68, 11.44)
    }

    Cells {
        position: Qt.vector3d(-21.04, -8.96, -1.12)
        spawnflags: 1
    }

    Cells {
        position: Qt.vector3d(-21.52, -8.96, -1.12)
        spawnflags: 1
    }

    Spikes {
        position: Qt.vector3d(-20.24, -9.44, 4.24)
        spawnflags: 1
    }

    Cells {
        position: Qt.vector3d(-22.32, -9.44, 4.72)
        spawnflags: 1
    }

    Shells {
        position: Qt.vector3d(8.16, 7.36, 1.12)
        spawnflags: 1792
    }

    SuperShotgunItem {
        position: Qt.vector3d(8, 7.36, 0)
        spawnflags: 1792
    }

    Shells {
        position: Qt.vector3d(8.16, 7.36, -0.96)
        spawnflags: 1792
    }

    NailgunItem {
        position: Qt.vector3d(-13.12, 0, 4)
        spawnflags: 1792
    }

    Spikes {
        position: Qt.vector3d(-12.32, 0, 4.32)
        spawnflags: 1792
    }

    Spikes {
        position: Qt.vector3d(-11.84, 0, 4.32)
        spawnflags: 1792
    }

    // doors
    Door {
        position: Qt.vector3d(-21.44, -5.04, -8)
        objectName: "door_6"
        body: map.model_6
        mins: Qt.vector3d(-1.76, -3.28, -1.44)
        maxs: Qt.vector3d(1.76, 3.28, 1.44)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "elevator"
        spawnflags: 2048
        wait: -1
        speed: 0.5
        sounds: 3
        lip: 0.16
        ownerName: "door_6"
        enemyName: "door_6"
    }

    Door {
        position: Qt.vector3d(-21.44, -1.28, -10.32)
        objectName: "door_8"
        body: map.model_8
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "door_exit"
        spawnflags: 2048
        wait: -1
        ownerName: "door_8"
        enemyName: "door_8"
    }

    Door {
        position: Qt.vector3d(-21.44, -7.68, -10.64)
        objectName: "door_9"
        body: map.model_9
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "door_exit"
        spawnflags: 2048
        wait: -1
        ownerName: "door_9"
        enemyName: "door_9"
    }

    Door {
        position: Qt.vector3d(16.96, 5.28, 0)
        objectName: "door_17"
        body: map.model_17
        mins: Qt.vector3d(-0.64, -2.08, -0.64)
        maxs: Qt.vector3d(0.64, 2.08, 0.64)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "door_void1"
        spawnflags: 5
        wait: -1
        speed: 4
        sounds: 3
        ownerName: "door_17"
        enemyName: "door_17"
    }

    Door {
        position: Qt.vector3d(14.72, 5.28, 0)
        objectName: "door_19"
        body: map.model_19
        mins: Qt.vector3d(-0.64, -2.08, -0.64)
        maxs: Qt.vector3d(0.64, 2.08, 0.64)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "door_void2"
        spawnflags: 5
        wait: -1
        speed: 4
        sounds: 3
        ownerName: "door_19"
        enemyName: "door_19"
    }

    Door {
        position: Qt.vector3d(12.48, 5.28, 0)
        objectName: "door_20"
        body: map.model_20
        mins: Qt.vector3d(-0.64, -2.08, -0.64)
        maxs: Qt.vector3d(0.64, 2.08, 0.64)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "door_void3"
        spawnflags: 5
        wait: -1
        speed: 4
        sounds: 3
        ownerName: "door_20"
        enemyName: "door_20"
    }

    Door {
        position: Qt.vector3d(9.28, 3.68, 0)
        objectName: "door_23"
        body: map.model_23
        mins: Qt.vector3d(-0.64, -3.84, -0.64)
        maxs: Qt.vector3d(0.64, 3.84, 0.64)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "elevator_entry"
        wait: -1
        speed: 0.5
        sounds: 3
        lip: 0.32
        ownerName: "door_23"
        enemyName: "door_23"
    }

    Door {
        position: Qt.vector3d(-21.44, -10.08, 11.52)
        objectName: "door_26"
        body: map.model_26
        mins: Qt.vector3d(-0.64, -1.28, -0.64)
        maxs: Qt.vector3d(0.64, 1.28, 0.64)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "terminator"
        wait: -1
        speed: 0.2
        sounds: 1
        ownerName: "door_26"
        enemyName: "door_26"
    }

    Door {
        position: Qt.vector3d(-21.44, -8, 14.08)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_29"
        body: map.model_29
        mins: Qt.vector3d(-0.56, -0.08, -1.28)
        maxs: Qt.vector3d(0.56, 0.08, 1.28)
        movedir: Qt.vector3d(0, 0, 1)
        targetname: "bossdeath"
        spawnflags: 1
        wait: -1
        speed: 0.25
        ownerName: "door_29"
        enemyName: "door_29"
    }

    Door {
        position: Qt.vector3d(-19.84, -8, 11.52)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_36"
        body: map.model_36
        mins: Qt.vector3d(-0.64, -0.08, -0.48)
        maxs: Qt.vector3d(0.64, 0.08, 0.48)
        movedir: Qt.vector3d(1, 0, 0)
        targetname: "bossdeath"
        spawnflags: 1
        wait: -1
        speed: 0.2
        sounds: 1
        ownerName: "door_36"
        enemyName: "door_36"
    }

    Door {
        position: Qt.vector3d(-23.04, -8, 11.52)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_38"
        body: map.model_38
        mins: Qt.vector3d(-0.64, -0.08, -0.48)
        maxs: Qt.vector3d(0.64, 0.08, 0.48)
        movedir: Qt.vector3d(-1, 0, 0)
        targetname: "bossdeath"
        spawnflags: 1
        wait: -1
        speed: 0.2
        sounds: 1
        ownerName: "door_38"
        enemyName: "door_38"
    }

    Door {
        position: Qt.vector3d(-21.44, -8.96, 6.4)
        objectName: "door_39"
        body: map.model_39
        mins: Qt.vector3d(-0.96, -0.64, -0.16)
        maxs: Qt.vector3d(0.96, 0.64, 0.16)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "bossdoor"
        wait: -1
        speed: 0.25
        sounds: 3
        lip: 0.32
        ownerName: "door_39"
        enemyName: "door_39"
    }

    // monsters

    Zombie {
        position: Qt.vector3d(-6.72, 0.4, 1.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(-6.72, 0.4, -1.68)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Crucified {
        position: Qt.vector3d(-21.44, 0.94, -4.47)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Wizard {
        position: Qt.vector3d(-23.04, 2.2, 0.16)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Wizard {
        position: Qt.vector3d(-23.36, 2.2, -0.96)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Wizard {
        position: Qt.vector3d(-23.2, 2.2, -0.32)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 256
    }

    Ogre {
        position: Qt.vector3d(-17.6, -0.4, 4.08)
        eulerRotation: Qt.vector3d(0, 15, 0)
        spawnflags: 257
    }

    Ogre {
        position: Qt.vector3d(-9.92, 0.24, -0.32)
        eulerRotation: Qt.vector3d(0, -105, 0)
        target: "path1_1"
    }

    HellKnight {
        position: Qt.vector3d(-20.72, -1.52, -5.44)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-23.04, -0.96, 4.08)
        eulerRotation: Qt.vector3d(0, -105, 0)
    }

    Knight {
        position: Qt.vector3d(-24.8, -0.96, 0.48)
        eulerRotation: Qt.vector3d(0, -105, 0)
    }

    Knight {
        position: Qt.vector3d(-24.08, -0.96, 1.04)
        eulerRotation: Qt.vector3d(0, -105, 0)
        spawnflags: 256
    }

    Crucified {
        position: Qt.vector3d(-21.12, 1.14, 4.79)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(-17.44, -0.4, -3.36)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-18.24, -0.32, 4.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
    }

    HellKnight {
        position: Qt.vector3d(-20.8, -1.04, -0.64)
        eulerRotation: Qt.vector3d(0, -135, 0)
        spawnflags: 256
    }

    Shambler {
        position: Qt.vector3d(-26.88, -8.72, -0.32)
        eulerRotation: Qt.vector3d(0, 180, 0)
        target: "shamblerpath1"
    }

    Shalrath {
        position: Qt.vector3d(-17.76, -7.6, 11.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
    }

    Shalrath {
        position: Qt.vector3d(-25.12, -7.6, 11.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
    }

    Shambler {
        position: Qt.vector3d(-16.48, -8.72, 1.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
        target: "shamblerpath3"
    }

    Crucified {
        position: Qt.vector3d(-21.44, -7.44, 6.07)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Zombie {
        position: Qt.vector3d(-24.96, -9.36, 15.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(-25.6, -9.36, 14.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(-17.44, -9.36, 13.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(-17.92, -9.36, 12.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(-17.28, -9.36, 9.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(-25.76, -9.36, 10.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(-24.96, -9.36, 9.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wizard {
        position: Qt.vector3d(-23.36, -6.48, -0.12)
        eulerRotation: Qt.vector3d(0, -120, 0)
    }

    Wizard {
        position: Qt.vector3d(-19.28, -6.64, -0.12)
        eulerRotation: Qt.vector3d(0, 120, 0)
    }

}
