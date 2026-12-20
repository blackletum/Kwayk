// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core

Node {
    id: root

    readonly property int damageNo: 0
    readonly property int damageYes: 1
    readonly property int damageAim: 2
    readonly property int damageDead: 3

    readonly property int rocket: 1
    readonly property int grenade: 2
    readonly property int gib: 4
    readonly property int tracer: 16
    readonly property int zomgib: 32
    readonly property int tracer2: 64
    readonly property int tracer3: 128

    property vector3d velocity: Qt.vector3d(0, 0, 0)
    property vector3d avelocity: Qt.vector3d(0, 0, 0)
    property vector3d punchangle: Qt.vector3d(0, 0, 0)
    property vector3d mins: Qt.vector3d(0, 0, 0)
    property vector3d maxs: Qt.vector3d(0, 0, 0)
    readonly property vector3d size: maxs.minus(mins)
    readonly property vector3d absmin: position.plus(mins)
    readonly property vector3d absmax: position.plus(maxs)
    readonly property vector3d center: maxs.plus(mins).times(0.5)
    property bool probed: false

    property vector3d movedir: Qt.vector3d(0, 0, 0)

    property var owner: null
    property var body: null
    property string classname: ""
    property string movetype: ""
    property bool solid: true
    property bool removed: false

    property real max_health: 0
    property real health: 0
    property real takedamage: 0
    property var enemy: null
    property var groundEntity: null
    property bool onGround: false
    property int spawnflags: 0
    property int flags: 0
    property string target: ""
    property string targetname: ""
    property string killtarget: ""
    property real armortype: 0
    property real armorvalue: 0
    property string message: ""
    property int sounds: 0
    property real attack_finished: 0
    property real speed: 0
    property real wait: 0
    property real dmg: 0
    property int cnt: 0
    property int items: 0
    property real delay: 0
    property var activator: null
    property var use: null
    property var touch: null
    property int effects: 0
    property int waterlevel: 0
    property int watertype: 0
    property var th_pain: null
    property var th_die: null

    readonly property alias th: th
    readonly property alias talkSound: noise

    signal release

    readonly property int notEasy: 256
    readonly property int notMedium: 512
    readonly property int notHard: 1024

    Think {
        id: th
        running: !removed
    }

    Component {
        id: delayedUseComponent
        Think {}
    }

    Component {
        id: brushMaterialComponent
        BrushMaterial {}
    }

    Component.onCompleted: {
        if (movedir.length() === 0)
            movedir = Qt.vector3d(forward.x, forward.y, forward.z)

        Qt.callLater(() => {
            const skill = game.skill.value
            if ((skill === 0 && (spawnflags & notEasy))
                    || (skill === 1 && (spawnflags & notMedium))
                    || (skill >= 2 && (spawnflags & notHard))) {
                solid = visible = false;
            }
        })
    }

    onBodyChanged: {
        if (!body)
            return;

        if (typeof body.simulationEnabled !== "undefined")
            body.simulationEnabled = Qt.binding(function() { return root.solid; });
        body.visible = Qt.binding(function() { return visible; })

        if (typeof body.userData !== "undefined")
            body.userData = this;

        bindBrushMaterials();
    }

    function bindBrushMaterials() {
        for (const child of body.children) {
            if (!child.materials)
                continue;

            child.materials = Array.from(child.materials, material => copyBrushMaterial(material, child));
            for (const material of child.materials) {
                if (material instanceof BrushMaterial)
                    material.frame = Qt.binding(function() { return th.frame; });
            }
        }
    }

    function copyBrushMaterial(material, parent) {
        if (!(material instanceof BrushMaterial))
            return material;

        return brushMaterialComponent.createObject(parent, {
            objectName: material.objectName,
            frameMaps: material.frameMaps,
            alternateFrameMaps: material.alternateFrameMaps,
            frameCount: material.frameCount,
            alternateFrameCount: material.alternateFrameCount,
            lightmapColorMap: material.lightmapColorMap,
            lightStyleColorMap: material.lightStyleColorMap
        });
    }

    function subRemove() {
        if (removed)
            return;

        removed = true;
        solid = false;
        visible = false;
        takedamage = 0;
        th.nextthink = -1;
        release();
    }

    Sound {
        id: noise
        ent: parent
        attenuationType: attnNorm
        source: Qt.resolvedUrl("Assets/sounds/misc/talk.wav")
    }

    function useTargets(immediate) {
        // check for a delay
        if (!immediate && delay > 0) {
            const caller = activator;
            const delayed = delayedUseComponent.createObject(root);
            delayed.think = () => {
                activator = caller;
                useTargets(true);
                delayed.destroy();
            };
            delayed.nextthink = time + delay;
            return;
        }

        // print the message
        if (activator && activator.classname === "player" && message !== "") {
            ui.centerprint(message);
            noise.play();
        }

        // kill the killtargets
        if (killtarget) {
            const targets = world.find("targetname", killtarget);
            for (let i = 0; i < targets.length; ++i)
                targets[i].subRemove();
        }

        // fire targets
        if (target) {
            const targets = world.find("targetname", target);
            for (let i = 0; i < targets.length; ++i) {
                const targ = targets[i];
                if (targ && targ.use) {
                    targ.use(activator);
                }
            }
        }
    }
}
