// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

import "js/contents.js" as Contents

Item {
    id: root

    property string mapname: ""
    property string nextmap: ""
    property string startMap: "c0a0"
    property var parms: ({})
    property var entrance: ({ landmark: "", changetarget: "", changedelay: 0 })
    property bool changing: false
    property var globals: ({})
    property int intermission: 0
    property var globalStates: ({})
    property var globalStateMaps: ({})
    property var mapStates: ({})
    property int satchels: 0
    property var mapEntities: []
    property var grabbed: null
    property var nearby: null

    property real v_ipitch_cycle: 1
    property real v_ipitch_level: 0.3
    property real v_iyaw_cycle: 2
    property real v_iyaw_level: 0.3
    property real v_iroll_cycle: 0.5
    property real v_iroll_level: 0.1

    property var cl_backspeed
    property var cl_forwardspeed
    property var cl_maxpitch
    property var cl_minpitch
    property var cl_movespeedkey
    property var cl_sidespeed
    property var cl_upspeed
    property var cl_yawspeed
    property var cl_anglespeedkey
    property var cl_pitchspeed
    property var cl_bob
    property var cl_bobcycle
    property var cl_bobup
    property var cl_rollangle
    property var cl_rollspeed
    property var v_idlescale
    property var m_pitch
    property var m_yaw
    property var sensitivity
    property var sv_accelerate
    property var sv_friction
    property var sv_stopspeed
    property var sv_maxspeed
    property var sv_maxvelocity
    property var edgefriction

    readonly property var musicRecords: [
        null,
        null,
        "Half-Life01",
        "Prospero01",
        "Half-Life12",
        "Half-Life07",
        "Half-Life10",
        "Suspense01",
        "Suspense03",
        "Half-Life09",
        "Half-Life02",
        "Half-Life13",
        "Half-Life04",
        "Half-Life15",
        "Half-Life14",
        "Half-Life16",
        "Suspense02",
        "Half-Life03",
        "Half-Life08",
        "Prospero02",
        "Half-Life05",
        "Prospero04",
        "Half-Life11",
        "Half-Life06",
        "Prospero03",
        "Half-Life17",
        "Prospero05",
        "Suspense05",
        "Suspense07"
    ]

    readonly property var scripts: ({
        "default.cfg": defaultCfg.text
    })

    Cmd {
        id: defaultCfg
        source: Qt.resolvedUrl("Assets/default.cfg")
    }

    Component.onCompleted: {
        registerVariables()

        Music.records = musicRecords.map(record => {
            if (!record)
                return null
            return Qt.resolvedUrl("Assets/media/" + record + ".mp3")
        })
        Music.fadeTime = 2

        vars.val = { name: "r_nearclip", value: 0.04 }
        vars.val = { name: "r_farclip", value: 80 }

        cmds.scripts = scripts
        cmds.functions["map"] = map
        cmds.functions["restart"] = restartCommand
        cmds.functions["impulse"] = impulse
        cmds.functions["god"] = god
        cmds.functions["notarget"] = notarget
        for (let slot = 1; slot <= 10; ++slot)
            cmds.functions["slot" + slot] = weaponMenuCommand
        cmds.functions["invnext"] = weaponMenuCommand
        cmds.functions["invprev"] = weaponMenuCommand
        cmds.functions["lastinv"] = lastinv
        cmds.functions["changelevel"] = changelevelCommand
        cmds.functions["globals"] = globalsCommand
        cmds.functions["setglobal"] = setGlobalCommand

        Qt.callLater(() => {
            cmds.command = "exec default.cfg\n"
            currentState = menuState
        })
    }

    function registerVariables() {
        cl_backspeed = vars.registerVariable("cl_backspeed", 400)
        cl_forwardspeed = vars.registerVariable("cl_forwardspeed", 400)
        cl_maxpitch = vars.registerVariable("cl_maxpitch", 89)
        cl_minpitch = vars.registerVariable("cl_minpitch", -89)
        cl_movespeedkey = vars.registerVariable("cl_movespeedkey", 0.3)
        cl_sidespeed = vars.registerVariable("cl_sidespeed", 400)
        cl_upspeed = vars.registerVariable("cl_upspeed", 320)
        cl_yawspeed = vars.registerVariable("cl_yawspeed", 210)
        cl_anglespeedkey = vars.registerVariable("cl_anglespeedkey", 0.67)
        cl_pitchspeed = vars.registerVariable("cl_pitchspeed", 225)
        cl_bob = vars.registerVariable("cl_bob", 0.01)
        cl_bobcycle = vars.registerVariable("cl_bobcycle", 0.8)
        cl_bobup = vars.registerVariable("cl_bobup", 0.5)
        cl_rollangle = vars.registerVariable("cl_rollangle", 2)
        cl_rollspeed = vars.registerVariable("cl_rollspeed", 200)
        v_idlescale = vars.registerVariable("v_idlescale", 0)
        m_pitch = vars.registerVariable("m_pitch", 0.022)
        m_yaw = vars.registerVariable("m_yaw", 0.022)
        sensitivity = vars.registerVariable("sensitivity", 5)
        sv_accelerate = vars.registerVariable("sv_accelerate", 10)
        sv_friction = vars.registerVariable("sv_friction", 4)
        sv_stopspeed = vars.registerVariable("sv_stopspeed", 100)
        sv_maxspeed = vars.registerVariable("sv_maxspeed", 320)
        sv_maxvelocity = vars.registerVariable("sv_maxvelocity", 2000)
        edgefriction = vars.registerVariable("edgefriction", 2)
    }

    function impulse(argv) {
        if (argv.length < 2) {
            gameConsole.conPrint("impulse <number> : send an impulse number\n")
            return
        }

        if (player)
            player.impulse = parseInt(argv[1])
    }

    function cheatsAllowed() {
        if (vars.sv_cheats.value != 0)
            return true

        gameConsole.conPrint("No cheats allowed, sv_cheats must be enabled\n", "warning")
        return false
    }

    function god(argv) {
        if (!cheatsAllowed())
            return

        if (!player)
            return

        player.godMode = !player.godMode
        if (!player.godMode)
            gameConsole.conPrint("godmode OFF\n")
        else
            gameConsole.conPrint("godmode ON\n")
    }

    function notarget(argv) {
        if (!cheatsAllowed())
            return

        if (!player)
            return

        player.noTarget = !player.noTarget
        if (!player.noTarget)
            gameConsole.conPrint("notarget OFF\n")
        else
            gameConsole.conPrint("notarget ON\n")
    }

    function weaponMenuCommand(argv) {
        ui?.hud.weaponMenu.command(argv[0].toLowerCase())
    }

    function lastinv(argv) {
        if (player)
            player.weaponSelect = player.lastWeapon
    }

    Connections {
        target: worldLoader
        function onStatusChanged() {
            if (worldLoader.status !== Loader3D.Ready)
                return
            root.mapStarted()
            Music.play(world.sounds, true)
            root.changing = false
            root.restoreMap()
            root.restoreGlobals()
            player?.placeByLandmark()
            // the map left is deleted on the next event loop turn
            world.callLater(root.restoreNearby)
            world.callLater(() => player?.restoreDriving())
            root.restoreGrabbed()
            root.countSatchels()
            if (root.entrance.changetarget)
                fireAndDieComponent.createObject(world, {
                    target: root.entrance.changetarget,
                    delay: root.entrance.changedelay,
                    activator: player
                })
        }
    }

    Component {
        id: fireAndDieComponent
        FireAndDie {}
    }

    BoxShape {
        id: fitBox
    }

    Component {
        id: pushableBodyComponent
        PushableBody {}
    }

    Component {
        id: pushableComponent
        Pushable {}
    }

    Component {
        id: fadeComponent
        Fade {}
    }

    function mapStarted() {
        if (world.chaptertitle && !mapStates[mapname])
            ui.hud.messages.show(world.chaptertitle)
        if (changing)
            return
        if (world.startdark)
            fadeComponent.createObject(world, {
                rendercolor: "black",
                renderamt: 255,
                holdtime: 4.5,
                duration: 1.5,
                spawnflags: 1
            }).start()
        if (world.gametitle)
            ui.hud.gameTitle.start()
    }

    function changelevel(name, landmark = "", changetarget = "", changedelay = 0, volume = null) {
        if (changing)
            return
        changing = true

        Qt.callLater(() => {
            player?.setChangeParms(landmark)
            grabbed = saveGrabbed(landmark)
            nearby = saveNearby(landmark, volume)
            const crate = grabbed && !grabbed.globalname ? [player.grabber.ent] : []
            const gone = (nearby?.ents ?? []).concat(crate)
            saveMap(gone)
            saveGlobals(landmark)
            entrance = { landmark, changetarget, changedelay }
            start(name)
        })
    }

    function saveMap(gone = []) {
        mapStates[mapname] = {
            entities: mapEntities.map(ent => ent === player ? null
                                           : gone.includes(ent) ? { removed: true }
                                           : ent.saveState()),
            copies: world.children
                .filter(ent => isCopy(ent) && !ent.removed && !gone.includes(ent))
                .map(ent => ent.copyState()),
            marks: world.decals.saveState()
        }
    }

    function isCopy(ent) {
        if (!(ent instanceof Entity) || mapEntities.includes(ent))
            return false
        if (ent instanceof Pushable)
            return ent.body instanceof PushableBody
        return ent.componentUrl.toString() !== ""
    }

    function createCopy(copy, shift) {
        return copy.classname === "func_pushable" ? createPushable(copy, shift) : createEntity(copy, shift)
    }

    function restoreMap() {
        mapEntities = world.children.filter(child => child instanceof Entity)
        const kept = mapStates[mapname]
        if (!kept)
            return
        const states = kept.entities
        if (states.length !== mapEntities.length) {
            gameConsole.conPrint(`${mapname}: the map has ${mapEntities.length} entities, ${states.length} kept\n`,
                                 "warning")
            return
        }
        for (let i = 0; i < states.length; ++i) {
            if (states[i])
                mapEntities[i].restoreState(states[i])
        }
        for (const copy of kept.copies)
            createCopy(copy, Qt.vector3d(0, 0, 0))
        world.decals.restore(kept.marks, Qt.vector3d(0, 0, 0))
    }

    function saveGrabbed(landmarkName) {
        const ent = player?.grabber.ent
        const landmark = findLandmark(landmarkName)
        if (!ent || !landmark)
            return null

        const crate = {
            copy: ent.copyState(),
            globalname: ent.globalname,
            distance: player.grabber.distance,
            landmarkPosition: landmark.position.times(1)
        }
        return crate
    }

    function restoreGrabbed() {
        const crate = grabbed
        grabbed = null
        const landmark = crate ? findLandmark(entrance.landmark) : null
        if (!landmark || !player)
            return

        let ent = null
        if (crate.globalname)
            ent = world.children.find(e => e instanceof Pushable && e.globalname === crate.globalname && !e.removed)
        if (!ent) {
            for (const saved of globals[crate.globalname] ?? []) {
                if (saved.state)
                    saved.state.removed = true
            }
            ent = createCopy(crate.copy, landmark.position.minus(crate.landmarkPosition))
        }
        player.grabber.take(ent, crate.distance)
    }

    function saveNearby(landmarkName, volume) {
        const landmark = findLandmark(landmarkName)
        if (!landmark || !player)
            return null

        const ents = world.children.filter(ent => isNearby(ent, volume))
        const copies = ents.map(ent => {
            const index = mapEntities.indexOf(ent)
            return { copy: ent.copyState(), index: index >= 0 ? index : null }
        })
        const marks = world.decals.saveState().filter(mark => {
            const distance = mark.org.minus(player.position).length()
            return distance <= 10
        })
        return { ents, copies, marks, map: mapname, landmarkPosition: landmark.position.times(1) }
    }

    function isNearby(ent, volume) {
        if (!(ent instanceof Entity) || ent.removed)
            return false
        if (ent === player.grabber.ent)
            return false
        if (ent.componentUrl.toString() === "")
            return false

        if (volume)
            return volume.holds(ent)

        const distance = ent.position.minus(player.position).length()
        return distance <= 10
    }

    function restoreNearby() {
        const moved = nearby
        nearby = null
        world.callLater(countSatchels)
        const landmark = moved ? findLandmark(entrance.landmark) : null
        if (!landmark)
            return

        const shift = landmark.position.minus(moved.landmarkPosition)
        for (const going of moved.copies) {
            const position = going.copy.state.own.position.plus(shift)
            if (fitsMap(going.copy, position, landmark))
                createEntity(going.copy, shift)
            else
                stayOnMap(moved.map, going)
        }

        const eyes = player.position.plus(player.view_ofs)
        const marks = moved.marks.filter(mark => {
            const org = mark.org.plus(shift)
            return markInSight(org, eyes) || markInSight(org, landmark.position)
        })
        world.decals.restore(marks, shift)
    }

    function markInSight(org, to) {
        const off = to.minus(org).normalized().times(0.02)
        return inSight(org.plus(off), to)
    }

    function fitsMap(copy, position, landmark) {
        const center = position.plus(copy.mins.plus(copy.maxs).times(0.5))
        if (copy.standing && !hasRoom(copy, center))
            return false
        if (!hasFooting(copy, center))
            return false
        return inSight(center, player.position.plus(player.view_ofs)) || inSight(center, landmark.position)
    }

    function hasRoom(copy, center) {
        const size = copy.maxs.minus(copy.mins)
        const step = Math.min(0.18, size.y / 2)
        fitBox.extents = size.minus(Qt.vector3d(0, step, 0))
        const trans = Qt.matrix4x4()
        trans.translate(center.plus(Qt.vector3d(0, step / 2, 0)))
        return physicsSystem.collideShape(fitBox, trans, Qt.vector3d(0, 0, 0), Layers.World, [], 1).length === 0
    }

    function hasFooting(copy, center) {
        if (copy.footing === "air")
            return true
        if (copy.footing === "water")
            return Contents.pointContents(center).inWater

        const depth = (copy.standing ? -copy.mins.y : 0) + 1
        const hit = physicsSystem.castRay(center, Qt.vector3d(0, -depth, 0), Layers.World, [])
        return hit.body && hit.fraction < 1
    }

    function inSight(from, to) {
        const hit = physicsSystem.castRay(from, to.minus(from), Layers.World, [])
        return !(hit.body && hit.fraction < 1)
    }

    function isPlayerSatchel(copy) {
        return copy.classname === "monster_satchel" && copy.state.own?.owner === "player"
    }

    function countSatchels() {
        let count = 0
        for (const map in mapStates) {
            if (map !== mapname)
                count += mapStates[map].copies.filter(isPlayerSatchel).length
        }
        satchels = count
    }

    function detonateSatchels() {
        for (const map in mapStates) {
            if (map !== mapname)
                mapStates[map].copies = mapStates[map].copies.filter(copy => !isPlayerSatchel(copy))
        }
        satchels = 0
    }

    function stayOnMap(map, going) {
        const kept = mapStates[map]
        if (going.index !== null)
            kept.entities[going.index] = going.copy.state
        else
            kept.copies.push(going.copy)
        console.log(`${going.copy.classname} stays on ${map}`)
    }

    function createEntity(copy, shift) {
        const component = world.createComponent(copy.componentUrl)
        if (component.status !== Component.Ready) {
            gameConsole.conPrint(`${copy.classname}: ${component.errorString()}\n`, "warning")
            return null
        }
        const own = copy.state.own
        const ent = component.createObject(world, { position: own.position.plus(shift), eulerRotation: own.angles })
        ent.restoreState(copy.state, shift)
        return ent
    }

    function createPushable(copy, shift) {
        const own = copy.state.own
        const body = pushableBodyComponent.createObject(world, {
            brush: copy.brush,
            position: own.position.plus(shift),
            rotation: own.rotation
        })
        const ent = pushableComponent.createObject(world, { body, mins: copy.mins, maxs: copy.maxs })
        ent.restoreState(Object.assign({}, copy.state, { own: null }))
        return ent
    }

    function entityRef(ent) {
        if (!ent)
            return null
        if (ent === player)
            return "player"
        const index = mapEntities.indexOf(ent)
        return index >= 0 ? { map: mapname, index } : null
    }

    function entityOf(ref) {
        if (ref === "player")
            return player
        if (ref?.map !== mapname)
            return null
        return mapEntities[ref.index] ?? null
    }

    function findLandmark(name) {
        return world.find("targetname", name).find(ent => ent.classname === "info_landmark") ?? null
    }

    function saveGlobals(landmarkName) {
        const landmark = findLandmark(landmarkName)
        const saved = {}
        for (const ent of world.children) {
            if (!ent.globalname)
                continue
            if (!saved[ent.globalname])
                saved[ent.globalname] = []
            const state = ent.saveGlobal()
            saved[ent.globalname].push({
                classname: ent.classname,
                state,
                landmark: landmark ? landmarkName : "",
                landmarkPosition: landmark ? landmark.position.times(1) : null
            })
        }
        Object.assign(globals, saved)
    }

    function restoreGlobals() {
        const restored = {}
        for (const ent of world.children) {
            if (!ent.globalname || !globals[ent.globalname])
                continue
            const index = restored[ent.globalname] ?? 0
            restored[ent.globalname] = index + 1
            const saved = globals[ent.globalname][index]
            if (!saved?.state || saved.classname !== ent.classname)
                continue
            const landmark = saved.landmark ? findLandmark(saved.landmark) : null
            if (!landmark) {
                gameConsole.conPrint(`No info_landmark ${saved.landmark} on ${mapname} for ${ent.globalname}\n`,
                                     "warning")
                continue
            }
            ent.restoreGlobal(saved.state, landmark.position.minus(saved.landmarkPosition))
        }
    }

    function setGlobalState(name, on) {
        globalStates[name] = on ? 1 : 0
        globalStateMaps[name] = mapname
    }

    function globalsCommand(argv) {
        const names = Object.keys(globalStates)
        if (names.length === 0) {
            gameConsole.conPrint("no globals\n")
            return
        }
        for (const name of names) {
            const state = globalStates[name] === 1 ? "on" : "off"
            gameConsole.conPrint(`${name}: ${state} (${globalStateMaps[name]})\n`)
        }
    }

    function setGlobalCommand(argv) {
        if (argv.length < 3 || (argv[2] !== "0" && argv[2] !== "1")) {
            gameConsole.conPrint("setglobal <name> <0|1> : turn a global off or on\n")
            return
        }
        setGlobalState(argv[1], argv[2] === "1")
    }

    function changelevelCommand(argv) {
        if (argv.length < 2) {
            gameConsole.conPrint("changelevel <levelname> : continue game on a new level\n")
            return
        }
        changelevel(argv[1])
    }

    function map(argv) {
        if (argv.length < 2) {
            gameConsole.conPrint(`Current map: ${world?.displayName || mapname}\n`)
            return
        }
        newGame(argv[1])
    }

    function newGame(name) {
        parms = {}
        entrance = { landmark: "", changetarget: "", changedelay: 0 }
        mapStates = {}
        globals = {}
        globalStates = {}
        globalStateMaps = {}
        grabbed = null
        nearby = null
        satchels = 0
        Music.fade()
        start(name)
    }

    function mapUrl(name) {
        const fileName = name[0].toUpperCase() + name.slice(1)
        return Qt.resolvedUrl("Maps/" + fileName + ".qml")
    }

    function start(name) {
        intermission = 0
        mapname = name
        const path = mapUrl(name)

        physicsSystem.running = false
        const load = () => {
            currentState = loadingState
            worldLoader.source = ""
            // the menu background advances the clock
            main.time = 1
            main.frameTime = 0
            worldLoader.source = path
        }

        if (currentState === gameState && view.width && view.height) {
            const grabbed = view.grabToImage(result => {
                ui.transitionShot.show(result.url)
                load()
            })
            if (grabbed)
                return
        }
        Qt.callLater(load)
    }

    function restartCommand() {
        if (!player)
            return
        newGame(mapname)
    }

    function restart() {
        if (!player)
            return
        start(mapname)
    }
}
