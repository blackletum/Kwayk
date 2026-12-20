// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core

Item {
    id : root

    property var parms: []
    property string nextmap: ""
    property string mapname: ""
    property string startMap: "start"

    readonly property alias warpEffect: viewEffects.warpEffect
    readonly property alias teleportEffect: viewEffects.teleportEffect
    readonly property alias transitionEffect: viewEffects.transitionEffect

    property var cl_backspeed
    property var cl_bob
    property var cl_bobcycle
    property var cl_bobup
    property var cl_forwardspeed
    property var cl_maxpitch
    property var cl_minpitch
    property var cl_movespeedkey
    property var cl_rollangle
    property var cl_rollspeed
    property var cl_sidespeed
    property var cl_upspeed
    property var cl_yawspeed
    property var cl_anglespeedkey
    property var cl_pitchspeed
    property var crosshair_blue
    property var crosshair_green
    property var crosshair_red
    property var crosshair_style
    property var edgefriction
    property var m_pitch
    property var m_yaw
    property var scr_centertime
    property var scr_printspeed
    property var sensitivity
    property var skill
    property var sv_accelerate
    property var sv_friction
    property var sv_maxspeed
    property var sv_stopspeed
    property var temp1
    property var v_ipitch_cycle
    property var v_ipitch_level
    property var v_iroll_cycle
    property var v_iroll_level
    property var v_iyaw_cycle
    property var v_iyaw_level
    property var v_kickpitch
    property var v_kickroll
    property var v_kicktime
    property var r_teleporteffect
    property var r_transitioneffect

    readonly property var scripts: ({
        "quake.rc": quakeCmd.text,
        "default.cfg": defaultCmd.text,
    })

    Cmd {
        id: quakeCmd
        source: Qt.resolvedUrl("Assets/quake.rc")
    }

    Cmd {
        id: defaultCmd
        source: Qt.resolvedUrl("Assets/default.cfg")
    }

    Mdl { source: Qt.resolvedUrl("Assets/progs/eyes.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/h_player.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/player.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/gib1.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/gib2.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/gib3.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/v_axe.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/v_shot.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/v_nail.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/v_rock.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/v_shot2.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/v_nail2.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/v_rock2.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/bolt.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/bolt2.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/bolt3.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/lavaball.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/missile.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/grenade.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/spike.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/s_spike.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/backpack.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/zom_gib.mdl") }
    Mdl { source: Qt.resolvedUrl("Assets/progs/v_light.mdl") }

    ViewEffects {
        id: viewEffects
    }

    Component.onCompleted: {
        registerVariables();
        viewEffects.updateEffects()

        vars.val = { name: "r_nearclip", value: 0.04 };
        vars.val = { name: "r_farclip", value: 50 };

        cmds.scripts = scripts;
        cmds.functions["map"] = map;
        cmds.functions["restart"] = restart;
        cmds.functions["changelevel"] = changelevel;
        cmds.functions["impulse"] = impulse;
        cmds.functions["god"] = god;
        cmds.functions["notarget"] = notarget;

        Qt.callLater(() => {
            cmds.command = "exec quake.rc\n";
            currentState = menuState;
        });
    }

    function registerVariables() {
        cl_backspeed = vars.registerVariable("cl_backspeed", 400);
        cl_bob = vars.registerVariable("cl_bob", 0.02);
        cl_bobcycle = vars.registerVariable("cl_bobcycle", 0.6);
        cl_bobup = vars.registerVariable("cl_bobup", 0.5);
        cl_forwardspeed = vars.registerVariable("cl_forwardspeed", 400);
        cl_maxpitch = vars.registerVariable("cl_maxpitch", 90);
        cl_minpitch = vars.registerVariable("cl_minpitch", -90);
        cl_movespeedkey = vars.registerVariable("cl_movespeedkey", 2.0);
        cl_rollangle = vars.registerVariable("cl_rollangle", 2.0);
        cl_rollspeed = vars.registerVariable("cl_rollspeed", 200);
        cl_sidespeed = vars.registerVariable("cl_sidespeed", 350);
        cl_upspeed = vars.registerVariable("cl_upspeed", 200);
        cl_yawspeed = vars.registerVariable("cl_yawspeed", 140);
        cl_anglespeedkey = vars.registerVariable("cl_anglespeedkey", 1.5);
        cl_pitchspeed = vars.registerVariable("cl_pitchspeed", 150);
        crosshair_blue = vars.registerVariable("crosshair_blue", 255);
        crosshair_green = vars.registerVariable("crosshair_green", 255);
        crosshair_red = vars.registerVariable("crosshair_red", 255);
        crosshair_style = vars.registerVariable("crosshair_style", "+");
        edgefriction = vars.registerVariable("edgefriction", 2);
        m_pitch = vars.registerVariable("m_pitch", 0.022);
        m_yaw = vars.registerVariable("m_yaw", 0.022);
        scr_centertime = vars.registerVariable("scr_centertime", 5);
        scr_printspeed = vars.registerVariable("scr_printspeed", 8);
        sensitivity = vars.registerVariable("sensitivity", 5);
        skill = vars.registerVariable("skill", 1);
        sv_accelerate = vars.registerVariable("sv_accelerate", 10);
        sv_friction = vars.registerVariable("sv_friction", 4);
        sv_maxspeed = vars.registerVariable("sv_maxspeed", 320);
        sv_stopspeed = vars.registerVariable("sv_stopspeed", 100);
        temp1 = vars.registerVariable("temp1", 0);
        v_ipitch_cycle = vars.registerVariable("v_ipitch_cycle", 1);
        v_ipitch_level = vars.registerVariable("v_ipitch_level", 0.3);
        v_iroll_cycle = vars.registerVariable("v_iroll_cycle", 0.5);
        v_iroll_level = vars.registerVariable("v_iroll_level", 0.1);
        v_iyaw_cycle = vars.registerVariable("v_iyaw_cycle", 2);
        v_iyaw_level = vars.registerVariable("v_iyaw_level", 0.3);
        v_kickpitch = vars.registerVariable("v_kickpitch", 0.6);
        v_kickroll = vars.registerVariable("v_kickroll", 0.6);
        v_kicktime = vars.registerVariable("v_kicktime", 0.5);

        const wasm = Qt.platform.os === "wasm";
        r_teleporteffect = vars.registerVariable("r_teleporteffect", wasm ? 0 : 1);
        r_transitioneffect = vars.registerVariable("r_transitioneffect", wasm ? 0 : 1);
    }

    function map(argv) {
        if (argv.length < 2) {
            gameConsole.conPrint(`Current map: ${world?.displayName || mapname}\n`)
            return;
        }

        setNewParms();
        start(argv[1]);
    }

    Connections {
        target: worldLoader
        function onStatusChanged() {
            if (worldLoader.status === Loader3D.Ready)
                transitionEffect.start()
        }
    }

    function start(name) {
        let currentSkill = Math.floor(skill.value + 0.5);
        currentSkill = Math.max(0, Math.min(currentSkill, 3));

        vars.val = { name: "skill", value: currentSkill };

        currentState = loadingState;

        mapname = name;
        const fileName = name[0].toUpperCase() + name.slice(1);
        const path = Qt.resolvedUrl("Maps/" + fileName + ".qml");

        physicsSystem.running = false;

        if (r_transitioneffect?.value !== 0 && view.width && view.height) {
            const grabbed = view.grabToImage(result => {
                if (transitionEffect)
                    transitionEffect.source = result.url;
                worldLoader.source = "";
                worldLoader.source = path;
            });
            if (grabbed)
                return;
        }

        Qt.callLater(() => {
            worldLoader.source = "";
            worldLoader.source = path;
        });
    }

    function restart() {
        if (!player)
            return;

        start(mapname);
    }

    function changelevel(argv) {
        if (argv.length < 2) {
            gameConsole.conPrint("changelevel <levelname> : continue game on a new level\n");
            return;
        }

        if (player)
            player.setChangeParms();

        start(argv[1]);
    }

    function impulse(argv) {
        if (argv.length < 2) {
            gameConsole.conPrint("impulse <number> : send an impulse number\n");
            return;
        }

        if (player)
            player.impulse = parseInt(argv[1]);
    }

    function cheatsAllowed() {
        if (vars.sv_cheats.value != 0)
            return true;

        gameConsole.conPrint("No cheats allowed, sv_cheats must be enabled\n", "warning");
        return false;
    }

    function god(argv) {
        if (!cheatsAllowed())
            return;

        if (!player)
            return;

        player.godMode = !player.godMode;
        if (!player.godMode)
            gameConsole.conPrint("godmode OFF\n");
        else
            gameConsole.conPrint("godmode ON\n");
    }

    function notarget(argv) {
        if (!cheatsAllowed())
            return;

        if (!player)
            return;

        player.noTarget = !player.noTarget;
        if (!player.noTarget)
            gameConsole.conPrint("notarget OFF\n");
        else
            gameConsole.conPrint("notarget ON\n");
    }

    function setNewParms() {
        parms[0] = Defs.itShotgun | Defs.itAxe;
        parms[1] = 100;
        parms[2] = 0;
        parms[3] = 25;
        parms[4] = 0
        parms[5] = 0;
        parms[6] = 0;
        parms[7] = 1;
        parms[8] = 0;
    }

    function stuffcmd(cmd) {
        cmds.command = cmd;
    }
}
