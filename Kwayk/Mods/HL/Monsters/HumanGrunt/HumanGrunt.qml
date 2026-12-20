// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M
import "../../js/helpers.js" as Helpers

WalkingMonster {
    id: root

    readonly property int weaponMp5: 1
    readonly property int weaponHandGrenade: 2
    readonly property int weaponLauncher: 4
    readonly property int weaponShotgun: 8
    readonly property int gruntSilent: 2

    readonly property alias ragdoll: ragdoll
    readonly property alias rappel: rappel

    property int weapons: weaponMp5 | weaponHandGrenade
    property bool lost: false
    property real backOffFinished: 0
    property real repositionFinished: 0
    property real reportFinished: 0
    property real idleFinished: 0
    property string netname: ""

    readonly property bool shotgun: weapons & weaponShotgun
    readonly property bool limping: health <= 20

    classname: "monster_human_grunt"
    componentUrl: Qt.resolvedUrl("HumanGrunt.qml")
    side: "military"
    canOpenDoors: true
    modelComponent: Assets.Hgrunt {}
    health: 50
    takedamage: damageYes
    busy: hostile.enemy !== null || evade.running || cower.running
    view_ofs: Qt.vector3d(0, 0.73, 0)
    idleActivity: hostile.enemy ? activityCombatIdle : activityIdle

    pain: (attacker, damage) => hostile.pain(attacker, damage)

    die: () => {
        ragdoll.fall()
        dropWeapon()
    }

    moveTo {
        walk: root.limping ? "limpingwalk" : "walk1"
        walkYawSpeed: 360
        run: root.limping ? "limpingrun" : "run"
        runYawSpeed: 300
        standYawSpeed: 360
        turnLeft: "180L"
        turnRight: "180R"
    }

    Component {
        id: mp5Item
        Mp5Item {}
    }

    Component {
        id: shotgunItem
        ShotgunItem {}
    }

    Component {
        id: grenadesItem
        Mp5grenadesItem {}
    }

    Component {
        id: mp5Shell

        Shell {
            hull: Qt.resolvedUrl("../../Assets/models/shell/meshes/studio_0_mesh.mesh")

            Assets.Shell {}
        }
    }

    Component {
        id: shotgunShell

        Shell {
            hull: Qt.resolvedUrl("../../Assets/models/shotgunshell/meshes/studio_shell_0_mesh.mesh")

            Assets.Shotgunshell {}
        }
    }

    Component {
        id: handGrenadeComponent
        TimedGrenade {}
    }

    Component {
        id: launcherGrenadeComponent
        ContactGrenade {}
    }

    Component.onCompleted: {
        idleFinished = time + M.random(10, 30)
        let head = 0
        let gun = 0
        modelSkin = Math.random() < 0.2 ? 1 : 0
        if (weapons & weaponShotgun) {
            head = 2
            gun = 1
        } else if (weapons & weaponLauncher) {
            head = 3
            modelSkin = 1
        }
        modelBody = head + gun * 4
    }

    Sight {
        id: sight
        range: 20.48
        fov: 78
        rangeNear: 1.2
    }

    Danger {
        onSensed: data => {
            if (root.script || root.health <= 0)
                return
            if (evade.running || cower.running)
                return
            const params = { from: data.position, distance: data.radius + 0.5, motion: "RUN" }
            if (root.startAction(evade, params, 1))
                root.sayGrenade()
        }
    }

    Report {
        onSensed: data => {
            if (root.script || root.health <= 0)
                return
            if (hostile.enemy)
                return
            if (!root.isBodyFree && !root.walksRoute)
                return
            hostile.face(data.position)
        }
    }

    Evade {
        id: evade
        agent: world.humanAgent
        walk: root.limping ? "limpingwalk" : "walk1"
        walkYawSpeed: 360
        run: root.limping ? "limpingrun" : "run"
        runYawSpeed: 300
        standYawSpeed: 360
        turnLeft: "180L"
        turnRight: "180R"

        onFinished: {
            if (hostile.enemy)
                hostile.face(hostile.enemy.position)
        }
        onFailed: root.startAction(cower, { name: "cower" }, 1)
    }

    Evade {
        id: backOff
        agent: world.humanAgent
        walk: root.limping ? "limpingwalk" : "walk1"
        walkYawSpeed: 360
        run: root.limping ? "limpingrun" : "run"
        runYawSpeed: 300
        standYawSpeed: 360
        turnLeft: "180L"
        turnRight: "180R"

        onFinished: {
            const enemy = hostile.enemy
            if (!enemy)
                return
            hostile.face(enemy.position)
            if (enemy.position.minus(root.position).length() < 2)
                root.backOffFinished = time + 3
        }
        onFailed: root.backOffFinished = time + 3
    }

    Evade {
        id: reposition
        agent: world.humanAgent
        walk: root.limping ? "limpingwalk" : "walk1"
        walkYawSpeed: 360
        run: root.limping ? "limpingrun" : "run"
        runYawSpeed: 300
        standYawSpeed: 360
        turnLeft: "180L"
        turnRight: "180R"

        onFinished: {
            if (hostile.enemy)
                hostile.face(hostile.enemy.position)
        }
    }

    Chase {
        id: chase
        agent: world.humanAgent
        run: root.limping ? "limpingrun" : "run"
        runYawSpeed: 300
    }

    Reload {
        id: reload
        gun: burst
        clipSequence: root.shotgun ? "reload_shotgun" : "reload_mp5"

        onLoaded: grReload1Sound.play()
    }

    Play {
        id: cower
    }

    Melee {
        id: melee
        activity: 30
        range: 0.64
        angle: 45
        yawSpeed: 120
        blows: [{ event: 3, damage: 10, forward: 1, up: 0.5 }]
        reach: 0.7
        box: Qt.vector3d(0.32, 0.36, 0.32)
        viewPunch: 15
        ignored: ["monster_snark", "hornet"]

        onStruck: hit => {
            if (root.dead || root.health <= 0)
                return
            clawMiss2Sound.play()
        }
    }

    Burst {
        id: burst
        range: 10.24
        angle: 60
        yawSpeed: 120
        minRange: 0.64
        crouchShot: root.shotgun ? "crouching_shotgun" : "crouching_mp5"
        standShot: root.shotgun ? "standing_shotgun" : "standing_mp5"
        clip: root.shotgun ? 8 : 36
        pellets: root.shotgun ? 5 : 1
        spread: root.shotgun ? 0.131 : 0.087
        bulletRange: 20.48
        damage: root.shotgun ? 5 : 4
        tracerChance: root.shotgun ? 0 : 0.3
        shell: root.shotgun ? shotgunShell : mp5Shell

        onShotFired: event => {
            if (event !== 4)
                return
            if (root.shotgun)
                sbarrel1Sound.play()
            else
                Helpers.randomItem([grMgun1Sound, grMgun2Sound]).play()
        }
    }

    Toss {
        id: launcher
        armed: root.weapons & root.weaponLauncher
        range: 20.48
        angle: 60
        yawSpeed: 120
        throwSequence: "launchgrenade"
        event: 8
        grenade: launcherGrenadeComponent
        speed: 6
        minRange: 2.56
        recheck: 1
        standing: true
        aimAt: enemy => root.leadPoint(enemy)

        onThrowingChanged: {
            if (throwing)
                root.sayGrenade()
        }
        onThrown: glauncherSound.play()
    }

    Toss {
        id: handGrenade
        armed: !launcher.armed && root.weapons & root.weaponHandGrenade
        yawSpeed: 120
        throwSequence: "throwgrenade"
        event: 7
        grenade: handGrenadeComponent
        fuse: 3.5
        minRange: 2.56
        scatter: 0.24
        aimAt: enemy => Qt.vector3d(hostile.enemySeenAt.x, hostile.enemySeenAt.y + enemy.mins.y, hostile.enemySeenAt.z)

        onThrowingChanged: {
            if (throwing)
                root.sayGrenade()
        }
        onThrown: hostile.chaseFinished = time + fuse
    }

    Connections {
        target: hostile

        function onEnemyVisibleChanged() {
            root.lost = !hostile.enemyVisible
        }
    }

    Hearing {
        onSensed: data => hostile.listen(data.position)
    }

    Hostile {
        id: hostile
        senses: [sight]
        actions: [moveTo, chase, melee, launcher, burst]
    }

    Rappel {
        id: rappel
        gun: burst
        target: () => hostile.enemyVisible ? hostile.enemy : null
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: HumanGruntRagdoll {}
        flinches: ({
            "Bip01 L Arm": activityLeftArmFlinch,
            "Bip01 L Arm1": activityLeftArmFlinch,
            "Bip01 L Arm2": activityLeftArmFlinch,
            "Bip01 R Arm": activityRightArmFlinch,
            "Bip01 R Arm1": activityRightArmFlinch,
            "Bip01 R Arm2": activityRightArmFlinch,
            "Bip01 L Leg": activityLeftLegFlinch,
            "Bip01 L Leg1": activityLeftLegFlinch,
            "Bip01 L Toe0": activityLeftLegFlinch,
            "Bip01 R Leg": activityRightLegFlinch,
            "Bip01 R Leg1": activityRightLegFlinch,
            "Bip01 R Toe0": activityRightLegFlinch
        })
    }

    Sound {
        id: grMgun1Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.9
        source: Qt.resolvedUrl("../../Assets/sounds/hgrunt/gr_mgun1.wav")
    }

    Sound {
        id: grMgun2Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 1.1
        source: Qt.resolvedUrl("../../Assets/sounds/hgrunt/gr_mgun2.wav")
    }

    Sound {
        id: sbarrel1Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 1.1
        source: Qt.resolvedUrl("../../Assets/sounds/weapons/sbarrel1.wav")
    }

    Sound {
        id: glauncherSound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        volume: 0.8
        length: 1.3
        source: Qt.resolvedUrl("../../Assets/sounds/weapons/glauncher.wav")
    }

    Sound {
        id: grReload1Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 1.1
        source: Qt.resolvedUrl("../../Assets/sounds/hgrunt/gr_reload1.wav")
    }

    Sound {
        id: clawMiss2Sound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        length: 0.4
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/claw_miss2.wav")
    }

    Sound {
        id: grPain1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.1
        source: Qt.resolvedUrl("../../Assets/sounds/hgrunt/gr_pain1.wav")
    }

    Sound {
        id: grPain2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.2
        source: Qt.resolvedUrl("../../Assets/sounds/hgrunt/gr_pain2.wav")
    }

    Sound {
        id: grPain3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.6
        source: Qt.resolvedUrl("../../Assets/sounds/hgrunt/gr_pain3.wav")
    }

    Sound {
        id: grPain4Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.2
        source: Qt.resolvedUrl("../../Assets/sounds/hgrunt/gr_pain4.wav")
    }

    Sound {
        id: grPain5Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.3
        source: Qt.resolvedUrl("../../Assets/sounds/hgrunt/gr_pain5.wav")
    }

    Sound {
        id: grDie1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnSmall
        length: 1.3
        source: Qt.resolvedUrl("../../Assets/sounds/hgrunt/gr_die1.wav")
    }

    Sound {
        id: grDie2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnSmall
        length: 2.3
        source: Qt.resolvedUrl("../../Assets/sounds/hgrunt/gr_die2.wav")
    }

    Sound {
        id: grDie3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnSmall
        length: 3
        source: Qt.resolvedUrl("../../Assets/sounds/hgrunt/gr_die3.wav")
    }

    Sound {
        id: grIdle1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        volume: 0.35
        length: 3
        source: Qt.resolvedUrl("../../Assets/sounds/hgrunt/gr_idle1.wav")
    }

    Sound {
        id: grIdle2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        volume: 0.35
        length: 2.6
        source: Qt.resolvedUrl("../../Assets/sounds/hgrunt/gr_idle2.wav")
    }

    Sound {
        id: grIdle3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        volume: 0.35
        length: 2.5
        source: Qt.resolvedUrl("../../Assets/sounds/hgrunt/gr_idle3.wav")
    }

    Sound {
        id: grenadeSound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        volume: 0.35
        length: 0.9
        source: Qt.resolvedUrl("../../Assets/sounds/hgrunt/grenade!.wav")
    }

    Connections {
        target: root

        function onHurt(attacker) {
            if (root.dead || root.health <= 0 || time < root.painFinished)
                return
            root.painFinished = time + 1
            Helpers.randomItem([grPain1Sound, grPain2Sound, grPain3Sound, grPain4Sound, grPain5Sound]).play()
        }

        function onDied(attacker) {
            Helpers.randomItem([grDie1Sound, grDie2Sound, grDie3Sound]).play()
        }
    }

    function decide() {
        const enemy = hostile.enemy
        const body = channelOwners.body
        if (enemy === player && hostile.enemyVisible && time >= reportFinished) {
            reportFinished = time + 1
            world.enemySpotted(root, enemy.position, 15)
        }
        const busy = body === backOff || body === reposition || body === burst
        if (enemy?.health > 0 && busy && melee.distanceTo(enemy) <= melee.range) {
            stopAction(body)
            return
        }
        if (enemy?.health > 0 && reload.ready() && (isBodyFree || body === chase)) {
            startAction(reload)
            return
        }
        if (enemy?.health > 0 && lost && (isBodyFree || body === chase)) {
            lost = false
            if (handGrenade.ready(enemy)) {
                startAction(handGrenade, { target: enemy })
                return
            }
        }
        if (enemy?.health > 0 && hostile.enemyVisible && time >= backOffFinished && (isBodyFree || body === chase)) {
            const dist = enemy.position.minus(position).length()
            if (dist < 2 && dist > melee.range && burst.lineOfFire(enemy)) {
                startAction(backOff, { from: enemy.position, distance: 4, motion: "RUN" })
                return
            }
        }
        const fighting = enemy?.health > 0 && hostile.enemyVisible && isBodyFree
        if (fighting && repositionFinished === 0)
            repositionFinished = time + M.random(5, 10)
        const shut = fighting && burst.distanceTo(enemy) <= burst.range && !burst.lineOfFire(enemy)
        if (shut || (fighting && time >= repositionFinished)) {
            repositionFinished = time + M.random(5, 10)
            startAction(reposition, { from: position, distance: M.random(2, 4), motion: "RUN" })
            return
        }
        hostile.decide()
        if (!hostile.enemy)
            patrol()
        idle()
    }

    function idle() {
        if (hostile.enemy || script || waitsForScript || dead || health <= 0 || time < idleFinished)
            return
        idleFinished = time + M.random(10, 30)
        if (spawnflags & gruntSilent || time < world.talkFinished)
            return
        world.talkFinished = time + 2
        Helpers.randomItem([grIdle1Sound, grIdle2Sound, grIdle3Sound]).play()
    }

    function sayGrenade() {
        if (script || dead || health <= 0 || time < world.talkFinished)
            return
        if (spawnflags & gruntSilent && !hostile.enemy)
            return
        world.talkFinished = time + 2
        grenadeSound.play()
    }

    function leadPoint(enemy) {
        const point = hostile.enemySeenAt.plus(enemy.aimPoint().minus(enemy.position))
        if (!hostile.enemyVisible)
            return point
        const flight = point.minus(modelItem.muzzle.scenePosition).length() / launcher.speed
        return point.plus(enemy.velocity.times(flight))
    }

    function dropWeapon() {
        if (Math.floor(modelBody / 4) === 2)
            return

        const muzzle = modelItem.muzzle.scenePosition
        modelBody = modelBody % 4 + 8
        Qt.callLater(() => {
            const torn = !modelItem.visible
            const flight = () => torn ? Qt.vector3d(M.crandom(), 2 + Math.random(), M.crandom()) : Qt.vector3d(0, 0, 0)
            const gun = shotgun ? shotgunItem : mp5Item
            gun.createObject(world, { position: muzzle, velocity: flight() })
            if (weapons & weaponLauncher)
                grenadesItem.createObject(world, { position: muzzle.plus(Qt.vector3d(0, 0.16, 0)), velocity: flight() })
        })
    }

    function goTo(params) {
        startAction(moveTo, params)
        return moveTo
    }

    function startRappel(speed) {
        startAction(rappel, { speed }, 3)
    }

    bodyParts: [
        { name: "body", models: ["body_0"] },
        { name: "heads", models: ["heads_0", "heads_1", "heads_2", "heads_3"] },
        { name: "weapons", models: ["weapons_0", "weapons_1", ""] }
    ]

    skins: [
        [{ from: "newarm.png", to: "newarm(dark).png" }, { from: "Handback.png", to: "handback(dark).png" }, { from: "helmet.png", to: "helmet(dark).png" }]
    ]

    sequences: [
        { name: "walk1", index: 0, startFrame: 0, endFrame: 2800, fps: 30, numFrames: 85, linearMovement: Qt.vector3d(112.18592071533203, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "run", index: 1, startFrame: 0, endFrame: 567, fps: 30, numFrames: 18, linearMovement: Qt.vector3d(172.26803588867188, 0, 0), loop: true, activity: 4, actWeight: 1 },
        { name: "victorydance", index: 2, startFrame: 0, endFrame: 571, fps: 21, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), activity: 65, actWeight: 1 },
        { name: "cower", index: 3, startFrame: 0, endFrame: 2143, fps: 28, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 25, actWeight: 1 },
        { name: "smflinch", index: 4, startFrame: 0, endFrame: 600, fps: 20, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 5 },
        { name: "leftlegsmflinch", index: 5, startFrame: 0, endFrame: 727, fps: 22, numFrames: 17, linearMovement: Qt.vector3d(0, 0, 0), activity: 75, actWeight: 1 },
        { name: "rightlegsmflinch", index: 6, startFrame: 0, endFrame: 545, fps: 22, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), activity: 76, actWeight: 1 },
        { name: "rightarmflinch", index: 7, startFrame: 0, endFrame: 545, fps: 22, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), activity: 74, actWeight: 1 },
        { name: "leftarmflinch", index: 8, startFrame: 0, endFrame: 545, fps: 22, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), activity: 73, actWeight: 1 },
        { name: "launchgrenade", index: 9, startFrame: 0, endFrame: 1500, fps: 30, numFrames: 46, linearMovement: Qt.vector3d(0, 0, 0), activity: 29, actWeight: 1, events: [{ frame: 16, event: 8, options: "" }] },
        { name: "throwgrenade", index: 10, startFrame: 0, endFrame: 1833, fps: 30, numFrames: 56, linearMovement: Qt.vector3d(0, 0, 0), activity: 29, actWeight: 1, events: [{ frame: 36, event: 7, options: "" }] },
        { name: "idle1", index: 11, startFrame: 0, endFrame: 4000, fps: 30, numFrames: 121, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "idle2", index: 12, startFrame: 0, endFrame: 4000, fps: 10, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "combatidle", index: 13, startFrame: 0, endFrame: 667, fps: 30, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 47, actWeight: 1 },
        { name: "frontkick", index: 14, startFrame: 0, endFrame: 886, fps: 35, numFrames: 32, linearMovement: Qt.vector3d(0, 0, 0), activity: 30, actWeight: 1, events: [{ frame: 14, event: 3, options: "" }, { frame: 14, event: 2010, options: "" }] },
        { name: "crouching_idle", index: 15, startFrame: 0, endFrame: 2000, fps: 30, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "crouching_wait", index: 16, startFrame: 0, endFrame: 200, fps: 30, numFrames: 7, linearMovement: Qt.vector3d(0, 0, 0), activity: 17, actWeight: 0 },
        { name: "crouching_mp5", index: 17, startFrame: 0, endFrame: 600, fps: 20, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 28, actWeight: 1, events: [{ frame: 0, event: 4, options: "" }, { frame: 2, event: 5, options: "" }, { frame: 4, event: 6, options: "" }, { frame: 0, event: 5001, options: "50" }, { frame: 2, event: 5001, options: "50" }, { frame: 4, event: 5001, options: "50" }], blends: [{ startFrame: 601, endFrame: 1201 }], blendType: [8, 0], blendStart: [-45, 0], blendEnd: [45, 0] },
        { name: "standing_mp5", index: 18, startFrame: 0, endFrame: 600, fps: 20, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 0, event: 4, options: "" }, { frame: 2, event: 5, options: "" }, { frame: 4, event: 6, options: "" }, { frame: 0, event: 5001, options: "50" }, { frame: 2, event: 5001, options: "50" }, { frame: 4, event: 5001, options: "50" }], blends: [{ startFrame: 601, endFrame: 1201 }], blendType: [8, 0], blendStart: [-45, 0], blendEnd: [45, 0] },
        { name: "reload_mp5", index: 19, startFrame: 0, endFrame: 1750, fps: 40, numFrames: 71, linearMovement: Qt.vector3d(0, 0, 0), activity: 32, actWeight: 1, events: [{ frame: 47, event: 2, options: "" }] },
        { name: "crouching_shotgun", index: 20, startFrame: 0, endFrame: 600, fps: 20, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 1, events: [{ frame: 0, event: 4, options: "" }, { frame: 0, event: 5001, options: "51" }], blends: [{ startFrame: 601, endFrame: 1201 }], blendType: [8, 0], blendStart: [-45, 0], blendEnd: [45, 0] },
        { name: "standing_shotgun", index: 21, startFrame: 0, endFrame: 600, fps: 20, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 0, event: 4, options: "" }, { frame: 0, event: 5001, options: "51" }], blends: [{ startFrame: 601, endFrame: 1201 }], blendType: [8, 0], blendStart: [-45, 0], blendEnd: [45, 0] },
        { name: "reload_shotgun", index: 22, startFrame: 0, endFrame: 1750, fps: 40, numFrames: 71, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 47, event: 2, options: "" }] },
        { name: "advance_signal", index: 23, startFrame: 0, endFrame: 667, fps: 30, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 21, actWeight: 1, events: [{ frame: 1, event: 10, options: "" }] },
        { name: "flank_signal", index: 24, startFrame: 0, endFrame: 750, fps: 40, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 22, actWeight: 1 },
        { name: "retreat_signal", index: 25, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 23, actWeight: 1 },
        { name: "drop_grenade", index: 26, startFrame: 0, endFrame: 1050, fps: 40, numFrames: 43, linearMovement: Qt.vector3d(0, 0, 0), activity: 60, actWeight: 1, events: [{ frame: 22, event: 9, options: "" }] },
        { name: "limpingwalk", index: 27, startFrame: 0, endFrame: 1400, fps: 30, numFrames: 43, linearMovement: Qt.vector3d(56.780338287353516, 0, 0), loop: true, activity: 48, actWeight: 1 },
        { name: "limpingrun", index: 28, startFrame: 0, endFrame: 567, fps: 30, numFrames: 18, linearMovement: Qt.vector3d(133.614013671875, 0, 0), loop: true, activity: 49, actWeight: 1 },
        { name: "180L", index: 29, startFrame: 0, endFrame: 1000, fps: 12, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), activity: 15, actWeight: 1 },
        { name: "180R", index: 30, startFrame: 0, endFrame: 1000, fps: 12, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), activity: 16, actWeight: 1 },
        { name: "strafeleft", index: 31, startFrame: 0, endFrame: 667, fps: 30, numFrames: 21, linearMovement: Qt.vector3d(-5.245208740234375e-06, 114.53729248046875, 0), loop: true, activity: 11, actWeight: 1 },
        { name: "straferight", index: 32, startFrame: 0, endFrame: 667, fps: 30, numFrames: 21, linearMovement: Qt.vector3d(0.08005762100219727, -117.6976318359375, 0), loop: true, activity: 12, actWeight: 1 },
        { name: "dieback1", index: 33, startFrame: 0, endFrame: 1040, fps: 25, numFrames: 27, linearMovement: Qt.vector3d(0, 0, 0), activity: 37, actWeight: 1, events: [{ frame: 5, event: 11, options: "" }, { frame: 17, event: 2001, options: "" }] },
        { name: "dieforward", index: 34, startFrame: 0, endFrame: 1538, fps: 26, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 38, actWeight: 1, events: [{ frame: 3, event: 11, options: "" }, { frame: 10, event: 2001, options: "" }] },
        { name: "diesimple", index: 35, startFrame: 0, endFrame: 933, fps: 15, numFrames: 15, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 1, events: [{ frame: 3, event: 11, options: "" }, { frame: 10, event: 2001, options: "" }] },
        { name: "diebackwards", index: 36, startFrame: 0, endFrame: 1767, fps: 30, numFrames: 54, linearMovement: Qt.vector3d(0, 0, 0), activity: 37, actWeight: 1, events: [{ frame: 6, event: 11, options: "" }, { frame: 12, event: 2001, options: "" }] },
        { name: "dieheadshot", index: 37, startFrame: 0, endFrame: 2000, fps: 30, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 66, actWeight: 1, events: [{ frame: 1, event: 11, options: "" }, { frame: 20, event: 2001, options: "" }] },
        { name: "diegutshot", index: 38, startFrame: 0, endFrame: 2267, fps: 30, numFrames: 69, linearMovement: Qt.vector3d(0, 0, 0), activity: 68, actWeight: 1, events: [{ frame: 0, event: 11, options: "" }, { frame: 29, event: 2001, options: "" }] },
        { name: "barnacled1", index: 39, startFrame: 0, endFrame: 444, fps: 18, numFrames: 9, linearMovement: Qt.vector3d(0, 0, 0), activity: 40, actWeight: 1 },
        { name: "barnacled2", index: 40, startFrame: 0, endFrame: 1333, fps: 30, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 41, actWeight: 1 },
        { name: "barnacled3", index: 41, startFrame: 0, endFrame: 1944, fps: 18, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), activity: 42, actWeight: 1 },
        { name: "barnacled4", index: 42, startFrame: 0, endFrame: 2333, fps: 15, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 43, actWeight: 1 },
        { name: "dead_on_stomach", index: 43, startFrame: 0, endFrame: 5300, fps: 10, numFrames: 54, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "deadstomach", index: 44, startFrame: 0, endFrame: 5300, fps: 10, numFrames: 54, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "deadside", index: 45, startFrame: 0, endFrame: 100, fps: 10, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "deadsitting", index: 46, startFrame: 0, endFrame: 100, fps: 10, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "repel_jump", index: 47, startFrame: 0, endFrame: 909, fps: 22, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 50, actWeight: 1 },
        { name: "repel_repel", index: 48, startFrame: 0, endFrame: 444, fps: 18, numFrames: 9, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 51, actWeight: 1 },
        { name: "repel_shoot", index: 49, startFrame: 0, endFrame: 444, fps: 18, numFrames: 9, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 5, actWeight: 1, events: [{ frame: 1, event: 4, options: "" }, { frame: 3, event: 5, options: "" }, { frame: 5, event: 6, options: "" }, { frame: 1, event: 5001, options: "" }, { frame: 3, event: 5001, options: "" }, { frame: 5, event: 5001, options: "" }], blends: [{ startFrame: 445, endFrame: 890 }], blendType: [8, 0], blendStart: [-90, 0], blendEnd: [45, 0] },
        { name: "repel_land", index: 50, startFrame: 0, endFrame: 500, fps: 20, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0), activity: 10, actWeight: 1 },
        { name: "repel_die", index: 51, startFrame: 0, endFrame: 1000, fps: 12, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "dragholeidle", index: 52, startFrame: 0, endFrame: 4000, fps: 10, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "draghole", index: 53, startFrame: 0, endFrame: 4000, fps: 10, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }, { frame: 21, event: 1004, options: "debris/bustflesh1.wav" }] },
        { name: "bustwall", index: 54, startFrame: 0, endFrame: 950, fps: 20, numFrames: 20, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }] },
        { name: "hoprail", index: 55, startFrame: 0, endFrame: 1136, fps: 22, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "converse1", index: 56, startFrame: 0, endFrame: 2857, fps: 14, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "converse2", index: 57, startFrame: 0, endFrame: 2857, fps: 14, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "startleleft", index: 58, startFrame: 0, endFrame: 417, fps: 12, numFrames: 6, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "startleright", index: 59, startFrame: 0, endFrame: 417, fps: 12, numFrames: 6, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "divecover", index: 60, startFrame: 0, endFrame: 1727, fps: 22, numFrames: 39, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "defuse", index: 61, startFrame: 0, endFrame: 4286, fps: 14, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "corner1", index: 62, startFrame: 0, endFrame: 2857, fps: 14, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "corner2", index: 63, startFrame: 0, endFrame: 3000, fps: 10, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "stone_toss", index: 64, startFrame: 0, endFrame: 9000, fps: 15, numFrames: 136, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "cliffdie", index: 65, startFrame: 0, endFrame: 1944, fps: 36, numFrames: 71, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 0, event: 1001, options: "" }, { frame: 0, event: 1000, options: "" }] },
        { name: "diveaside_idle", index: 66, startFrame: 0, endFrame: 667, fps: 30, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "diveaside", index: 67, startFrame: 0, endFrame: 6000, fps: 30, numFrames: 181, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 0, event: 4, options: "" }, { frame: 2, event: 5, options: "" }, { frame: 4, event: 6, options: "" }, { frame: 14, event: 4, options: "" }, { frame: 16, event: 5, options: "" }, { frame: 18, event: 6, options: "" }] },
        { name: "kneeldive_idle", index: 68, startFrame: 0, endFrame: 2000, fps: 30, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "kneeldive", index: 69, startFrame: 0, endFrame: 3333, fps: 30, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 0, event: 4, options: "" }, { frame: 2, event: 5, options: "" }, { frame: 4, event: 6, options: "" }, { frame: 14, event: 4, options: "" }, { frame: 16, event: 5, options: "" }, { frame: 18, event: 6, options: "" }] },
        { name: "WM_button", index: 70, startFrame: 0, endFrame: 1833, fps: 30, numFrames: 56, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "WM_moatjump", index: 71, startFrame: 0, endFrame: 3333, fps: 30, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "bustwindow", index: 72, startFrame: 0, endFrame: 1250, fps: 24, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 5, event: 1003, options: "break" }] },
        { name: "dragleft", index: 73, startFrame: 0, endFrame: 1429, fps: 28, numFrames: 41, linearMovement: Qt.vector3d(49.238990783691406, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "dragright", index: 74, startFrame: 0, endFrame: 1429, fps: 28, numFrames: 41, linearMovement: Qt.vector3d(49.238990783691406, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "trackwave", index: 75, startFrame: 0, endFrame: 1250, fps: 24, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "trackdive", index: 76, startFrame: 0, endFrame: 1357, fps: 28, numFrames: 39, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 38, event: 1003, options: "switch" }] },
        { name: "flyback", index: 77, startFrame: 0, endFrame: 1160, fps: 25, numFrames: 30, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 29, event: 1003, options: "zap" }, { frame: 24, event: 1008, options: "weapons/electro4.wav" }] },
        { name: "impaled", index: 78, startFrame: 0, endFrame: 4000, fps: 10, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 1, event: 1000, options: "" }] },
        { name: "jumptracks", index: 79, startFrame: 0, endFrame: 1167, fps: 30, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "pipetoss", index: 80, startFrame: 0, endFrame: 1833, fps: 30, numFrames: 56, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "plunger", index: 81, startFrame: 0, endFrame: 1727, fps: 22, numFrames: 39, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]
}
