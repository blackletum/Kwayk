// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Action {
    id: root

    property real durationFinished: 0
    property bool voiced: false
    property string phase: ""
    property real phaseFinished: 0
    property int syllables: 0

    name: "talk"
    channels: ["mouth"]

    Sound {
        id: voiceSound
        ent: root.monster
        channel: Defs.chanVoice
    }

    function syllable() {
        monster.idealMouthOpen = M.random(0.4, 1)
        monster.mouthSpeed = Math.abs(monster.idealMouthOpen - monster.mouthOpen) / 0.06
        phase = "OPEN"
        phaseFinished = time + 0.06
    }

    function start(params) {
        voiced = speak(params.voice)
        durationFinished = time + (voiced ? params.voice.length : params.duration)
        syllables = Math.floor(M.random(1, 5))
        syllable()
    }

    function speak(voice) {
        voiceSound.stop()
        if (!voice?.source || !(voice.length > 0))
            return false

        voiceSound.source = voice.source
        voiceSound.volume = voice.volume
        voiceSound.attenuationType = voice.attenuationType
        voiceSound.length = voice.length
        voiceSound.play()
        return true
    }

    function update(dt) {
        if (time >= durationFinished) {
            shutMouth()
            finish()
            return
        }
        if (time < phaseFinished)
            return

        if (phase === "OPEN") {
            phase = "HOLD"
            phaseFinished = time + M.random(0.04, 0.1)
        } else if (phase === "HOLD") {
            monster.idealMouthOpen = M.random(0, 0.15)
            monster.mouthSpeed = Math.abs(monster.idealMouthOpen - monster.mouthOpen) / 0.06
            phase = "CLOSE"
            phaseFinished = time + 0.06
        } else if (phase === "CLOSE") {
            phase = "REST"
            phaseFinished = time + M.random(0.03, 0.08)
        } else if (phase === "REST") {
            syllables--
            if (syllables > 0) {
                syllable()
                return
            }
            monster.idealMouthOpen = 0
            phase = "PAUSE"
            phaseFinished = time + M.random(0.15, 0.35)
        } else {
            syllables = Math.floor(M.random(1, 5))
            syllable()
        }
    }

    function stop() {
        shutMouth()
        voiceSound.stop()
    }

    function shutMouth() {
        monster.idealMouthOpen = 0
        monster.mouthSpeed = monster.mouthOpen / 0.1
    }
}
