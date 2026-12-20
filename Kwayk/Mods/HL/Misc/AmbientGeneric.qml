// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D.SpatialAudio

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int ambientEverywhere: 1
    readonly property int ambientSmall: 2
    readonly property int ambientMedium: 4
    readonly property int ambientLarge: 8
    readonly property int ambientStartSilent: 16
    readonly property int ambientOnce: 32

    property string message: ""
    property bool looped: false
    property real soundLength: 1
    property int preset: 0
    property int volstart: 0
    property int fadein: 0
    property int fadeout: 0

    property bool active: false
    property real level: 0
    property real goal: 0

    readonly property bool once: spawnflags & ambientOnce
    readonly property real fullVolume: preset ? 1 : Math.min(health / 10, 1)
    readonly property real startVolume: preset ? 0.1 : volstart / 10
    readonly property var presetTimes: ({
        2: { rise: 0.9, fade: 5.5 },
        4: { rise: 6.5, fade: 6.5 },
        6: { rise: 1.4, fade: 2.3 },
        13: { rise: 0.9, fade: 1.4 },
        14: { rise: 0.9, fade: 1.4 },
        15: { rise: 0.9, fade: 1.4 },
        25: { rise: 1.2, fade: 1.8 }
    })
    readonly property var presetTime: presetTimes[preset] ?? { rise: 0, fade: 0 }
    readonly property real riseRate: preset ? timeRate(presetTime.rise) : keyRate(fadein)
    readonly property real fadeRate: preset ? timeRate(presetTime.fade) : keyRate(fadeout)

    classname: "ambient_generic"
    solid: false

    use: ambientUse

    Sound {
        id: sound
        ent: (root.spawnflags & root.ambientEverywhere) ? null : root
        attenuationType: root.attenuation()
        loops: root.looped ? SpatialSound.Infinite : 1
        length: root.soundLength
        preload: root.once
        volume: root.level
        source: {
            if (!root.message)
                return ""
            if (root.message.startsWith("!"))
                return Sentences.record(root.message)
            return Qt.resolvedUrl("../Assets/sounds/" + root.message.replace(/^[\/*]+/, "").toLowerCase())
        }
    }

    Connections {
        target: world
        enabled: root.level !== root.goal && !root.removed
        function onPhysics() { root.fade() }
    }

    Component.onCompleted: {
        if (!once && !(spawnflags & ambientStartSilent))
            turnOn()
    }

    function saveOwnState() {
        return { active }
    }

    function restoreOwnState(state) {
        if (state.active === active)
            return
        if (state.active)
            turnOn()
        else
            quiet()
    }

    function attenuation() {
        if (spawnflags & ambientEverywhere)
            return Defs.attnNone
        if (spawnflags & ambientSmall)
            return Defs.attnSmall
        if (spawnflags & ambientMedium)
            return Defs.attnMedium
        if (spawnflags & ambientLarge)
            return Defs.attnNorm
        return Defs.attnMedium
    }

    function keyRate(key) {
        return key > 0 ? (101 - key) / 80 : 0
    }

    function timeRate(time) {
        return time > 0 ? (fullVolume - startVolume) / time : 0
    }

    function ambientUse(other, caller, useType = useToggle) {
        activator = other
        if (once) {
            if (useType !== useOff)
                start()
            return
        }

        const on = useType === useToggle ? (!active || !looped) : useType === useOn
        if (on && (!active || !looped))
            turnOn()
        else if (!on && active)
            turnOff()
    }

    function turnOn() {
        active = true
        start()
    }

    function turnOff() {
        active = false
        if (fadeRate > 0 && startVolume < 1)
            goal = 0
        else
            quiet()
    }

    function quiet() {
        active = false
        goal = level = 0
        sound.stop()
    }

    function start() {
        if (fullVolume <= 0)
            return

        goal = fullVolume
        level = riseRate > 0 ? Math.min(startVolume, fullVolume) : fullVolume
        sound.play()
    }

    function fade() {
        const rate = goal > level ? riseRate : fadeRate
        const step = rate * frameTime
        if (goal > level) {
            level = Math.min(goal, level + step)
            return
        }

        level = Math.max(goal, level - step)
        if (level < startVolume || level <= 0)
            quiet()
    }
}
