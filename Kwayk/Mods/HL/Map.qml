// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL

import "js/contents.js" as Contents

World {
    readonly property alias sky: sky
    readonly property alias decals: marks
    readonly property alias particles: particleSystem
    readonly property alias materialSounds: materialSounds
    readonly property alias humanAgent: humanAgent
    readonly property alias headcrabAgent: headcrabAgent
    readonly property alias cockroachAgent: cockroachAgent
    readonly property alias gargantuaAgent: gargantuaAgent
    readonly property alias airNodes: airNodes

    property real talkFinished: 0
    property var food: []
    property var noises: []
    property var monsters: []
    property string skyname: "desert"
    property string chaptertitle: ""
    property bool gametitle: false
    property bool startdark: false
    property int sounds: 0

    signal danger(var source, vector3d position, real radius)
    signal shot(vector3d start, vector3d end, var shooter)
    signal enemySpotted(var source, vector3d position, real radius)

    inWater: point => Contents.pointContents(point).inWater

    Sky {
        id: sky
        name: skyname
    }

    Marks { id: marks }

    Particles { id: particleSystem }

    MaterialSounds { id: materialSounds }

    AirNodes { id: airNodes }

    Probe { targets: monsters }

    NavigationAgentSize {
        id: humanAgent
        diameter: 0.48
        height: 0.72
    }

    NavigationAgentSize {
        id: headcrabAgent
        diameter: 0.24
        height: 0.24
    }

    NavigationAgentSize {
        id: cockroachAgent
        diameter: 0.02
        height: 0.02
    }

    NavigationAgentSize {
        id: gargantuaAgent
        diameter: 0.64
        height: 2
    }

    Binding {
        target: navigationSystem
        property: "cellSize"
        value: 0.08
    }

    Binding {
        target: navigationSystem
        property: "cellHeight"
        value: 0.02
    }

    Binding {
        target: navigationSystem
        property: "agentMaxClimb"
        value: 0.18
    }

    Binding {
        target: navigationSystem
        property: "agentMaxSlope"
        value: 45
    }

    onPhysics: {
        food = food.filter(item => time < item.smellFinished)
        noises = noises.filter(item => time < item.noiseFinished)
    }

    function addFood(source, point) {
        const floor = physicsSystem.castRay(point, Qt.vector3d(0, -1, 0), Layers.World, [])
        const position = floor.fraction < 1 ? floor.position : point
        food.push({ source, position, smellFinished: time + 30 })
    }

    function addNoise(position, loudness, duration, combat = false) {
        noises.push({ position: position.times(1), loudness, noiseFinished: time + duration, combat })
        wakeMonsters(position, loudness * 2)
    }

    function wakeMonsters(position, radius) {
        for (const ent of monsters) {
            const dist = ent.position.minus(position).length()
            if (ent.asleep && dist < radius)
                ent.wake()
        }
    }

    function setMaterials(node) {
        for (const child of node.children) {
            if (!(child instanceof Body)) {
                setMaterials(child)
                continue
            }

            const model = child.children.find(next => next instanceof Model)
            if (!model)
                continue

            const materials = Materials.physicsMaterials(model.materials)
            if (child.shape instanceof MeshShape)
                child.shape.materials = materials
            else if (child.shape)
                child.shape.material = materials[0] ?? null
        }
    }

    Component.onCompleted: {
        navigationSystem.agentSizes.push(humanAgent)
        navigationSystem.agentSizes.push(headcrabAgent)
        navigationSystem.agentSizes.push(cockroachAgent)
        navigationSystem.agentSizes.push(gargantuaAgent)
        setMaterials(world)
    }
}
