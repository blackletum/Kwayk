// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int sentenceOnce: 1
    readonly property int sentenceForced: 4
    readonly property int sentenceKeepsOthers: 8
    readonly property real waitLimit: 10

    property string entity: ""
    property string sentence: ""
    property real duration: 0
    property real radius: 0
    property string listener: ""
    property real refire: 0
    property int attenuation: 0
    property real volume: 0
    property real soundLength: 0

    property real restFinished: 0
    property real waitFinished: 0

    classname: "scripted_sentence"
    solid: false

    use: scriptedSentenceUse

    // decode now, or the voice comes late
    Component.onCompleted: SoundPool.preload(Sentences.record(sentence), true, view?.scene)

    function scriptedSentenceUse(activator, caller, useType, value) {
        if (time < restFinished)
            return
        waitFinished = time + waitLimit
        trySay()
    }

    function trySay() {
        const speaker = findSpeaker()
        if (speaker) {
            say(speaker)
            return
        }
        const retry = refire + 0.5
        if (time + retry <= waitFinished)
            th.next(trySay, retry)
        else
            th.nextthink = 0
    }

    function findSpeaker() {
        const forced = (spawnflags & sentenceForced) !== 0
        const hearRange = [5, 8, 12.5, Infinity][attenuation] ?? 5
        const may = ent => ent.monster === true && ent.canSaySentence({ forced, hearRange })

        const named = world.find("targetname", entity).find(may)
        if (named)
            return named
        return world.find("classname", entity).find(ent => may(ent) && distanceTo(ent, scenePosition) <= radius) ?? null
    }

    function findListener(speaker) {
        if (!listener)
            return null
        if (listener === "player" || listener === "Player")
            return player

        const named = world.find("targetname", listener)
        if (named.length > 0)
            return named[0]

        let nearest = null
        let best = radius
        for (const ent of world.find("classname", listener)) {
            const distance = distanceTo(ent, speaker.position)
            if (ent !== speaker && distance <= best) {
                nearest = ent
                best = distance
            }
        }
        return nearest
    }

    function distanceTo(ent, point) {
        return ent.position.minus(point).length()
    }

    function voice() {
        const attenuationTypes = [Defs.attnSmall, Defs.attnMedium, Defs.attnNorm, Defs.attnNone]
        return {
            source: Sentences.record(sentence),
            volume: volume > 0 ? Math.min(volume / 10, 1) : 1,
            attenuationType: attenuationTypes[attenuation] ?? Defs.attnSmall,
            length: soundLength
        }
    }

    function say(speaker) {
        th.nextthink = 0
        const length = duration > 0 ? duration : 3
        speaker.saySentence({
            duration: length,
            listener: findListener(speaker),
            stopsOthers: !(spawnflags & sentenceKeepsOthers),
            voice: voice()
        })

        activator = speaker
        useTargets()

        if (spawnflags & sentenceOnce)
            subRemove()
        else
            restFinished = time + length + refire
    }
}
