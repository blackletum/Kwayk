// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Trigger {
    id: root

    property int weapon: 0
    property string ammoType: ""
    property int ammo: 0
    property rect pickupIcon: Qt.rect(0, 0, 0, 0)

    property alias model: itemContent.children

    property var item: null
    property vector3d itemSize: size
    readonly property vector3d itemOffset: Qt.vector3d(center.x, itemSize.y / 2, center.z)

    mins: Qt.vector3d(-0.16, 0, -0.16)
    maxs: Qt.vector3d(0.16, 0.16, 0.16)

    body: trigger
    visible: true

    Component {
        id: itemComponent

        Body {
            shape: BoxShape {
                extents: root.itemSize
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

    function saveOwnState() {
        return itemState()
    }

    function restoreOwnState(state, shift) {
        restoreItem(state, shift)
    }

    function itemState() {
        return {
            position: position.times(1),
            angles: eulerRotation.times(1),
            velocity: item ? item.getLinearVelocity() : Qt.vector3d(0, 0, 0)
        }
    }

    // not in Jolt yet
    function restoreItem(state, shift) {
        velocity = state.velocity
        if (!item)
            return
        item.position = state.position.plus(shift).plus(itemOffset)
        if (!item.bodyID)
            return
        item.setPositionAndRotation(item.position, item.eulerRotation)
        item.setLinearVelocity(state.velocity)
    }

    function removeItem() {
        const item = root.item
        root.item = null
        item?.destroy()
    }

    function pickUp(other) {
        if (pickupIcon.width > 0)
            other.itemPickedUp(pickupIcon)

        activator = other
        subRemove()
        removeItem()
        useTargets()
    }

    function giveAmmo(other, type, count) {
        const owner = other.viewModel.weapons.find(next => next.ammoType === type || next.ammo2Type === type)
        const limit = owner.ammoType === type ? owner.maxAmmo : owner.maxAmmo2
        const given = Math.max(0, Math.min(count, limit - other[type]))
        other[type] += given
        if (given > 0)
            other.ammoPickedUp(type, given)
        return given
    }

    function weaponTouch(other) {
        if (other.classname !== "player")
            return
        if (other.health <= 0)
            return

        const next = other.viewModel.findWeapon(weapon)
        if (other.items & weapon) {
            if (!next.ammoType)
                return
            if (!giveAmmo(other, next.ammoType, ammo))
                return
            other.clipPickup()
        } else {
            const clip = Math.min(ammo, next.clipSize)
            if (next.clipName)
                other[next.clipName] = clip
            if (next.ammoType)
                giveAmmo(other, next.ammoType, ammo - clip)
            other.items |= weapon
            other.weaponPickedUp(weapon)
            other.gunpickup()

            const thrown = (weapon & (Defs.itHandGrenade | Defs.itSatchel | Defs.itTripmine | Defs.itSnark)) !== 0
            const held = other.viewModel.current
            if (!thrown || !held) {
                if (other.changeWeapon(next) && held)
                    other.lastWeapon = held.item
            }
        }

        pickUp(other)
    }

    function ammoTouch(other) {
        if (other.classname !== "player")
            return
        if (other.health <= 0)
            return
        if (!giveAmmo(other, ammoType, ammo))
            return

        other.clipPickup()
        subRemove()
        removeItem()
    }
}
