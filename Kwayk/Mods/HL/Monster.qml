// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// Adapted from Xash3D FWGS, original code Copyright (C) 2008 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Actor {
    id: root

    readonly property int activityIdle: 1
    readonly property int activityCombatIdle: 47
    readonly property int activitySmallFlinch: 26
    readonly property int activityLeftArmFlinch: 73
    readonly property int activityRightArmFlinch: 74
    readonly property int activityLeftLegFlinch: 75
    readonly property int activityRightLegFlinch: 76

    readonly property int monsterClip: 4
    readonly property int monsterPrisoner: 16
    readonly property int monsterWaitScript: 128
    readonly property int triggerSeePlayerAngry: 1
    readonly property int triggerDamage: 2
    readonly property int triggerHalfHealth: 3
    readonly property int triggerDeath: 4
    readonly property int triggerHearCombat: 9
    readonly property int triggerSeePlayer: 10

    property real maxHealth: 0

    property alias sequences: animator.sequences
    property alias controllers: animator.controllers
    property alias controllerValues: animator.controllerValues
    property alias sequence: animator.sequence
    property alias animTime: animator.animTime
    property alias loop: animator.loop
    property alias frameRate: animator.frameRate
    property real animationSpeed: 1
    property alias mouthOpen: animator.mouthOpen
    property alias blending: animator.blending
    readonly property bool waitsForScript: (spawnflags & monsterWaitScript) !== 0
    property int triggerCondition: 0
    property string triggerTarget: ""
    property string side: ""
    property int idleActivity: activityIdle
    property int modelBody: 0
    property int modelSkin: 0
    property var bodyParts: []
    property var skins: []

    readonly property alias idle: idle
    readonly property alias play: play
    readonly property alias navigationFilter: navigationFilter

    property var actions: []
    property bool busy: actions.some(action => action.priority > 0)

    property real idealYaw: 0
    property real yawSpeed: 0
    
    property vector3d wishVelocity: Qt.vector3d(0, 0, 0)
    property real idealHeadYaw: 0
    property real headYaw: 0
    property real idealMouthOpen: 0
    property real mouthSpeed: 0
    property bool blocked: false
    property bool dead: false
    property int flinchActivity: activitySmallFlinch
    property bool posed: false

    property var channelOwners: ({})
    readonly property bool isBodyFree: !channelOwners.body || channelOwners.body === idle
    property bool idling: false
    property real lastFrame: 0
    property real nextEnd: 0

    property var script: null
    property bool playing: false

    property bool asleep: false
    property bool maySleep: true

    property var corners: []
    property int loopFrom: -1
    property int cornerIndex: -1
    readonly property var corner: cornerIndex >= 0 ? corners[cornerIndex] ?? null : null

    property var canSaySentence: phrase => health > 0
    property var saySentence: phrase => playSentence(phrase.voice)
    property string useSentence: ""
    property string unUseSentence: ""

    property var painRecords: []
    property var deathRecords: []
    property real painFinished: 0

    signal sequenceFinished(string name)
    signal sequenceEvent(int event, string options)
    signal touched(var other)
    signal hurt(var attacker)
    signal died(var attacker)
    signal cornerReached(var point)
    property vector3d eventBodySoundOffset: Qt.vector3d(0, 0, 0)

    mins: Qt.vector3d(-0.16, 0, -0.16)
    maxs: Qt.vector3d(0.16, 0.72, 0.16)
    health: 100
    monster: true
    bleeds: true
    pain: monsterPain
    objectLayer: !solid ? Layers.Item : spawnflags & monsterClip ? Layers.Clipped : Layers.Actor
    th.running: !removed && !asleep
    modelVisible: probed

    die: () => root.ragdoll ? root.ragdoll.fall() : root.standDead()

    onSequenceFinished: name => {
        if (idling)
            playIdle()
    }

    onScriptChanged: {
        if (script)
            asleep = false
        else
            spawnflags &= ~monsterWaitScript
    }

    onModelItemChanged: {
        setModelBody()
        bindRenderMode()
    }

    onModelSkinChanged: setModelBody()

    onProbedChanged: {
        if (probed && asleep)
            wake()
    }

    StudioAnimator {
        id: animator
        model: root.modelItem
        bodyParts: root.bodyParts
        body: root.modelBody
        running: root.visible && !root.asleep && !root.posed && root.probed
        controllerValues: [root.headYaw, 0, 0, 0]
    }

    Connections {
        target: world
        enabled: !root.removed && !root.asleep
        function onPhysics() { root.physicsStep() }
    }

    Think {
        id: sleepThink
        running: root.visible && root.health > 0
    }

    Think {
        id: combatThink
        running: root.triggerCondition === root.triggerHearCombat && root.health > 0 && !root.asleep
    }

    Think {
        id: playerThink
        running: root.triggerCondition === root.triggerSeePlayer && root.health > 0 && !root.asleep
    }

    Idle {
        id: idle
    }

    NavigationQueryFilter {
        id: navigationFilter
        excludeFlags: (root.spawnflags & root.monsterClip ? Defs.navigationMonsterClip : 0) | Defs.navigationLockedDoor
    }

    Play {
        id: play
    }

    Flinch {
        id: flinching
    }

    Connections {
        target: root.body
        enabled: root.body !== null
        ignoreUnknownSignals: true

        function onCharacterContact(contactBody, contactPosition, normal) {
            if (contactBody?.userData)
                root.touched(contactBody.userData)
        }
    }

    Sound {
        id: eventBodySound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnSmall
        offset: root.eventBodySoundOffset
        length: 6
    }

    Sound {
        id: eventVoiceSound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnSmall
        length: 6
    }

    Sound {
        id: painSound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
    }

    Sound {
        id: deathSound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 3.7
    }

    Sound {
        id: sentenceSound
        ent: root
        channel: Defs.chanVoice
    }

    Connections {
        target: root

        function onDied(attacker) {
            root.playOneOf(deathSound, root.deathRecords)
        }

        function onSequenceEvent(event, options) {
            if (event === 1004)
                root.eventSound(eventBodySound, options)
            else if (event === 1008)
                root.eventSound(eventVoiceSound, options)
        }
    }

    Component.onCompleted: {
        maxHealth = health
        idealYaw = M.anglemod(eulerRotation.y)
        for (const child of data) {
            if (child instanceof Action || child instanceof Sense || child instanceof Trait)
                child.monster = root
        }
        world.monsters.push(root)
        th.next(think)
        sleepThink.next(updateSleep, 0.5)
        combatThink.next(checkHearCombat)
        playerThink.next(checkSeePlayer)
    }

    Component.onDestruction: {
        if (world)
            world.monsters = world.monsters.filter(ent => ent !== root)
    }

    function bindRenderMode() {
        if (!modelItem)
            return

        for (const obj of modelItem.data) {
            if (!(obj instanceof StudioMaterial))
                continue
            obj.renderMode = Qt.binding(function() { return root.rendermode })
            obj.alphaFactor = Qt.binding(function() { return root.renderamt / 255 })
        }
    }

    function setModelBody() {
        if (!modelItem)
            return

        if (modelSkin > 0) {
            for (const swap of skins[modelSkin - 1]) {
                const texture = animator.findNamedNode(modelItem, "images/" + swap.from)
                if (texture)
                    texture.source = texture.source.toString().replace(swap.from, swap.to)
            }
        }
    }

    function findSequence(name) {
        for (let i = 0; i < sequences.length; ++i) {
            if (sequences[i].name === name)
                return i
        }
        return -1
    }

    function animate(name, mode = "") {
        idling = false
        const index = findSequence(name)
        const previous = sequences[sequence]
        const phase = previous && previous.numFrames > 1
                ? ((time - animTime) * previous.fps * frameRate / (previous.numFrames - 1)) % 1 : 0
        animator.latchOutgoingSequence(index)
        animTime = time
        sequence = index
        if (mode === "ONCE" || mode === "BACKWARD")
            loop = false
        else if (mode === "LOOP")
            loop = true
        else
            loop = !!sequences[index].loop
        frameRate = mode === "FIRST_FRAME" ? 0 : animationSpeed
        animator.frame = 0
        if (mode === "BACKWARD") {
            frameRate = -animationSpeed
            animator.frame = 256
        }

        const seq = sequences[index]
        if (mode === "CONTINUE" && seq)
            animTime -= phase * (seq.numFrames - 1) / seq.fps
        animator.play(index)

        lastFrame = (time - animTime) * (seq ? seq.fps : 0) * frameRate - 0.001
        nextEnd = seq ? seq.numFrames - 1 : Infinity
        if (seq && mode === "BACKWARD")
            nextEnd = 1 - seq.numFrames
    }

    function playIdle() {
        const previous = idling ? sequences[sequence] : null
        const idles = []
        let total = 0
        for (const seq of sequences) {
            if (seq.activity === idleActivity && seq.actWeight > 0 && (seq.loop || seq !== previous)) {
                idles.push(seq)
                total += seq.actWeight
            }
        }

        let pick = Math.random() * total
        for (const seq of idles) {
            pick -= seq.actWeight
            if (pick < 0) {
                animate(seq.name)
                break
            }
        }
        idling = true
    }

    function updateSleep() {
        sleepThink.next(updateSleep, 0.5)
        if (!player || player.health <= 0)
            return

        if (asleep || probed)
            return

        const moved = velocity.y !== 0 || !baseVelocity.fuzzyEquals(Qt.vector3d(0, 0, 0))
        const landed = onGround && !moved
        if (landed && (health <= 0 || !script) && maySleep)
            asleep = true
    }

    function wake() {
        asleep = false
        sleepThink.next(updateSleep, 0.5)
    }

    function followCorners(name) {
        const chain = []
        let point = name ? world.find("targetname", name)[0] ?? null : null
        while (point && !chain.includes(point)) {
            chain.push(point)
            point = point.target ? world.find("targetname", point.target)[0] ?? null : null
        }
        const back = point ? chain.indexOf(point) : -1
        const taken = []
        let from = -1
        for (let i = 0; i < chain.length; ++i) {
            if (!takesCorner(chain[i]))
                continue
            if (from < 0 && back >= 0 && i >= back)
                from = taken.length
            taken.push(chain[i])
        }
        corners = taken
        loopFrom = from
        cornerIndex = taken.length ? 0 : -1
    }

    function takesCorner(point) {
        return true
    }

    function passCorner() {
        cornerReached(corner)
        nextCorner()
    }

    function nextCorner() {
        cornerIndex = cornerIndex + 1 < corners.length ? cornerIndex + 1 : loopFrom
    }

    function eventSound(sound, options) {
        const name = options.replace(/^\*/, "").replace(/\.WAV$/, ".wav")
        sound.source = Qt.resolvedUrl("Assets/sounds/" + name)
        sound.play()
    }

    function monsterPain(attacker) {
        playPain()
        flinch()
        hurt(attacker)
    }

    function playPain() {
        if (time < painFinished || channelOwners.mouth?.voiced)
            return
        painFinished = time + 0.6
        playOneOf(painSound, painRecords)
    }

    function playSentence(voice) {
        if (!voice?.source)
            return
        sentenceSound.source = voice.source
        sentenceSound.volume = voice.volume
        sentenceSound.attenuationType = voice.attenuationType
        sentenceSound.length = voice.length
        sentenceSound.play()
    }

    function playOneOf(sound, records) {
        if (!records.length)
            return
        const record = records[Math.floor(Math.random() * records.length)]
        sound.source = Qt.resolvedUrl("Assets/sounds/" + record + ".wav")
        sound.play()
    }

    function pickSequence(activity) {
        let total = 0
        for (const seq of sequences) {
            if (seq.activity === activity)
                total += seq.actWeight
        }
        let pick = Math.random() * total
        for (const seq of sequences) {
            if (seq.activity !== activity)
                continue
            pick -= seq.actWeight
            if (pick < 0)
                return seq
        }
        return null
    }

    function flinch() {
        const seq = pickSequence(flinchActivity) ?? pickSequence(activitySmallFlinch)
        if (!seq)
            return

        if (flinching.running) {
            flinching.sequence = seq.name
            flinching.again = true
            return
        }

        startAction(flinching, { name: seq.name }, 2)
    }

    function saveOwnState() {
        return monsterState()
    }

    function restoreOwnState(state, shift) {
        restoreMonster(state, shift)
    }

    function copyState() {
        return {
            classname,
            componentUrl: componentUrl.toString(),
            mins: mins.times(1),
            maxs: maxs.times(1),
            standing: !dead,
            footing,
            state: saveState()
        }
    }

    function monsterState() {
        const ai = []
        for (const child of data) {
            if (child instanceof Sense || child instanceof Trait)
                ai.push(child.saveState())
        }
        return {
            position: root.position.times(1),
            angles: root.eulerRotation.times(1),
            idealYaw,
            triggerCondition,
            triggerTarget,
            modelBody,
            modelSkin,
            dead,
            gibbed,
            pose: dead ? root.ragdoll?.poseState() ?? null : null,
            sequence: sequences[sequence]?.name ?? "",
            animationElapsed: time - animTime,
            ai
        }
    }

    function restoreMonster(state, shift = Qt.vector3d(0, 0, 0)) {
        if (state.gibbed) {
            subRemove()
            return
        }

        teleport(state.position.plus(shift))
        eulerRotation = state.angles
        idealYaw = state.idealYaw
        triggerCondition = state.triggerCondition
        triggerTarget = state.triggerTarget
        modelBody = state.modelBody
        modelSkin = state.modelSkin

        let i = 0
        for (const child of data) {
            if (child instanceof Sense || child instanceof Trait)
                child.restoreState(state.ai[i++])
        }

        if (!state.dead)
            return
        becomeDead()
        if (state.pose) {
            root.ragdoll.restingPose = Object.assign({}, state.pose, {
                rootOffset: state.pose.rootOffset.plus(shift)
            })
            return
        }
        if (state.sequence) {
            animate(state.sequence, "ONCE")
            animTime = time - state.animationElapsed
        }
    }

    function triggerUse(condition) {
        if (triggerCondition !== condition || !triggerTarget)
            return
        triggerCondition = 0
        activator = root
        useTarget(triggerTarget)
    }

    // monster_death_use
    function monsterDeathUse(attacker) {
        triggerUse(triggerDeath)
    }

    function monsterHurtUse() {
        triggerUse(triggerDamage)
        monsterHalfHealthUse()
    }

    function monsterHalfHealthUse() {
        if (health <= maxHealth / 2)
            triggerUse(triggerHalfHealth)
    }

    function checkHearCombat() {
        combatThink.next(checkHearCombat)
        for (const noise of world.noises) {
            const dist = noise.position.minus(position).length()
            if (noise.combat && dist < noise.loudness) {
                triggerUse(triggerHearCombat)
                return
            }
        }
    }

    function checkSeePlayer() {
        playerThink.next(checkSeePlayer)
        const sight = data.find(child => child instanceof Sense && child.name === "sight")
        if (sight?.seen.includes(player))
            triggerUse(triggerSeePlayer)
    }

    function becomeDead() {
        dead = true
        takedamage = damageNo
        use = null
        velocity = Qt.vector3d(0, 0, 0)
        stopActions()
        th.nextthink = 0
        navigationObstacle?.destroy()
        navigationObstacle = null
    }

    function standDead() {
        becomeDead()
        idealHeadYaw = 0
        headYaw = 0
        idealMouthOpen = 0
        mouthOpen = 0
        playIdle()
    }

    function dieInScript(fade) {
        health = 0
        if (root.ragdoll) {
            die()
        } else {
            solid = false
            becomeDead()
        }
        if (fade)
            th.next(fadeOut, 0.1)
    }

    function fadeOut() {
        if (rendermode === RenderMode.Normal) {
            rendermode = RenderMode.Texture
            renderamt = 255
        }
        renderamt = Math.max(renderamt - 7, 0)

        if (renderamt > 0)
            th.next(fadeOut, 0.1)
        else
            th.next(subRemove, 0.2)
    }

    function moveToAnimationEnd() {
        const bones = animator.boneNodes()
        if (!bones.length)
            return

        animator.setupBones()
        const end = bones[0].scenePosition
        if (Math.hypot(end.x - position.x, end.z - position.z) < 0.08)
            return

        const start = Qt.vector3d(end.x, position.y + 0.01, end.z)
        const hit = physicsSystem.castRay(start, Qt.vector3d(0, -2.56, 0), Layers.World, [body])
        let y = end.y
        if (hit.fraction < 1)
            y = hit.position.y

        teleport(Qt.vector3d(end.x, y, end.z))
        animator.resetLatch()
        playIdle()
        animator.setupBones()
    }

    function startAction(action, params = {}, priority = 0) {
        for (const channel of action.channels) {
            const owner = channelOwners[channel]
            if (owner && owner.priority > priority)
                return false
        }
        if (action.running)
            stopAction(action)
        for (const channel of action.channels) {
            const owner = channelOwners[channel]
            if (owner)
                stopAction(owner)
        }
        for (const channel of action.channels)
            channelOwners[channel] = action
        channelOwnersChanged()
        action.priority = priority
        action.running = true
        actions = actions.concat([action])
        action.start(params)
        return true
    }

    function stopAction(action) {
        if (!action.running)
            return
        releaseAction(action)
        action.stop()
    }

    function stopActions() {
        for (const action of actions.slice())
            stopAction(action)
    }

    function releaseAction(action) {
        action.running = false
        actions = actions.filter(next => next !== action)
        for (const channel of action.channels) {
            if (channelOwners[channel] === action)
                delete channelOwners[channel]
        }
        channelOwnersChanged()
    }

    function decide() {
    }

    function stand() {
        startAction(idle)
    }

    function goTo(params) {
        return null
    }

    function playSequence(name, mode) {
        startAction(play, { name, mode })
        return play
    }

    function leaveScript() {
        if (!script)
            return true
        if (script.canLetGo) {
            script.letGo()
            return true
        }
        if (script.canInterrupt) {
            script.interrupt()
            return true
        }
        return false
    }

    function breakScript() {
        if (!script)
            return true
        if (!script.canInterrupt)
            return false
        script.breakOff()
        return true
    }

    function think() {
        th.next(think)
        if (!script)
            decide()
    }

    // Adapted from xash3d-fwgs (GPLv3): engine/server/sv_world.c, SV_StudioPlayerBlend
    function setBlending(index, value) {
        const seq = sequences[sequence]
        if (!seq || !seq.blendType || !seq.blendType[index])
            return
        const start = seq.blendStart[index]
        const end = seq.blendEnd[index]
        const range = end - start

        let angle = value
        const turn = (seq.blendType[index] & (animator.studioXr | animator.studioYr | animator.studioZr)) !== 0
        if (turn && range <= 360) {
            const middle = (start + end) / 2
            angle = middle + M.angleDistance(value, middle)
        }

        const next = [blending[0], blending[1]]
        next[index] = range < 0.1 ? 0 : M.bound(0, 255 * (angle - start) / range, 255)
        blending = next
    }

    function yawTo(pos) {
        return M.vectoyaw(Qt.vector3d(pos.x - position.x, 0, pos.z - position.z))
    }

    function findNode(name) {
        return animator.findNamedNode(modelItem, name)
    }

    function yawDelta() {
        return M.angleDistance(idealYaw, eulerRotation.y)
    }

    function facingIdeal() {
        return Math.abs(yawDelta()) <= 0.5
    }

    function turningSpeed() {
        for (const channel of ["body", "move", "head"]) {
            const speed = channelOwners[channel]?.yawSpeed ?? 0
            if (speed > 0)
                return speed
        }
        return yawSpeed
    }

    function changeYaw() {
        const step = turningSpeed() * frameTime
        eulerRotation.y = M.anglemod(eulerRotation.y) + M.bound(-step, yawDelta(), step)
    }

    function advanceSequence() {
        const seq = sequences[sequence]
        if (!seq)
            return

        const length = seq.numFrames - 1
        const frame = (time - animTime) * seq.fps * frameRate

        for (const ev of (frameRate > 0 && seq.events) || []) {
            let at = ev.frame
            if (loop && length > 0)
                at += Math.ceil((lastFrame - ev.frame) / length) * length
            if (at > lastFrame && at <= frame)
                sequenceEvent(ev.event, ev.options)
        }
        lastFrame = frame

        if (frameRate < 0 && frame <= nextEnd) {
            nextEnd = -Infinity
            sequenceFinished(seq.name)
        }
        if (frameRate >= 0 && frame >= nextEnd) {
            nextEnd = loop && length > 0 ? nextEnd + length : Infinity
            sequenceFinished(seq.name)
        }
    }

    function physicsStep() {
        if (dead)
            return

        updateBaseVelocity()

        for (const action of actions.slice()) {
            if (action.running)
                action.update(frameTime)
        }

        if (!channelOwners.body)
            stand()

        const headStep = 300 * frameTime
        headYaw += M.bound(-headStep, idealHeadYaw - headYaw, headStep)
        const mouthStep = mouthSpeed * frameTime
        mouthOpen += M.bound(-mouthStep, idealMouthOpen - mouthOpen, mouthStep)

        moveStep()
        advanceSequence()
    }

    function moveStep() {
        changeYaw()
    }
}
