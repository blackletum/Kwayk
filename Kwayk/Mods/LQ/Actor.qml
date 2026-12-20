// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.LQ

import "qrc:/Kwayk/Core/js/math.js" as M

Entity {
    id: root

    property bool inWater: false

    property vector3d view_ofs: Qt.vector3d(0, 0, 0)
    property vector3d angles: Qt.vector3d(0, 0, 0)
    property bool monster: false
    property real pausetime: 0
    property real super_damage_finished: 0
    property real pain_finished: 0
    property vector3d groundVelocity: Qt.vector3d(0, 0, 0)
    property real mass: 80

    property int weapon: 0
    property int currentammo: 0
    property int ammo_shells: 0
    property int ammo_nails: 0
    property int ammo_rockets: 0
    property int ammo_cells: 0

    property var deadBody: null
    property var hitbox: null

    property alias modelComponent: modelLoader.sourceComponent
    property alias modelVisible: modelLoader.visible
    property Component headComponent: null

    readonly property alias modelItem: modelLoader.item

    readonly property alias weapons: weapons
    readonly property alias updateSettings: updateSettings
    readonly property alias shape: shape

    readonly property alias characterContactListener: characterContactListener

    Component {
        id: backpackComponent
        Backpack {}
    }

    property int objectLayer: solid ? Layers.Actor : Layers.Item

    // Jolt keeps the character this far from everything
    readonly property real characterPadding: 0.02

    movetype: "walk"

    Component.onCompleted: {
        const props = {
            position,
            eulerRotation,
            innerBodyShapeLayer: objectLayer,
            supportingVolume: Qt.vector4d(0, 1, 0, -root.size.x / 2)
        }
        props.mass = mass
        body = characterComponent.createObject(world, props)
        hitbox = hitboxComponent.createObject(world);
    }

    Component.onDestruction: hitbox?.destroy();

    Connections {
        target: world
        enabled: !root.removed
        function onPhysics() {
            if (effects & Defs.efBrightfield)
                particles.entityParticles(position.plus(center));

            if (effects & Defs.efDimlight) {
                if (items & Defs.itQuad)
                    quadLight.update();
                if (items & Defs.itInvulnerability)
                    invulnerabilityLight.update();
            }

            if (effects & Defs.efMuzzleflash)
                muzzleflashLight.update();

            effects = effects - (effects & Defs.efMuzzleflash);
        }
    }

    Connections {
        target: body
        enabled: root.visible
        function onCharacterContact(body, position, normal) {
            const ent = body.userData ?? null;
            if (touch !== null && ent !== null)
                touch(ent);
        }
    }

    Connections {
        target: body
        enabled: root.visible && (movetype === "bounce" || movetype === "toss") && !velocity.fuzzyEquals(Qt.vector3d(0, 0, 0))
        function onCharacterContact(contactBody, position, normal) {
            if (onGround) {
                clipVelocity(normal, movetype === "bounce" ? 1.5 : 1.0);
                if (normal.y > 0.7 && (velocity.y < 0.6 || movetype !== "bounce"))
                    velocity = Qt.vector3d(0, 0, 0);
                decals.spawnBloodDecal(position, normal);
            }
        }
    }

    Weapons { id: weapons; ent: root }

    ExtendedUpdateSettings {
        id: updateSettings;
        walkStairsStepUp: Qt.vector3d(0, 0.12, 0)
        stickToFloorStepDown: Qt.vector3d(0, -0.05, 0)
        walkStairsMinStepForward: 0.04
        walkStairsStepForwardTest: 0.20
        walkStairsCosAngleForwardContact: Math.cos(80 * Math.PI / 180)
    }

    RotatedTranslatedShape {
        id: shape
        shape: CapsuleShape {
            height: Math.max(0, root.size.y - root.size.x)
            diameter: root.size.x - 2 * root.characterPadding
        }
        y: root.size.y / 2
    }

    CharacterContactListener {
        id: characterContactListener
    }

    Component {
        id: characterComponent

        CharacterVirtual {
            userData: root
            characterContactListener: root.characterContactListener
            shape: root.shape
            innerBodyShape: solid ? root.shape : null
            characterPadding: root.characterPadding
            predictiveContactDistance: 0.1
            penetrationRecoverySpeed: 1
        }
    }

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

    Loader3D { id: modelLoader }

    Component {
        id: gibComponent

        Gib {
            id: gib
            property string name: ""
            Alias {
                mdl.source: Qt.resolvedUrl("Assets/progs/" + gib.name + ".mdl")
                skin.source: Qt.resolvedUrl("Assets/progs/skins/" + gib.name + ".png")
                active: false
                alpha: gib.alpha
            }
        }
    }

    Component {
        id: deadBodyComponent

        Body {
            shape: CapsuleShape {
                height: root.size.y - root.size.x
                diameter: root.size.x
            }

            objectLayer: Layers.Dead
            motionType: Body.Static
            userData: root

            eulerRotation.x: -90
            position.y: root.mins.y
        }
    }

    Dlight {
        id: quadLight
        y: 0.16
        color: Qt.rgba(0.2, 0.4, 1.0, 1.0)
    }

    Dlight {
        id: invulnerabilityLight
        y: 0.16
        color: Qt.rgba(1.0, 1.0, 0.0, 1.0)
    }

    Dlight {
        id: muzzleflashLight
        y: 0.16
        z: -0.18
        color: Qt.rgba(0.6, 0.6, 0.2, 1.0)
        lifetime: 0.1
    }

    FlyTrail {
        target: root
    }

    function teleport(pos) {
        position = pos;
        body.teleport(pos.plus(Qt.vector3d(0, mins.y - 0.02, 0)), objectLayer, [body]);
    }

    function updatePosition() {
        if (!body)
            return

        if (groundEntity) {
            body.updateGroundVelocity()
            groundVelocity = body.getGroundVelocity()
        }

        body.setLinearVelocity(velocity.plus(groundVelocity));
        body.extendedUpdate(frameTime, physicsSystem.gravity, updateSettings, objectLayer, [body]);
        position = body.position.minus(root.center);
        onGround = body.isSupported()
        
        body.updateGroundVelocity();
        if (body.getGroundState() === CharacterVirtual.OnGround
                && !body.isSlopeTooSteep(body.getGroundNormal())) {
            groundVelocity = body.getGroundVelocity();
            const ground = body.getGroundBody();
            groundEntity = ground?.userData ?? null;
            if (movetype === "walk" || movetype === "step")
                velocity.y = 0;
        } else {
            groundVelocity = Qt.vector3d(0, 0, 0);
            groundEntity = null;
        }
    }

    function physicsToss() {
        if (!onGround)
            addGravity();

        updatePosition();
    }

    function clipVelocity(normal, overbounce) {
        var backoff = velocity.dotProduct(normal) * overbounce;
        velocity.x -= normal.x * backoff;
        if (velocity.x > -0.001 && velocity.x < 0.001)
            velocity.x = 0;
        velocity.y -= normal.y * backoff;
        if (velocity.y > -0.001 && velocity.y < 0.001)
            velocity.y = 0;
        velocity.z -= normal.z * backoff;
        if (velocity.z > -0.001 && velocity.z < 0.001)
            velocity.z = 0;
    }

    function addGravity() {
        velocity.y += physicsSystem.gravity.y * frameTime;
    }

    function velocityForDamage(dm) {
        let v = Qt.vector3d(1 * M.crandom(), 2 + 1 * M.crandom(), 1 * M.crandom());

        if (dm > -50)
            v = v.times(0.7);
        else if (dm > -200)
            v = v.times(2);
        else
            v = v.times(10);

        return v;
    }

    function throwGib(gibname, dm) {
        const velocity = velocityForDamage(dm);
        const avelocity = Qt.vector3d(Math.random() * 6, Math.random() * 6, Math.random() * 6);
        const gib = gibComponent.createObject(world, { position: root.position, name: gibname, velocity, avelocity });
        gib.release.connect(() => gib.destroy());
    }

    function throwHead(dm) {
        th.nextthink = -1;
        movetype = "bounce";
        takedamage = damageNo;
        flags = gib;
        deadBody?.destroy();
        solid = false;
        mins = Qt.vector3d(-0.16, 0, -0.16);
        maxs = Qt.vector3d(0.16, 0.56, 0.16);
        body.setShape(1.5 * characterPadding, Layers.Actor, [body]);
        view_ofs = Qt.vector3d(0, 0.8, 0);
        modelComponent = headComponent;
        velocity = velocityForDamage(dm);
        onGround = false
    }

    function becomeDead(dead) {
        deadBody?.destroy();
        deadBody = null;
        if (dead) {
            deadBody = deadBodyComponent.createObject(root);
            takedamage = damageDead;
            solid = false;
            health = 0;
        } else {
            takedamage = damageAim;
            solid = true;
        }
    }

    function dropBackpack() {
        if ((ammo_shells + ammo_nails + ammo_rockets + ammo_cells) === 0)
            return; // nothig in it

        const velocity = Qt.vector3d(-1 + Math.random() * 2, 3, -1 + Math.random() * 2);

        const item = backpackComponent.createObject(world, { position: root.position.minus(Qt.vector3d(0, 0.24, 0)), velocity });
        item.release.connect(() => item.destroy());
        item.items = weapon;

        item.ammo_shells = ammo_shells;
        item.ammo_nails = ammo_nails;
        item.ammo_rockets = ammo_rockets;
        item.ammo_cells = ammo_cells;
    }

    function monster_death_use() {
        movetype = "step";

        if (!target)
            return;

        activator = enemy;
        useTargets();
    }
}
