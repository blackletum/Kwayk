// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL

Action {
    id: root

    property var target: null
    property real speed: 0
    property real farther: 0
    property real swimFinished: 0

    name: "swimAway"
    channels: ["move"]

    function start(params) {
        target = params.target
        speed = params.speed
        farther = away().length() + params.distance
        swimFinished = time + params.duration
    }

    function away() {
        return monster.middle().minus(target.position.plus(target.center))
    }

    function update(dt) {
        const way = away()
        if (way.length() >= farther || time >= swimFinished) {
            finish()
            return
        }
        monster.swimWay(way, speed)
    }
}
