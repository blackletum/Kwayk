// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

import "qrc:/Kwayk/Core/js/math.js" as M
import "js/contents.js" as Contents

Actor {
    id: root

    readonly property int deadNo: 0
    readonly property int deadDying: 1
    readonly property int deadDead: 2
    readonly property int deadRespawnable: 3

    property bool jumpReleased: true
    property real jumpFlag: 0
    property bool waterJump: false
    property real waterViewOffset: 0
    property bool useHeld: false
    property bool ducking: false
    property bool ducked: false
    property real duckTime: 0
    property real duckPressTime: -1
    property real roll: 0
    property real bob: 0
    property real oldY: 0
    property real shake: 0
    property vector3d shakeOffset: Qt.vector3d(0, 0, 0)
    property var activeShake: null
    property var activeFade: null
    property vector3d punchangle: Qt.vector3d(0, 0, 0)
    property real fov: 0
    property var viewModel: null
    property var tank: null
    property var controlTank: null
    property var controlTrain: null
    property string side: "player"
    property int impulse: 0
    property bool godMode: false
    property bool noTarget: false
    property int weaponSelect: 0
    property int lastWeapon: 0
    signal ammoPickedUp(string type, int count)
    signal weaponPickedUp(int item)
    signal itemPickedUp(rect icon)
    signal damaged(var source, string kind)
    property int deadflag: deadNo

    property real armorvalue: 0
    property real painFinished: 0
    property int items: 0
    property int weapon: 0
    property int ammo9mm: 0
    property int glockClip: 0
    property int mp5Clip: 0
    property int mp5Grenades: 0
    property int pythonClip: 0
    property int ammo357: 0
    property int shotgunClip: 0
    property int ammoBuckshot: 0
    property int crossbowClip: 0
    property int ammoBolts: 0
    property int rpgClip: 0
    property int ammoRockets: 0
    property int egonAmmo: 0
    property int hornetAmmo: 0
    property int tripmineAmmo: 0
    property int satchelAmmo: 0
    property int handGrenadeAmmo: 0
    property int snarkAmmo: 0

    property var ladder: ({ ent: null, time: 0, holstered: false })

    property var driving: ({ train: null, move: 0 })

    property var hitbox: null
    property bool caught: false
    property var viewEntity: null
    property bool cameraAcquired: false
    readonly property real noise: Math.max(bodyNoise, weaponNoise)
    property real bodyNoise: 0
    property real weaponNoise: 0

    readonly property alias grabber: grabber
    readonly property alias flashlight: flashlight
    readonly property alias geiger: geiger
    readonly property alias suit: suit
    readonly property alias longjump: longjump
    readonly property var carried: ["health", "armorvalue", "items", "weapon", "lastWeapon", "ammo9mm",
        "glockClip", "mp5Clip", "mp5Grenades", "pythonClip", "ammo357", "shotgunClip", "ammoBuckshot", "crossbowClip",
        "ammoBolts", "rpgClip", "ammoRockets", "egonAmmo", "hornetAmmo", "tripmineAmmo", "satchelAmmo",
        "handGrenadeAmmo", "snarkAmmo", "godMode", "noTarget"]

    mins: Qt.vector3d(-0.16, -0.36, -0.16)
    maxs: Qt.vector3d(0.16, 0.36, 0.16)
    view_ofs: Qt.vector3d(0, 0.28, 0)
    aimOffset: view_ofs.times(0.8)
    classname: "player"
    bleeds: true
    canOpenDoors: true
    health: 100
    takedamage: damageYes
    die: playerDie
    objectLayer: solid ? Layers.Player : Layers.Item

    onViewEntityChanged: {
        weaponSelect = 0
        viewModel?.syncViewModel()
    }

    onFovChanged: view.applyFov(fov ? fov : vars.r_fov.value)

    Connections {
        target: view
        enabled: !!game.parms.weaponAnimation
        function onVisibleChanged() {
            if (view.visible && currentState === gameState)
                viewModel.current?.continueAnimation(game.parms.weaponAnimation)
        }
    }

    Component.onCompleted: {
        decodeLevelParms()

        playerController.playerRotation = eulerRotation
        eulerRotation = Qt.binding(function() { return playerController.playerRotation })

        viewModel = viewModelComponent.createObject(world)
        if (game.parms.weaponAnimation)
            viewModel.current?.continueOwnAnimation(game.parms.weaponAnimation.own)
        hitbox = hitboxComponent.createObject(world)
        noiseThink.next(wakeMonsters, 0.2)
    }

    Component.onDestruction: hitbox?.destroy()

    Component {
        id: hitboxComponent

        Body {
            shape: root.shape
            objectLayer: Layers.Hitbox
            motionType: Body.Static
            userData: root
            simulationEnabled: root.solid
            position: root.position.plus(Qt.vector3d(0, root.mins.y, 0))
        }
    }

    Binding {
        target: view.camera
        property: "eulerRotation"
        when: root.viewEntity
        value: root.viewEntity?.eulerRotation ?? Qt.vector3d(0, 0, 0)
    }

    Binding {
        target: view.camera
        property: "position"
        when: root.viewEntity
        value: root.viewEntity?.position ?? Qt.vector3d(0, 0, 0)
    }

    Combat {
        id: combat
    }

    Grabber {
        id: grabber
        player: root
    }

    Flashlight {
        id: flashlight
        player: root
    }

    Footsteps {
        id: footsteps
        player: root
    }

    Air {
        id: air
        player: root
    }

    Room {
        id: room
        player: root
    }

    Geiger {
        id: geiger
    }

    Suit {
        id: suit
        player: root
    }

    Longjump {
        id: longjump
        player: root
    }

    Sound {
        id: plFallpain3Sound
        ent: root
        channel: Defs.chanVoice
        length: 0.7
        source: Qt.resolvedUrl("Assets/sounds/player/pl_fallpain3.wav")
    }

    Sound {
        id: plPain2Sound
        ent: root
        channel: Defs.chanVoice
        length: 0.6
        source: Qt.resolvedUrl("Assets/sounds/player/pl_pain2.wav")
    }

    Sound {
        id: plPain4Sound
        ent: root
        channel: Defs.chanVoice
        length: 0.4
        source: Qt.resolvedUrl("Assets/sounds/player/pl_pain4.wav")
    }

    Sound {
        id: plPain5Sound
        ent: root
        channel: Defs.chanVoice
        length: 0.3
        source: Qt.resolvedUrl("Assets/sounds/player/pl_pain5.wav")
    }

    Sound {
        id: plPain6Sound
        ent: root
        channel: Defs.chanVoice
        length: 0.5
        source: Qt.resolvedUrl("Assets/sounds/player/pl_pain6.wav")
    }

    Sound {
        id: plPain7Sound
        ent: root
        channel: Defs.chanVoice
        length: 0.4
        source: Qt.resolvedUrl("Assets/sounds/player/pl_pain7.wav")
    }

    Sound {
        id: bodysplatSound
        ent: root
        channel: Defs.chanItem
        length: 2
        source: Qt.resolvedUrl("Assets/sounds/common/bodysplat.wav")
    }

    Sound {
        id: trainUseSound
        ent: root
        channel: Defs.chanItem
        volume: 0.8
        length: 0.9
        source: Qt.resolvedUrl("Assets/sounds/plats/train_use1.wav")
    }

    Sound {
        id: wpnSelectSound
        ent: root
        channel: Defs.chanItem
        volume: 0.4
        length: 0.2
        source: Qt.resolvedUrl("Assets/sounds/common/wpn_select.wav")
    }

    Sound {
        id: wpnDenyselectSound
        ent: root
        channel: Defs.chanItem
        volume: 0.4
        length: 0.2
        source: Qt.resolvedUrl("Assets/sounds/common/wpn_denyselect.wav")
    }

    Sound {
        id: smallmedkit1Sound
        ent: root
        channel: Defs.chanItem
        length: 0.8
        source: Qt.resolvedUrl("Assets/sounds/items/smallmedkit1.wav")
    }

    Sound {
        id: gunpickupSound
        ent: root
        channel: Defs.chanItem
        length: 0.7
        source: Qt.resolvedUrl("Assets/sounds/items/gunpickup2.wav")
    }

    Sound {
        id: clipSound
        ent: root
        channel: Defs.chanItem
        length: 0.3
        source: Qt.resolvedUrl("Assets/sounds/items/9mmclip1.wav")
    }

    WaterTransition {
        ent: root
        offset: Qt.vector3d(0, root.mins.y + 0.01, 0)
        onEntered: footsteps.wade(1)
        onExited: footsteps.wade(1)
    }

    Component {
        id: viewModelComponent

        ViewModel {
            weapon: root.weapon
        }
    }

    Connections {
        target: world
        enabled: !root.removed
        function onPhysics() { root.playerMove() }
    }

    Connections {
        target: root.body
        function onCharacterContact(other, position, normal) { root.bounceOff(normal) }
    }

    Think {
        id: noiseThink
    }

    function wakeMonsters() {
        noiseThink.next(wakeMonsters, 0.2)
        world.wakeMonsters(position, noise * 2)
    }

    function turnWithGround() {
        if (!onGround || !groundEntity?.solid)
            return
        // Jolt knows how the ground turns
        const turn = groundEntity.body?.getAngularVelocity() ?? Qt.vector3d(0, 0, 0)
        const yawSpeed = turn.y * 180 / Math.PI
        if (yawSpeed)
            playerController.playerRotation.y += yawSpeed * frameTime
    }

    function playerMove() {
        if (!body)
            return
        // the map settles before the player comes in, as in Quake
        if (currentState !== gameState) {
            calcRefdef()
            playerView.update()
            return
        }

        updateBaseVelocity()
        bounced = false
        dropPunchAngle()
        playerPreThink()

        if (health > 0) {
            if (!caught) {
                if (driving.train)
                    velocity = Qt.vector3d(0, 0, 0)
                else if (ladder.ent)
                    ladderMove()
                else if (waterJump)
                    waterJumpMove()
                else if (waterlevel >= 2)
                    waterMove()
                else
                    airMove()
            }

            if (waterlevel === 2 && !waterJump && !ladder.ent)
                checkWaterJump()
        }

        if (movetype === "walk" && !caught) {
            if (!checkWater() && !waterJump && !ladder.ent)
                addGravity()

            let stepUp = 0
            let stepDown = 0
            if (onGround && !ladder.ent) {
                stepUp = 0.18
                stepDown = -0.05
            }
            if (waterlevel >= 2 && !ladder.ent) {
                stepUp = 0.19
                stepDown = 0
            }
            if (waterJump) {
                stepUp = 0
                stepDown = 0
            }
            updateSettings.walkStairsStepUp = Qt.vector3d(0, stepUp, 0)
            updateSettings.stickToFloorStepDown = Qt.vector3d(0, stepDown, 0)

            const mv = game.sv_maxvelocity.value / 100
            velocity = Qt.vector3d(Math.max(-mv, Math.min(velocity.x, mv)),
                                   Math.max(-mv, Math.min(velocity.y, mv)),
                                   Math.max(-mv, Math.min(velocity.z, mv)))

            updatePosition()
            turnWithGround()
        }

        playerPostThink()

        if (game.intermission)
            calcIntermissionRefdef()
        else
            calcRefdef()

        playerView.update()
        viewModel.current?.update()
    }

    function playerPreThink() {
        if (!cameraAcquired) {
            impulseCommands()
            weaponCommands()
        }
        flashlight.updateBattery()

        if (tank && health <= 0)
            tank.stop()
        if (deadflag !== deadNo)
            playerDeathThink()

        room.update()
        if (!(health > 0))
            return
        air.update()
        geiger.update()
        if (!caught) {
            playerDuck()
            playerJump()
        }
        playerUse()
        holsterOnLadder()
        driveTrain()
    }

    function playerPostThink() {
        if (health > 0 && !tank && !ladder.holstered && !grabber.ent && grabber.attackReleased)
            weaponFrame()

        if (onGround && jumpFlag < 0) {
            const speed = -jumpFlag
            jumpFlag = 0
            world.addNoise(position, speed, 0.2)
            const pos = position.plus(Qt.vector3d(0, mins.y + 0.01, 0))
            if (speed >= 3.5 && health > 0) {
                if (Contents.pointContents(pos).inWater) {
                    footsteps.step(0.5)
                } else if (speed > 5.8) {
                    punchAxis(2, speed * 1.3)
                    footsteps.step(1)
                    plFallpain3Sound.play()
                    combat.t_damage(root, world, world, (speed - 5.8) * 22.5, "fall")
                    if (!(health > 0))
                        bodysplatSound.play()
                } else {
                    punchAxis(2, speed * 1.3)
                    footsteps.step(0.85)
                }
            }
        }
        footsteps.update()

        if (!onGround)
            jumpFlag = velocity.y

        updateNoise()
        tank?.control()
        grabber.update()
    }

    function updateNoise() {
        const ground = Qt.vector3d(velocity.x, 0, velocity.z).length()
        bodyNoise = onGround ? Math.min(ground, 5.12) : 0
        if (playerController.button2)
            bodyNoise += 1
        weaponNoise = Math.max(weaponNoise - 2.5 * frameTime, 0)
    }

    function makeNoise(loudness) {
        weaponNoise = Math.max(weaponNoise, loudness)
    }

    function healthkitPickup() {
        smallmedkit1Sound.play()
    }

    function gunpickup() {
        gunpickupSound.play()
    }

    function clipPickup() {
        clipSound.play()
    }

    function painSound(kind) {
        if (!(health > 0) || time < painFinished)
            return
        if (kind === "fall" || kind === "drown" || kind === "poison")
            return
        painFinished = time + 1
        const groans = [plPain2Sound, plPain4Sound, plPain5Sound, plPain6Sound, plPain7Sound]
        groans[Math.floor(Math.random() * groans.length)].play()
    }

    function playerDie() {
        suit.stop()
        deadflag = deadDying
        viewModel.current?.holster()
        viewModel.visible = false
        flashlight.visible = false
        view_ofs = Qt.vector3d(0, -0.08, 0)

        if (Math.random() < 0.6)
            [plPain5Sound, plPain6Sound, plPain7Sound][Math.floor(Math.random() * 3)].play()

        const deaths = [0.86, 0.96, 1.2, 0.73, 1.17, 0.7, 1.46]
        const dying = deaths[Math.floor(Math.random() * deaths.length)]
        th.next(() => { deadflag = deadDead }, dying)
    }

    function playerDeathThink() {
        if (onGround) {
            const along = Qt.vector3d(velocity.x, 0, velocity.z)
            const speed = along.length() - 2
            const slide = speed > 0 ? along.normalized().times(speed) : Qt.vector3d(0, 0, 0)
            velocity = Qt.vector3d(slide.x, velocity.y, slide.z)
        }

        const pressed = playerController.button0 || playerController.button1 || playerController.button2
                        || playerController.use
        if (deadflag === deadDead) {
            if (!pressed)
                deadflag = deadRespawnable
            return
        }
        if (deadflag !== deadRespawnable || !pressed)
            return

        game.restart()
    }

    function playerJump() {
        if (!playerController.button2) {
            jumpReleased = true
            return
        }

        if (waterJump)
            return

        if (waterlevel >= 2) {
            footsteps.swimUp()
            if (watertype === Defs.contentsWater)
                velocity.y = 1.0
            else if (watertype === Defs.contentsSlime)
                velocity.y = 0.8
            else
                velocity.y = 0.5
            return
        }

        if (!onGround) {
            jumpReleased = false
            return
        }

        if (!jumpReleased)
            return

        jumpReleased = false
        onGround = false
        footsteps.step(1)

        if (longjump.canLongJump()) {
            longjump.longJumpMove()
            return
        }

        if (groundEntity?.onConveyor)
            velocity = velocity.plus(baseVelocity)

        const speed = velocity.length()
        const threshold = 1.7 * game.sv_maxspeed.value / 100
        if (speed > threshold)
            velocity = velocity.times(threshold / speed * 0.65)

        velocity = Qt.vector3d(velocity.x, 2.7, velocity.z)
    }

    function setChangeParms(landmarkName) {
        const parms = {}
        for (const name of carried)
            parms[name] = root[name]
        parms.flashlightOn = flashlight.visible
        parms.battery = flashlight.battery
        parms.longjump = longjump.taken
        parms.rotation = eulerRotation.times(1)
        parms.velocity = velocity.times(1)
        parms.groundVelocity = groundVelocity.times(1)
        parms.ducked = ducked
        parms.weaponAnimation = viewModel.current?.animationParms() ?? null
        const train = driving.train
        parms.driving = train?.globalname ? { globalname: train.globalname, move: driving.move } : null

        const landmark = game.findLandmark(landmarkName)
        parms.offset = landmark ? position.minus(landmark.position) : null
        game.parms = parms
    }

    function decodeLevelParms() {
        const parms = game.parms
        if (parms.health === undefined)
            return

        for (const name of carried)
            root[name] = parms[name]
        flashlight.battery = parms.battery
        flashlight.visible = parms.flashlightOn
        longjump.taken = parms.longjump
        eulerRotation = parms.rotation
        velocity = parms.velocity
        groundVelocity = parms.groundVelocity
        if (parms.ducked) {
            ducked = true
            view_ofs = Qt.vector3d(0, 0.12, 0)
            mins = Qt.vector3d(-0.16, -0.18, -0.16)
            maxs = Qt.vector3d(0.16, 0.18, 0.16)
            applyBodyShape()
        }
    }

    function restoreDriving() {
        const was = game.parms.driving
        if (!was)
            return
        const train = world.find("globalname", was.globalname)[0]
        if (!train || train.removed)
            return
        driving.train = train
        driving.move = was.move
    }

    function placeByLandmark() {
        const name = game.entrance.landmark
        const offset = game.parms.offset
        if (!name || !offset)
            return
        const landmark = game.findLandmark(name)
        if (!landmark) {
            gameConsole.conPrint(`No info_landmark ${name} on ${game.mapname}\n`, "warning")
            return
        }
        teleport(landmark.position.plus(offset))
    }

    function playerUse() {
        const down = playerController.use !== 0
        const wasDown = useHeld
        useHeld = down

        if (tank) {
            if (down && !wasDown)
                tank.stop()
            return
        }

        if (grabber.ent) {
            if (down && !wasDown)
                grabber.release(false)
            return
        }

        if (driving.train) {
            if (down && !wasDown)
                driving.train = null
            return
        }

        if (!down && !wasDown)
            return
        if (down && !wasDown) {
            if (takeTrain()) {
                trainUseSound.play()
                return
            }
            if (controlTank && !controlTank.removed) {
                wpnSelectSound.play()
                controlTank.use(root, root, useSet, 1)
                return
            }
            if (grabber.grab()) {
                wpnSelectSound.play()
                return
            }
        }

        const ent = findUsable()
        if (down && !wasDown && ent?.use)
            wpnSelectSound.play()
        else if (down && !wasDown)
            wpnDenyselectSound.play()
        if (!ent?.use)
            return

        if (down && !wasDown)
            ent.use(root, root, ent.useSet, 1)
        else if (down && (ent.caps & ent.capHold))
            ent.use(root, root, ent.useSet, 1)
        else if (!down && (ent.caps & ent.capPressRelease))
            ent.use(root, root, ent.useSet, 0)
    }

    function takeTrain() {
        if (!onGround || playerController.button2)
            return false

        const train = trainToDrive()
        if (!train || train.removed)
            return false
        if (groundEntity !== train)
            return false
        if (train.spawnflags & train.trainRailSpeed)
            return false
        if (!train.track)
            return false
        driving.train = train
        driving.move = Math.sign(playerController.forwardMove)
        return true
    }

    function trainToDrive() {
        if (controlTrain)
            return controlTrain
        const ground = groundEntity
        if (ground?.classname === "func_tracktrain" && !ground.controls)
            return ground
        return null
    }

    function driveTrain() {
        const train = driving.train
        if (!train)
            return

        const railSpeed = train.spawnflags & train.trainRailSpeed
        const strafe = playerController.sideMove !== 0
        if (train.removed || trainToDrive() !== train || groundEntity !== train
                || railSpeed || !onGround || strafe) {
            driving.train = null
            return
        }

        const move = Math.sign(playerController.forwardMove)
        if (move && move !== driving.move)
            train.shiftSpeed(move)
        driving.move = move
    }

    Component {
        id: useShapeComponent
        SphereShape {
            diameter: 1.28
        }
    }

    function findUsable() {
        const eyes = position.plus(view_ofs)
        const usable = capPress | capHold | capPressRelease

        const shape = useShapeComponent.createObject(null)
        const trans = Qt.matrix4x4()
        trans.translate(position)
        const solid = physicsSystem.collideShape(shape, trans, Qt.vector3d(0, 0, 0), Layers.Normal, [body], 64)
        const passable = physicsSystem.collideShape(shape, trans, Qt.vector3d(0, 0, 0), Layers.BP_NonSolid,
                                                    Layers.NonSolid, [body], 64)
        const results = solid.concat(passable)
        shape.destroy()

        let best = null
        let bestDot = 0.7
        for (let i = 0; i < results.length; ++i) {
            const ent = results[i].body2?.userData
            if (!ent || ent.removed || !(ent.caps & usable))
                continue

            const closest = Qt.vector3d(M.bound(ent.absmin.x, eyes.x, ent.absmax.x),
                                        M.bound(ent.absmin.y, eyes.y, ent.absmax.y),
                                        M.bound(ent.absmin.z, eyes.z, ent.absmax.z))
            const tail = closest.minus(eyes)
            if (tail.fuzzyEquals(Qt.vector3d(0, 0, 0)))
                continue

            const dot = tail.normalized().dotProduct(forward)
            if (dot > bestDot) {
                best = ent
                bestDot = dot
            }
        }

        return best
    }

    function weaponFrame() {
        const weapon = viewModel.current
        if (!weapon)
            return
        if (!playerController.button0 && !playerController.button1)
            weapon.emptySoundPlayed = false
        weapon.weaponFrame()
    }

    function weaponReady(next) {
        return (items & next.item) !== 0 && next.hasAmmo
    }

    function changeWeapon(next) {
        if (!next || next === viewModel.current || !weaponReady(next))
            return false
        if (health <= 0 || weaponHolstered())
            return false
        if (viewModel.current && !viewModel.current.canHolster)
            return false
        weapon = next.item
        return true
    }

    function weaponHolstered() {
        return ladder.holstered || grabber.ent || tank || viewEntity
    }

    function bestWeapon() {
        const current = viewModel.current
        if (current && !current.canHolster)
            return null

        const candidates = viewModel.weapons.filter(next => next !== current && next.item !== Defs.itRpg && weaponReady(next))
        if (current && current.priority >= 0) {
            const same = candidates.find(next => next.priority === current.priority)
            if (same)
                return same
        }

        let best = null
        for (const next of candidates) {
            if (next.priority >= 0 && (!best || next.priority > best.priority))
                best = next
        }
        return best
    }

    function removeAllItems() {
        weapon = 0
        lastWeapon = 0
        weaponSelect = 0
        items &= Defs.itSuit

        ammo9mm = 0
        glockClip = 0
        mp5Clip = 0
        mp5Grenades = 0
        pythonClip = 0
        ammo357 = 0
        shotgunClip = 0
        ammoBuckshot = 0
        crossbowClip = 0
        ammoBolts = 0
        rpgClip = 0
        ammoRockets = 0
        egonAmmo = 0
        hornetAmmo = 0
        tripmineAmmo = 0
        satchelAmmo = 0
        handGrenadeAmmo = 0
        snarkAmmo = 0

        viewModel.satchel.removeSatchels()
        tank?.stop()
    }

    function changeSpentWeapon() {
        const next = bestWeapon()
        if (next) {
            changeWeapon(next)
            return
        }
        items &= ~viewModel.current.item
        weapon = 0
    }

    function weaponCommands() {
        if (!weaponSelect)
            return
        const next = viewModel.findWeapon(weaponSelect)
        weaponSelect = 0

        const old = weapon
        if (changeWeapon(next))
            lastWeapon = old
    }

    function impulseCommands() {
        if (impulse === 100) {
            if (flashlight.visible)
                flashlight.turnOff()
            else if ((items & Defs.itSuit) && flashlight.battery >= 1)
                flashlight.turnOn()
        } else if (impulse === 101) {
            cheatCommand()
        }

        impulse = 0
    }

    function cheatCommand() {
        if (!game.cheatsAllowed())
            return

        if (health <= 0)
            return

        if (!(items & Defs.itSuit))
            suit.hevLogon()

        items = items | Defs.itSuit
                      | Defs.itCrowbar
                      | Defs.itGlock
                      | Defs.itPython
                      | Defs.itMp5
                      | Defs.itShotgun
                      | Defs.itCrossbow
                      | Defs.itRpg
                      | Defs.itGauss
                      | Defs.itEgon
                      | Defs.itHgun
                      | Defs.itHandGrenade
                      | Defs.itSatchel
                      | Defs.itTripmine
                      | Defs.itSnark

        for (const next of viewModel.weapons) {
            if (next.clipName)
                root[next.clipName] = next.clipSize
            if (next.ammoType)
                root[next.ammoType] = next.maxAmmo
            if (next.ammo2Type)
                root[next.ammo2Type] = next.maxAmmo2
        }

        armorvalue = 100
        gunpickup()

        if (!viewModel.current)
            changeWeapon(bestWeapon())
    }

    function playerDuck() {
        if (!playerController.duck) {
            duckPressTime = -1
            if (ducking) {
                ducking = false
                view_ofs = Qt.vector3d(0, 0.28, 0)
            }
            if (ducked)
                tryUnduck()
            return
        }

        if (ducked)
            return

        if (ducking) {
            duckTime -= frameTime
        } else if (onGround) {
            ducking = true
            duckTime = 1
            duckPressTime = time
        }

        if (!onGround || duckTime <= 0.6) {
            if (!tryDuck())
                duckTime = 0.6
            return
        }

        const t = M.bound(0, (1 - duckTime) / 0.4, 1)
        const frac = 3 * t * t - 2 * t * t * t
        view_ofs = Qt.vector3d(0, 0.28 - 0.34 * frac, 0)
    }

    function tryDuck() {
        if (!setHull(true))
            return false
        ducking = false
        ducked = true
        view_ofs = Qt.vector3d(0, 0.12, 0)
        return true
    }

    function tryUnduck() {
        if (!setHull(false))
            return false
        ducked = false
        view_ofs = Qt.vector3d(0, 0.28, 0)
        return true
    }

    function setHull(duck) {
        const prevMins = mins
        const prevMaxs = maxs
        if (duck) {
            mins = Qt.vector3d(-0.16, -0.18, -0.16)
            maxs = Qt.vector3d(0.16, 0.18, 0.16)
        } else {
            mins = Qt.vector3d(-0.16, -0.36, -0.16)
            maxs = Qt.vector3d(0.16, 0.36, 0.16)
        }
        if (applyBodyShape())
            return true
        mins = prevMins
        maxs = prevMaxs
        applyBodyShape()
        return false
    }

    function applyBodyShape() {
        if (!body || !body.setShape(1.5 * characterPadding, objectLayer, [body]))
            return false
        if (solid) {
            const inner = body.innerBodyShape
            body.innerBodyShape = null
            body.innerBodyShape = inner
        }
        return true
    }

    function calcBob() {
        if (!onGround || !game.cl_bobcycle.value)
            return bob

        let cycle = time - Math.floor(time / game.cl_bobcycle.value) * game.cl_bobcycle.value
        cycle /= game.cl_bobcycle.value
        if (cycle < game.cl_bobup.value)
            cycle = Math.PI * cycle / game.cl_bobup.value
        else
            cycle = Math.PI + Math.PI * (cycle - game.cl_bobup.value) / (1.0 - game.cl_bobup.value)

        const speed = Math.sqrt(velocity.x * velocity.x + velocity.z * velocity.z)
        let value = speed * game.cl_bob.value
        value = value * 0.3 + value * 0.7 * Math.sin(cycle)
        if (value > 4.0)
            value = 4.0
        else if (value < -7.0)
            value = -7.0
        return value
    }

    function calcRoll() {
        if (!game.cl_rollangle.value)
            return 0.0

        let side = velocity.dotProduct(root.right) * 100
        const sign = side < 0 ? -1 : 1
        side = Math.abs(side)

        if (side < game.cl_rollspeed.value)
            return side * sign * game.cl_rollangle.value / game.cl_rollspeed.value

        return game.cl_rollangle.value * sign
    }

    function calcIntermissionRefdef() {
        eulerRotation.x = angles.x + Math.sin(time * game.v_ipitch_cycle) * game.v_ipitch_level
        eulerRotation.y = angles.y + Math.sin(time * game.v_iyaw_cycle) * game.v_iyaw_level
        eulerRotation.z = angles.z + Math.sin(time * game.v_iroll_cycle) * game.v_iroll_level
    }

    function calcRefdef() {
        bob = calcBob()
        roll = deadflag !== deadNo ? 80 : calcRoll()

        waterViewOffset = 0
        if (waterlevel >= 2) {
            const camera = Qt.vector3d(position.x, position.y + view_ofs.y + bob, position.z)
            const start = camera.plus(Qt.vector3d(0, 0.12, 0))
            const hit = physicsSystem.castRay(start, Qt.vector3d(0, -0.24, 0), Layers.BP_NonSolid, Layers.NonSolid, [])
            if (hit.body && Contents.isWater(Contents.bodyContents(hit.body))) {
                const dy = camera.y - hit.position.y
                if (Math.abs(dy) < 0.12) {
                    if (dy >= 0)
                        waterViewOffset = 0.06 - dy / 2
                    else
                        waterViewOffset = -0.06 - dy / 2
                }
            }
        }

        if (onGround && (position.y - oldY) > 0.0) {
            oldY += frameTime * 1.6
            if (oldY > position.y)
                oldY = position.y
            else if ((position.y - oldY) > 0.18)
                oldY = position.y - 0.18
            position.y += oldY - position.y
        } else {
            oldY = position.y
        }
    }

    function dropPunchAngle() {
        let len = punchangle.length()
        if (len <= 0)
            return
        len -= (10 + len * 0.5) * frameTime
        punchangle = punchangle.normalized()
        if (len < 0)
            len = 0
        punchangle = punchangle.times(len)
    }

    function punchAxis(axis, value) {
        if (axis === 0)
            punchangle = Qt.vector3d(-value, punchangle.y, punchangle.z)
        else if (axis === 1)
            punchangle = Qt.vector3d(punchangle.x, value, punchangle.z)
        else
            punchangle = Qt.vector3d(punchangle.x, punchangle.y, value)
    }

    function userFriction() {
        const speed = Math.sqrt(velocity.x * velocity.x + velocity.z * velocity.z)
        if (!speed)
            return

        const start = Qt.vector3d(position.x + velocity.x / speed * 0.16,
                                  position.y + mins.y,
                                  position.z + velocity.z / speed * 0.16)
        const hit = physicsSystem.castRay(start, Qt.vector3d(0, -0.34, 0), Layers.World, [body])

        const floorFriction = hit.fraction >= 1.0
                ? game.sv_friction.value * game.edgefriction.value
                : game.sv_friction.value

        const control = speed < game.sv_stopspeed.value / 100 ? game.sv_stopspeed.value / 100 : speed
        let newSpeed = speed - frameTime * control * floorFriction * friction
        if (newSpeed < 0)
            newSpeed = 0
        newSpeed /= speed

        velocity = velocity.times(newSpeed)
    }

    function accelerate(wishSpeed, wishDir) {
        const currentSpeed = velocity.dotProduct(wishDir)
        const addSpeed = wishSpeed - currentSpeed
        if (addSpeed <= 0)
            return
        let accelSpeed = game.sv_accelerate.value * frameTime * wishSpeed * friction
        if (accelSpeed > addSpeed)
            accelSpeed = addSpeed
        velocity = velocity.plus(wishDir.times(accelSpeed))
    }

    function airAccelerate(wishSpeed, wishVel) {
        let wishSpd = wishVel.length()
        wishVel = wishVel.normalized()
        if (wishSpd > 0.3)
            wishSpd = 0.3
        const currentSpeed = velocity.dotProduct(wishVel)
        const addSpeed = wishSpd - currentSpeed
        if (addSpeed <= 0)
            return
        let accelSpeed = game.sv_accelerate.value * frameTime * wishSpeed * friction
        if (accelSpeed > addSpeed)
            accelSpeed = addSpeed
        velocity = velocity.plus(wishVel.times(accelSpeed))
    }

    function airMove() {
        const forward = Quaternion.fromEulerAngles(0, eulerRotation.y, 0).times(Qt.vector3d(0, 0, -1))

        let forwardMove = playerController.forwardMove
        let sideMove = playerController.sideMove
        if (ducked) {
            forwardMove *= 0.333
            sideMove *= 0.333
        }

        let wishVel = forward.times(forwardMove).plus(root.right.times(sideMove))
        let wishDir = Qt.vector3d(wishVel.x, wishVel.y, wishVel.z)
        let wishSpeed = wishDir.length()
        wishDir = wishDir.normalized()
        if (wishSpeed > game.sv_maxspeed.value / 100) {
            wishVel = wishVel.times(game.sv_maxspeed.value / 100 / wishSpeed)
            wishSpeed = game.sv_maxspeed.value / 100
        }

        if (onGround) {
            userFriction()
            accelerate(wishSpeed, wishDir)
        } else {
            airAccelerate(wishSpeed, wishVel)
        }
    }

    function checkWater() {
        const point = position.plus(Qt.vector3d(0, mins.y + 0.01, 0))

        waterlevel = 0
        watertype = Defs.contentsEmpty
        let trace = Contents.pointContents(point)
        if (trace.inWater) {
            watertype = trace.contents
            waterlevel = 1
            point.y = position.y + (mins.y + maxs.y) / 2
            trace = Contents.pointContents(point)
            if (trace.inWater) {
                waterlevel = 2
                point.y = position.y + view_ofs.y
                trace = Contents.pointContents(point)
                if (trace.inWater)
                    waterlevel = 3
            }
        }

        return waterlevel > 1
    }

    function checkWaterJump() {
        if (velocity.y < -1.8)
            return

        let fwd = Qt.vector3d(forward.x, 0, forward.z)
        fwd = fwd.normalized()
        if (Qt.vector3d(velocity.x, 0, velocity.z).dotProduct(fwd) < 0)
            return

        let start = Qt.vector3d(position.x, position.y, position.z)
        start.y += 0.08
        let end = start.plus(fwd.times(0.24))
        let trace = physicsSystem.castRay(start, end.minus(start), Layers.Normal, [body])

        // solid at waist
        if (trace.fraction >= 1 || Math.abs(trace.normal.y) >= 0.1)
            return

        start.y += maxs.y - 0.08
        end = start.plus(fwd.times(0.24))
        trace = physicsSystem.castRay(start, end.minus(start), Layers.Normal, [body])

        // open at eye level
        if (trace.fraction < 1)
            return

        waterJump = true
        velocity.y = 2.25
        jumpReleased = false
    }

    function waterJumpMove() {
        if (waterlevel === 0)
            waterJump = false
        velocity.x = 0
        velocity.z = 0
    }

    function waterMove() {
        let forwardMove = playerController.forwardMove
        let sideMove = playerController.sideMove
        let upMove = playerController.upMove
        if (ducked) {
            forwardMove *= 0.333
            sideMove *= 0.333
            upMove *= 0.333
        }

        let wishVel = forward.times(forwardMove).plus(right.times(sideMove))
        if (forwardMove === 0.0 && sideMove === 0.0 && upMove === 0.0)
            wishVel.y -= 0.6
        else
            wishVel.y += upMove

        let wishSpeed = wishVel.length()
        if (wishSpeed > game.sv_maxspeed.value / 100) {
            wishVel = wishVel.times(game.sv_maxspeed.value / 100 / wishSpeed)
            wishSpeed = game.sv_maxspeed.value / 100
        }
        wishSpeed *= 0.8
        //
        // water friction
        //
        const speed = velocity.length()
        let newSpeed = 0
        if (speed) {
            newSpeed = speed - frameTime * speed * game.sv_friction.value * friction
            if (newSpeed < 0)
                newSpeed = 0
            velocity = velocity.times(newSpeed / speed)
        }
        //
        // water acceleration
        //
        if (wishSpeed < 0.001)
            return

        const addSpeed = wishSpeed - newSpeed
        if (addSpeed <= 0)
            return

        wishVel = wishVel.normalized()
        let accelSpeed = game.sv_accelerate.value * frameTime * wishSpeed * friction
        if (accelSpeed > addSpeed)
            accelSpeed = addSpeed

        velocity = velocity.plus(wishVel.times(accelSpeed))
    }

    function holsterOnLadder() {
        if (!ladder.ent) {
            if (!ladder.holstered)
                return
            ladder.holstered = false
            if (grabber.ent || tank)
                return
            viewModel.visible = true
            viewModel.current?.draw()
            return
        }

        if (ladder.holstered)
            return
        if (time - ladder.time < frameTime)
            return
        ladder.holstered = true
        viewModel.current?.holster()
        viewModel.visible = false
    }

    function ladderNormal() {
        const brush = ladder.ent.brush
        const to = ladder.ent.absmin.plus(ladder.ent.size.times(0.5))
        const hits = physicsSystem.collectRay(position, to.minus(position), Layers.BP_Sensor, Layers.Sensor, [body], 8)
        for (const hit of hits) {
            if (hit.body === brush)
                return hit.normal
        }
        return null
    }

    function ladderMove() {
        const normal = ladderNormal()
        if (!normal)
            return

        if (playerController.button2) {
            velocity = normal.times(2.7)
            return
        }

        const forwardMove = playerController.forwardMove
        const sideMove = playerController.sideMove
        if (!forwardMove && !sideMove) {
            velocity = Qt.vector3d(0, 0, 0)
            return
        }

        let speed = Math.min(2, game.sv_maxspeed.value / 100)
        if (ducked)
            speed *= 0.333

        let wishVel = Qt.vector3d(0, 0, 0)
        if (forwardMove)
            wishVel = wishVel.plus(root.forward.times(Math.sign(forwardMove) * speed))
        if (sideMove)
            wishVel = wishVel.plus(root.right.times(Math.sign(sideMove) * speed))

        const from = wishVel.dotProduct(normal)
        const along = wishVel.minus(normal.times(from))
        const up = Qt.vector3d(0, 1, 0).minus(normal.times(normal.y))
        const climb = up.length() > 0.001 ? up.normalized().times(-from) : Qt.vector3d(0, 0, 0)
        velocity = along.plus(climb)

        if (onGround && from > 0)
            velocity = velocity.plus(normal.times(2))
    }

    QtObject {
        id: playerView

        function updateFog() {
            world.fog.density = 0

            const hits = physicsSystem.collidePoint(view.camera.position, Layers.BP_NonSolid, Layers.NonSolid, [])
            for (let i = 0; i < hits.length; ++i) {
                const body = hits[i].body
                if (!body)
                    continue
                if (!Contents.isWater(Contents.bodyContents(body)))
                    continue
                world.fog.color = body.userData.fogColor
                world.fog.density = body.userData.fogDensity
            }
        }

        function updateCamera() {
            if (root.viewEntity)
                return

            const bob = game.intermission ? 0 : root.bob
            const pos = Qt.vector3d(root.position.x, root.position.y + root.view_ofs.y + root.waterViewOffset + bob,
                                    root.position.z)
            view.camera.position = pos.plus(root.shakeOffset.times(0.01))
            view.camera.eulerRotation = Qt.vector3d(root.eulerRotation.x + root.punchangle.x,
                                                    root.eulerRotation.y + root.punchangle.y,
                                                    root.eulerRotation.z - root.roll - root.punchangle.z - root.shake)
        }

        function updateViewModel() {
            const pitch = root.eulerRotation.x + root.punchangle.x
            const yaw = root.eulerRotation.y + root.punchangle.y
            const dir = Quaternion.fromEulerAngles(pitch, yaw, 0).times(Qt.vector3d(0, 0, -1))
            const pos = view.camera.position.plus(dir.times(root.bob * 0.4)).plus(Qt.vector3d(0, -0.01, 0))
            root.viewModel.position = pos.minus(root.shakeOffset.times(0.001))
            root.viewModel.eulerRotation = Qt.vector3d(pitch - root.bob * 30, yaw - root.bob * 50,
                                                       root.eulerRotation.z - root.bob * 100 - root.shake * 0.9)
        }

        function update() {
            updateCamera()
            updateViewModel()
            world.lightStyleTextureData.animateLights(time)
            updateFog()
        }
    }
}
