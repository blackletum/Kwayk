// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Action {
    id: root

    property string walk: ""
    property var target: null
    property bool coming: false
    property real comeFinished: 0
    property bool shot: false
    property real healFinished: 0

    signal ready()

    name: "heal"
    channels: ["body"]

    Connections {
        target: root.monster
        enabled: root.running

        function onSequenceEvent(event, options) {
            if (event === 2)
                root.showNeedle(true)
            else if (event === 1)
                root.giveShot()
            else if (event === 3)
                root.showNeedle(false)
        }

        function onSequenceFinished(name) {
            if (name === "pull_needle")
                root.monster.animate("give_shot", "ONCE")
            else if (name === "give_shot")
                root.monster.animate("return_needle", "ONCE")
            else if (name === "return_needle" && root.shot)
                root.finish()
            else if (name === "return_needle")
                root.fail("no shot")
        }
    }

    function start(params) {
        target = params.target
        shot = false
        coming = true
        comeFinished = time + 2
        monster.animate(walk)
    }

    function update(dt) {
        monster.idealYaw = monster.yawTo(target.position)
        if (coming) {
            come()
            return
        }
        const seq = monster.sequences[monster.sequence]
        if (seq?.name === "give_shot" && distance() > 0.9)
            monster.animate("return_needle", "ONCE")
    }

    function stop() {
        monster.wishVelocity = Qt.vector3d(0, 0, 0)
        showNeedle(false)
    }

    function come() {
        const line = target.position.minus(monster.position)
        const along = Math.hypot(line.x, line.z)
        if (along < 0.5) {
            coming = false
            monster.wishVelocity = Qt.vector3d(0, 0, 0)
            ready()
            monster.animate("pull_needle", "ONCE")
            return
        }
        if (monster.blocked || time >= comeFinished) {
            stop()
            fail("unreachable")
            return
        }
        const speed = walkSpeed()
        monster.wishVelocity = Qt.vector3d(line.x / along * speed, 0, line.z / along * speed)
    }

    function walkSpeed() {
        const seq = monster.sequences[monster.findSequence(walk)]
        const duration = (seq.numFrames - 1) / seq.fps
        return seq.linearMovement.length() / 100 / duration
    }

    function giveShot() {
        if (distance() > 1 || !(target.health > 0))
            return
        target.health = Math.min(target.health + 25, 100)
        healFinished = time + 60
        shot = true
    }

    function distance() {
        return target.position.minus(monster.position).length()
    }

    function showNeedle(shown) {
        monster.modelBody = monster.modelBody % 4 + (shown ? 4 : 0)
    }
}
