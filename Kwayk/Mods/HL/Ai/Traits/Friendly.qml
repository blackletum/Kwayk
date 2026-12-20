// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Trait {
    id: root

    readonly property int friendlySilent: 2
    readonly property int friendlyBeforeDisaster: 256
    readonly property int maxFollowers: 2

    property bool fighting: false
    property bool startsTalks: true
    property var greetingRecords: []
    property var idleRecords: []
    property var stareRecords: []
    property var refusalRecords: []
    property string madSentence: ""
    property string shotSentence: ""
    property bool angry: false
    property real phraseMin: (monster?.spawnflags & friendlyBeforeDisaster) ? 4 : 2.5
    property real phraseMax: (monster?.spawnflags & friendlyBeforeDisaster) ? 5 : 3.5

    property bool greeted: false
    property real greetingFinished: 0
    property real talkFinished: 0
    readonly property bool talking: time < talkFinished || !!action("talk")?.running
    property int phrases: 0
    property real choiceFinished: 0
    property bool staring: false
    property var leader: null
    property real leaderTime: 0
    property real sentenceFinished: 0

    readonly property bool hurt: !!sense("hurt")?.source
    readonly property bool offended: player && sense("hurt")?.source === player
    readonly property bool afraid: !!sense("fear")?.source

    property var greetingState: () => standingOrWalking()
    property var greet: (target, duration) => look({ target, duration })
    property var runAway: source => panic(source)
    property var turnAgainst: (source, position) => {}

    Connections {
        target: world
        enabled: root.monster !== null && !root.monster.asleep && root.monster.health > 0
        function onPhysics() {
            root.update()
        }
    }

    Connections {
        target: root.monster

        function onHurt(attacker) {
            if (attacker !== player || !(root.monster.health > 0))
                return
            root.sayHurt(attacker)
            if (!root.friendlyFire(attacker))
                world.enemySpotted(root.monster, player.position, 15)
        }

        function onDied(attacker) {
            if (attacker !== player)
                return
            root.letAllGo()
            world.enemySpotted(root.monster, player.position, 15)
        }

        function onScriptChanged() {
            if (root.monster.script)
                root.stopFollowing()
        }
    }

    function saveState() {
        return { greeted, angry, leader: game.entityRef(leader), leaderAge: time - leaderTime }
    }

    function restoreState(state) {
        greeted = state.greeted
        angry = !!state.angry
        leader = game.entityOf(state.leader)
        leaderTime = time - state.leaderAge
    }

    function sensed(sense, data) {
        if (sense.name === "push")
            stepAside(data.other)
        else if (sense.name === "report")
            betrayed(data.position)
        else if (sense.name === "danger")
            flee(data)
        else if (sense.name === "fear" && monster.breakScript())
            cower()
        else if (sense.name === "hurt" && friendlyFire(data.source))
            sense.source = null
        else if (sense.name === "hurt")
            hurtBy(data.source)
    }

    function betrayed(position) {
        const hurtSense = sense("hurt")
        if (!(monster.health > 0) || !hurtSense || !(player?.health > 0) || offended)
            return
        hurtSense.source = player
        stopFollowing()
        stopLooking()
        if (monster.breakScript())
            turnAgainst(player, position)
    }

    function hurtBy(source) {
        if (source === leader)
            stopFollowing()
        if (monster.breakScript())
            runAway(source)
    }

    function actionFinished(action) {
        if (action.name === "evade")
            movedAway()
        else if (action.name === "talk")
            choiceFinished = time + M.random(0.2, 0.8)
        else if (action.name === "lookAt" && staring)
            sayYes()
        else if (action.name === "lookAt")
            choiceFinished = Math.max(choiceFinished, time)
        else if (action.name === "follow" && leader)
            turnTo(leader)
    }

    function actionFailed(action, reason) {
        if (action.name === "evade" && action.motion === "RUN" && hurt)
            cower()
        else if (action.name === "evade")
            movedAway()
        else if (action.name === "lookAt") {
            staring = false
            choiceFinished = Math.max(choiceFinished, time)
        }
    }

    function look(params) {
        staring = false
        monster.startAction(action("lookAt"), params)
    }

    function stopLooking() {
        staring = false
        monster.stopAction(action("lookAt"))
    }

    function update() {
        if (fighting || afraid || offended)
            return
        const state = greetingState()
        if (!state)
            return
        if (!greeted)
            tryGreeting(state)
        else if (state === "walk")
            chatWalking()
    }

    function decide() {
        if (fighting)
            return
        if (leader && follow())
            return
        if (!greeted || afraid || offended || standingOrWalking() !== "stand")
            return
        if (time < choiceFinished || talking || action("lookAt").running)
            return
        choiceFinished = time + 2.5

        if (startsTalks && mayTalk() && Math.random() < 1 / (3 * phrases + 1) && chat(true))
            return
        if (sense("sight").seen.indexOf(player) >= 0 && Math.random() < 1 / 5)
            gaze()
    }

    function follow() {
        if (!(leader.health > 0)) {
            stopFollowing()
            return false
        }
        const going = action("follow")
        if (going.running)
            return true
        if (!monster.isBodyFree || going.reached(leader))
            return false
        monster.startAction(going, { target: leader })
        return true
    }

    function startFollowing(other) {
        const others = world.children.filter(ent => ent !== monster && ent.health > 0 && ent.friendly?.leader === other)
        if (others.length >= maxFollowers) {
            const first = others.reduce((a, b) => a.friendly.leaderTime <= b.friendly.leaderTime ? a : b)
            first.friendly.stay(other)
        }
        leader = other
        leaderTime = time
    }

    function stay(other) {
        stopFollowing()
        say(other, monster.unUseSentence)
        turnTo(other)
    }

    function stopFollowing() {
        leader = null
        const going = action("follow")
        if (going?.running)
            monster.stopAction(going)
    }

    function letAllGo() {
        for (const ent of world.children) {
            if (ent.friendly?.leader === player)
                ent.friendly.stopFollowing()
        }
    }

    function chatWalking() {
        if (startsTalks && mayTalk() && Math.random() < 1 / (15 * phrases + 1))
            chat(false)
    }

    function chat(standing) {
        if (Math.random() >= 0.6 || !playerNear(4.5) || !sense("sight").isVisible(player))
            return false
        phrases++
        const duration = talk(idleRecords, M.random(phraseMin, phraseMax))
        look({ target: player, duration, turnBody: standing })
        return true
    }

    function gaze() {
        const stare = playerNear(1.2) && playerLooks()
        const keep = stare ? () => stillStaring() : () => stillSeen()
        look({ target: player, duration: 5, keep })
        staring = stare
    }

    function stillSeen() {
        return !fighting && standingOrWalking() === "stand" && sense("sight").seen.indexOf(player) >= 0
    }

    function stillStaring() {
        return stillSeen() && playerNear(1.2) && playerLooks()
    }

    function sayYes() {
        staring = false
        choiceFinished = time
        if (!mayTalk())
            return
        const duration = talk(stareRecords, M.random(4, 6))
        look({ target: player, duration, turnBody: true })
    }

    function mayTalk() {
        if (monster.spawnflags & friendlySilent)
            return false
        return player && player.health > 0 && time >= world.talkFinished
    }

    function playerNear(distance) {
        return player.position.minus(monster.position).length() < distance
    }

    function playerLooks() {
        const yaw = M.vectoyaw(monster.position.minus(player.position))
        return Math.abs(M.angleDistance(yaw, player.eulerRotation.y)) <= 120
    }

    function tryGreeting(state) {
        if (state !== "walk") {
            if (time < greetingFinished)
                return
            greetingFinished = time + (state === "sit" ? 0.2 : 0.4)
        }
        if (!canGreet())
            return

        greeted = true
        if (Math.random() >= 0.5)
            return

        const duration = talk(greetingRecords, M.random(2.5, 3.5))
        greet(player, duration)
    }

    function standingOrWalking() {
        const body = monster.channelOwners.body
        if (body === action("moveTo") || body === action("evade") || body === action("follow"))
            return "walk"
        if (monster.script || monster.waitsForScript)
            return ""
        if (monster.isBodyFree)
            return "stand"
        return ""
    }

    function canGreet() {
        if (!mayTalk() || !playerNear(4.5))
            return false
        return sense("sight").seen.indexOf(player) >= 0
    }

    function flee(threat) {
        if (action("evade").running)
            return
        if (monster.health <= 0 || !monster.breakScript())
            return
        stopLooking()
        const from = threat.position
        const distance = threat.radius + 0.5
        monster.startAction(action("evade"), { from, distance, motion: "RUN" }, 1)
    }

    function friendlyFire(source) {
        if (Relations.of(monster, source) !== "ally")
            return false
        return sense("sight").seen.some(ent => isEnemy(ent))
    }

    function isEnemy(ent) {
        const relation = Relations.of(monster, ent)
        return relation !== "ally" && relation !== "ignore"
    }

    function panic(source) {
        if (monster.channelOwners.body?.priority > 0)
            return
        flee({ position: source.position, radius: 16 })
    }

    function cower() {
        if (monster.channelOwners.body?.priority > 0)
            return
        stopLooking()
        monster.startAction(action("cower"), { duration: 3 }, 1)
    }

    function stepAside(other) {
        if (fighting || offended)
            return
        if (monster.script || monster.waitsForScript || talking)
            return
        if (!monster.isBodyFree)
            return
        stopLooking()
        monster.startAction(action("evade"), { from: other.position })
    }

    function movedAway() {
        if (action("evade").motion === "RUN")
            return
        monster.startAction(action("moveTo"), { yaw: monster.yawTo(player.position) })
    }

    function answer(other) {
        if (fighting || hurt || afraid || time < sentenceFinished)
            return
        if (monster.spawnflags & friendlyBeforeDisaster) {
            refuse()
            return
        }
        if (!monster.leaveScript())
            return

        if (leader) {
            stay(other)
            return
        }
        if (action("follow"))
            startFollowing(other)
        say(other, monster.useSentence)
        turnTo(other)
    }

    function turnTo(other) {
        const yaw = monster.yawTo(other.position)
        const line = other.position.minus(monster.position)
        const dir = Qt.vector3d(line.x, 0, line.z).normalized()
        if (dir.dotProduct(monster.forward) < 0.5)
            monster.startAction(action("moveTo"), { yaw })
    }

    function say(target, group) {
        const phrase = Sentences.randomPhrase(group)
        if (phrase)
            talkPhrase(phrase)
        else
            speak(3)
        look({ target, duration: phrase?.length ?? 3 })
    }

    function sayHurt(attacker) {
        if (friendlyFire(attacker)) {
            const phrase = action("talk").running ? null : Sentences.randomPhrase(shotSentence)
            if (phrase)
                talkPhrase(phrase)
            return
        }
        if (angry)
            return
        angry = true
        const phrase = Sentences.randomPhrase(madSentence)
        if (phrase)
            talkPhrase(phrase)
    }

    function canSaySentence(phrase) {
        if (!(monster.health > 0))
            return false
        if (phrase.forced)
            return true
        return !fighting && mayTalk() && playerNear(phrase.hearRange)
    }

    function saySentence(phrase) {
        if (phrase.stopsOthers)
            stopOthersTalking()
        startTalk(phrase.duration, phrase.voice)
        sentenceFinished = time + phrase.duration
        if (phrase.listener)
            look({ target: phrase.listener, duration: phrase.duration })
    }

    function stopOthersTalking() {
        for (const ent of world.children) {
            if (ent !== monster && ent.friendly)
                ent.friendly.stopTalking()
        }
    }

    function stopTalking() {
        talkFinished = 0
        const speech = action("talk")
        if (!speech.running)
            return
        monster.stopAction(speech)
        sentenceFinished = 0
    }

    function speak(duration) {
        if (monster.spawnflags & friendlySilent)
            return
        startTalk(duration)
    }

    function refuse() {
        if (refusalRecords.length === 0) {
            speak(2)
            return
        }
        const refusal = refusalRecords[Math.floor(Math.random() * refusalRecords.length)]
        talkPhrase({ source: Qt.resolvedUrl("../../Assets/sounds/" + refusal.record), length: refusal.length })
    }

    function talkPhrase(phrase) {
        const voice = { source: phrase.source, volume: 1, attenuationType: Defs.attnNorm, length: phrase.length }
        startTalk(phrase.length, voice)
    }

    function talk(records, duration) {
        if (records.length === 0) {
            startTalk(duration)
            return duration
        }
        const phrase = records[Math.floor(Math.random() * records.length)]
        const source = Qt.resolvedUrl("../../Assets/sounds/" + phrase.record)
        const voice = { source, volume: 1, attenuationType: Defs.attnSmall, length: phrase.length }
        duration = Math.max(duration, phrase.length)
        startTalk(duration, voice)
        talkFinished = time + duration
        return duration
    }

    function startTalk(duration, voice) {
        talkFinished = 0
        greeted = true
        world.talkFinished = time + duration + 1.5
        monster.startAction(action("talk"), { duration, voice })
    }
}
