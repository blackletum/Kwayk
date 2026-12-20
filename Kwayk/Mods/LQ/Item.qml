// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Mods.LQ
import Kwayk.Core

Trigger {
    id: root

    readonly property int weaponBig2: 1

    property int weapon: 0
    property int aflag: 0
    property string netname: ""

    property alias model: itemContent.children

    property var item: null
    readonly property alias noise: noise
    readonly property real itemHeight: 0.16
    readonly property vector3d itemOffset: Qt.vector3d(center.x, itemHeight / 2, center.z)

    body: trigger
    visible: true

    Component {
        id: itemComponent

        Body {
            shape: BoxShape {
                extents: Qt.vector3d(root.size.x, root.itemHeight, root.size.z)
            }

            objectLayer: Layers.Item
            motionQuality: Body.LinearCast
            motionType: Body.Dynamic
            allowedDOFs: Body.TranslationX | Body.TranslationY | Body.TranslationZ
            allowSleeping: false
            restitution: 0
            friction: 1
        }
    }

    Node {
        id: itemContent
        position.y: 0.02
    }

    Body {
        id: trigger

        shape: BoxShape {
            extents: root.size
        }

        position: root.center

        isSensor: true
        objectLayer: Layers.Sensor
        motionType: Body.Static
    }

    Component.onCompleted: {
        item = itemComponent.createObject(world, {
            position: root.position.plus(itemOffset),
            eulerRotation: root.eulerRotation
        })
        position = Qt.binding(function() {
            return item ? item.position.minus(itemOffset) : root.position
        })
        eulerRotation = Qt.binding(function() {
            return item ? item.eulerRotation : root.eulerRotation
        })
        if (item.bodyID) {
            item.setLinearVelocity(velocity)
            item.setAngularVelocity(avelocity)
        } else {
            item.bodyIDChanged.connect(() => {
                item.setLinearVelocity(velocity)
                item.setAngularVelocity(avelocity)
            })
        }
    }

    Component.onDestruction: removeItem()

    function removeItem() {
        const item = root.item
        root.item = null
        item?.destroy()
    }

    Sound {
        id: noise
        ent: parent
        attenuationType: attnNorm
    }

    function bound_other_ammo(other) {
        if (other.ammo_shells > 100)
            other.ammo_shells = 100;
        if (other.ammo_nails > 200)
            other.ammo_nails = 200;
        if (other.ammo_rockets > 100)
            other.ammo_rockets = 100;
        if (other.ammo_cells > 100)
            other.ammo_cells = 100;
    }

    function weapon_touch(other) {
        if (other.classname !== "player")
            return;
        if (other.health <= 0)
            return;

        const best = other.bestWeapon();
        let hadammo;
        let new_;
        if (classname === "weapon_nailgun") {
            hadammo = other.ammo_nails;
            new_ = Defs.itNailgun;
            other.ammo_nails += 30;
        } else if (classname === "weapon_supernailgun") {
            hadammo = other.ammo_rockets;
            new_ = Defs.itSuperNailgun;
            other.ammo_nails += 30;
        } else if (classname === "weapon_supershotgun") {
            hadammo = other.ammo_rockets;
            new_ = Defs.itSuperShotgun;
            other.ammo_shells += 5;
        } else if (classname === "weapon_rocketlauncher") {
            hadammo = other.ammo_rockets;
            new_ = Defs.itRocketLauncher;
            other.ammo_rockets += 5;
        } else if (classname === "weapon_grenadelauncher") {
            hadammo = other.ammor_rockets;
            new_ = Defs.itGrenadeLauncher;
            other.ammo_rockets += 5;
        } else if (classname === "weapon_lightning") {
            hadammo = other.ammor_rockets;
            new_ = Defs.itLightning;
            other.ammo_cells += 15;
        } else {
            console.log("weapon_touch: unknown classname");
        }

        gameConsole.conPrint(`You got the ${netname}\n`);
        noise.play();
        game.stuffcmd("bf\n");

        bound_other_ammo(other);

        other.items |= new_;
        other.weapon = new_;
        other.setCurrentAmmo();

        activator = other;
        subRemove();
        removeItem();
        useTargets();
    }

    function ammo_touch(other) {
        if (other.classname !== "player")
            return;
        if (other.health <= 0)
            return;

        const best = other.bestWeapon();
        // shotgun
        if (weapon === 1) {
            if (other.ammo_shells >= 100)
                return;
            other.ammo_shells += aflag;
        }
        // spikes
        else if (weapon === 2) {
            if (other.ammo_nails >= 200)
                return;
            other.ammo_nails += aflag;
        }
        // rockets
        else if (weapon === 3) {
            if (other.ammo_rockets >= 100)
                return;
            other.ammo_rockets += aflag;
        }
        // cells
        else if (weapon === 4) {
            if (other.ammo_cells >= 100)
                return;
            other.ammo_cells += aflag;
        }

        bound_other_ammo(other);

        gameConsole.conPrint(`You got the ${netname}\n`);
        noise.play();
        game.stuffcmd("bf\n");

        if (other.weapon === best)
            other.weapon = other.bestWeapon();

        other.setCurrentAmmo();

        activator = other;
        subRemove();
        removeItem();
        useTargets();
    }

    function powerup_touch(other) {
        if (other.classname !== "player")
            return;
        if (other.health <= 0)
            return;

        gameConsole.conPrint(`You got the ${netname}\n`);
        noise.play();
        game.stuffcmd("bf\n");
        other.items |= items;

        if (classname === "item_artifact_envirosuit") {
            other.rad_time = 1;
            other.radsuit_finished = time + 30;
        } else if (classname === "item_artifact_invulnerability") {
            other.invincible_time = 1;
            other.invincible_finished = time + 30;
        } else if (classname == "item_artifact_invisibility") {
            other.invisible_time = 1;
            other.invisible_finished = time + 30;
        } else if (classname === "item_artifact_super_damage") {
            other.super_time = 1;
            other.super_damage_finished = time + 30;
        }

        activator = other;
        subRemove();
        removeItem();
        useTargets();
    }

    function key_touch(other) {
        if (other.classname !== "player")
            return;
        if (other.health <= 0)
            return;
        if (other.items & items)
            return;

        gameConsole.conPrint(`You got the ${netname}\n`);
        noise.play();
        game.stuffcmd("bf\n");
        other.items |= items;

        activator = other;
        subRemove();
        removeItem();
        useTargets();
    }

    function key_setsounds() {
        switch (world.worldtype) {
        case 0:
            noise.source = Qt.resolvedUrl("Assets/sounds/misc/medkey.wav");
            break;
        case 1:
            noise.source = Qt.resolvedUrl("Assets/sounds/misc/runekey.wav");
            break;
        case 2:
            noise.source = Qt.resolvedUrl("Assets/sounds/misc/basekey.wav");
            break;
        }
    }
}
