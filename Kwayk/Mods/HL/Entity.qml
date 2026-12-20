// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core

Node {
    id: root

    readonly property int capPress: 8
    readonly property int capHold: 16
    readonly property int capPressRelease: 32
    readonly property int capDirected: 64
    readonly property int capMaster: 128

    readonly property int useOff: 0
    readonly property int useOn: 1
    readonly property int useSet: 2
    readonly property int useToggle: 3

    readonly property int damageNo: 0
    readonly property int damageYes: 1
    readonly property int damageAim: 2

    property vector3d velocity: Qt.vector3d(0, 0, 0)
    property vector3d avelocity: Qt.vector3d(0, 0, 0)
    property vector3d baseVelocity: Qt.vector3d(0, 0, 0)
    property vector3d mins: Qt.vector3d(0, 0, 0)
    property vector3d view_ofs: Qt.vector3d(0, 0, 0)
    property vector3d maxs: Qt.vector3d(0, 0, 0)
    readonly property vector3d size: maxs.minus(mins)
    readonly property vector3d absmin: position.plus(mins)
    readonly property vector3d absmax: position.plus(maxs)
    readonly property vector3d center: maxs.plus(mins).times(0.5)
    property var aimOffset: undefined
    property bool probed: false

    property vector3d movedir: Qt.vector3d(0, 0, 0)

    property var body: null
    property string classname: ""
    property url componentUrl: ""
    property string footing: "floor"
    property string movetype: ""
    property bool solid: true
    property bool removed: false

    property real gravity: 1
    property real health: 0
    property int takedamage: damageNo
    property var groundEntity: null
    property bool onGround: false
    property int waterlevel: 0
    property int watertype: 0
    property int spawnflags: 0
    property int flags: 0
    property string target: ""
    property string targetname: ""
    property string globalname: ""
    property string killtarget: ""
    property real delay: 0
    property string master: ""
    property var open: null
    property var activator: null
    property var use: null
    property var touch: null
    property var pain: null
    property var die: null
    property int caps: 0
    
    property int rendermode: 0
    property real renderamt: 0
    property color rendercolor: "black"
    property int renderfx: 0
    property real brightness: 1

    readonly property alias th: th

    signal release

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
    }

    onBodyChanged: {
        if (!body)
            return

        if (typeof body.simulationEnabled !== "undefined")
            body.simulationEnabled = Qt.binding(function() { return root.solid })
        body.visible = Qt.binding(function() {
            if (root.rendermode !== RenderMode.Normal && root.renderamt <= 0)
                return false
            return root.visible
        })

        if (typeof body.userData !== "undefined")
            body.userData = this

        bindBrushMaterials()
    }

    function bindBrushMaterials() {
        for (const child of body.children) {
            if (!child.materials)
                continue

            child.materials = Array.from(child.materials, material => copyBrushMaterial(material, child))
            for (const material of child.materials) {
                if (!(material instanceof BrushMaterial))
                    continue
                material.frame = Qt.binding(function() { return th.frame })
                material.renderMode = Qt.binding(function() { return root.rendermode })
                material.alphaFactor = Qt.binding(function() { return root.renderamt / 255 })
                material.color = Qt.binding(function() { return root.rendercolor })
                material.brightness = Qt.binding(function() { return root.brightness })
            }
        }
    }

    function copyBrushMaterial(material, parent) {
        if (!(material instanceof BrushMaterial))
            return material

        return brushMaterialComponent.createObject(parent, {
            objectName: material.objectName,
            frameMaps: material.frameMaps,
            alternateFrameMaps: material.alternateFrameMaps,
            frameDuration: material.frameDuration,
            interpolateFrames: material.interpolateFrames,
            frameCount: material.frameCount,
            alternateFrameCount: material.alternateFrameCount,
            scroll: material.scroll,
            scrollSpeed: material.scrollSpeed,
            textureWidth: material.textureWidth,
            alphaBlend: material.alphaBlend
        })
    }

    function saveState() {
        return {
            removed,
            solid,
            visible,
            targetname,
            target,
            health,
            spawnflags,
            rendermode,
            renderamt,
            rendercolor: Qt.rgba(rendercolor.r, rendercolor.g, rendercolor.b, rendercolor.a),
            renderfx,
            frame: th.frame,
            own: saveOwnState()
        }
    }

    function restoreState(state, shift = Qt.vector3d(0, 0, 0)) {
        if (state.removed) {
            subRemove()
            return
        }
        if (solid !== state.solid)
            solid = state.solid
        if (visible !== state.visible)
            visible = state.visible
        if (targetname !== state.targetname)
            targetname = state.targetname
        if (target !== state.target)
            target = state.target
        if (health !== state.health)
            health = state.health
        if (spawnflags !== state.spawnflags)
            spawnflags = state.spawnflags
        if (rendermode !== state.rendermode)
            rendermode = state.rendermode
        if (renderamt !== state.renderamt)
            renderamt = state.renderamt
        if (!Qt.colorEqual(rendercolor, state.rendercolor))
            rendercolor = state.rendercolor
        if (renderfx !== state.renderfx)
            renderfx = state.renderfx
        if (th.frame !== state.frame)
            th.frame = state.frame
        if (state.own)
            restoreOwnState(state.own, shift)
    }

    function saveOwnState() {
        return null
    }

    function restoreOwnState(state, shift) {
    }

    function copyState() {
        return {
            classname,
            componentUrl: componentUrl.toString(),
            mins: mins.times(1),
            maxs: maxs.times(1),
            standing: false,
            footing,
            state: saveState()
        }
    }

    function saveGlobal() {
        return null
    }

    function restoreGlobal(state, shift) {
    }

    function subRemove() {
        if (removed)
            return

        removed = true
        solid = false
        visible = false
        takedamage = damageNo
        th.nextthink = -1
        release()
    }

    function useTargets(useType = useToggle, value = 0, immediate = false) {
        // check for a delay
        if (!immediate && delay > 0) {
            const caller = activator
            const delayed = delayedUseComponent.createObject(root)
            delayed.think = () => {
                activator = caller
                useTargets(useType, value, true)
                delayed.destroy()
            }
            delayed.nextthink = time + delay
            return
        }

        // kill the killtargets
        if (killtarget) {
            const targets = world.find("targetname", killtarget)
            for (let i = 0; i < targets.length; ++i)
                targets[i].subRemove()
        }

        // fire targets
        if (target)
            useTarget(target, useType, value)
    }

    function useTarget(name, useType = useToggle, value = 0) {
        const targets = world.find("targetname", name)
        for (let i = 0; i < targets.length; ++i) {
            const targ = targets[i]
            if (targ && targ.use)
                targ.use(activator, root, useType, value)
        }
    }

    function masterOpen(activator) {
        if (!master)
            return true

        const targets = world ? world.find("targetname", master) : []
        const lock = targets.length > 0 ? targets[0] : null
        if (!lock || !(lock.caps & capMaster) || typeof lock.open !== "function") {
            console.log("Master was null or not a master!")
            return true
        }

        return lock.open(activator)
    }

    function aimPoint() {
        return position.plus(aimOffset ?? center)
    }

}
