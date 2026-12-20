// SPDX-License-Identifier: GPL-3.0-or-later

pragma Singleton

import QtQuick
import QtQuick3D
import QtQuick3D.SpatialAudio

import WebSpatialAudio

QtObject {
    id: pool

    readonly property int maxSlots: 128

    property var slots: []

    property bool paused: false

    property real occlusionIntensity: 0

    readonly property bool wasm: Qt.platform.os === "wasm"

    readonly property Component nativeSpatialComponent: Component {
        SpatialSound {
            distanceModel: SpatialSound.ManualAttenuation
            distanceCutoff: 10000
            autoPlay: false
            occlusionIntensity: pool.occlusionIntensity
        }
    }

    readonly property Component webSpatialComponent: Component {
        WebSpatialSound {
            distanceModel: WebSpatialSound.ManualAttenuation
            distanceCutoff: 10000
            autoPlay: false
        }
    }

    readonly property Component nativeAmbientComponent: Component {
        AmbientSound {
            autoPlay: false
        }
    }

    readonly property Component webAmbientComponent: Component {
        WebAmbientSound {
            autoPlay: false
        }
    }

    readonly property Component fadeComponent: Component {
        NumberAnimation {
            property: "volume"
            to: 0
            duration: 40
        }
    }

    readonly property Component spatialComponent: wasm ? webSpatialComponent : nativeSpatialComponent
    readonly property Component ambientComponent: wasm ? webAmbientComponent : nativeAmbientComponent

    onPausedChanged: {
        for (const slot of slots) {
            if (paused && slot.owner) {
                slot.sound.pause();
                slot.paused = true;
            } else if (!paused && slot.paused) {
                slot.paused = false;
                slot.sound.play();
            }
        }
    }

    function createSound(spatial, parentNode) {
        const component = spatial ? spatialComponent : ambientComponent;
        return component.createObject(parentNode);
    }

    function createSlot(spatial, parentNode) {
        const sound = createSound(spatial, parentNode);
        if (!sound)
            return null;

        const slot = { sound, spatial, source: "", owner: null, lastUsed: 0, fading: false, paused: false };
        slot.fade = fadeComponent.createObject(pool, { target: sound });
        slot.fade.finished.connect(() => parkSlot(slot));
        slots.push(slot);
        return slot;
    }

    function stealPriority(slot) {
        if (slot.owner.attenuation <= 0)
            return 0;
        if (!slot.owner.looping)
            return 1;
        return 2;
    }

    function canSteal(slot, attenuation) {
        return slot.owner.attenuation <= 0 || !slot.owner.looping
                || slot.owner.attenuation < attenuation;
    }

    function rankSteal(slot, best) {
        if (!best)
            return slot;

        const priority = stealPriority(slot);
        const bestPriority = stealPriority(best);
        if (priority !== bestPriority)
            return priority < bestPriority ? slot : best;
        if (slot.owner.attenuation !== best.owner.attenuation)
            return slot.owner.attenuation < best.owner.attenuation ? slot : best;
        return slot.lastUsed < best.lastUsed ? slot : best;
    }

    function pickSlot(spatial, source, attenuation) {
        let unused = null;
        let steal = null;

        for (const slot of slots) {
            if (slot.fading)
                continue;

            if (slot.owner === null) {
                if (slot.spatial === spatial && slot.source === source)
                    return slot;
                if (!unused || slot.lastUsed < unused.lastUsed)
                    unused = slot;
                continue;
            }

            if (canSteal(slot, attenuation))
                steal = rankSteal(slot, steal);
        }

        if (slots.length < maxSlots)
            return null;
        if (unused)
            return unused;
        return steal;
    }

    function preload(source, spatial, parentNode) {
        const record = String(source ?? "");
        if (!record || !parentNode)
            return;
        if (slots.some(slot => slot.spatial === spatial && slot.source === record))
            return;

        let slot = null;
        if (slots.length < maxSlots) {
            slot = createSlot(spatial, parentNode);
        } else {
            for (const candidate of slots) {
                if (candidate.owner !== null || candidate.fading)
                    continue;
                if (!slot || candidate.lastUsed < slot.lastUsed)
                    slot = candidate;
            }
            if (!slot || !retuneSlot(slot, spatial, record, parentNode))
                return;
        }
        if (!slot)
            return;

        slot.sound.source = record;
        slot.source = record;
        slot.lastUsed = Date.now();
    }

    function parkSlot(slot) {
        const sound = slot.sound;

        sound.stop();
        sound.loops = 1;

        sound.volume = 1.0;
        if (slot.spatial) {
            sound.manualAttenuation = 0;
            sound.position = Qt.vector3d(0, 0, 0);
        }

        slot.owner = null;
        slot.fading = false;
        slot.paused = false;
        slot.lastUsed = Date.now();
    }

    function fadeSlot(slot) {
        const sound = slot.sound;

        sound.loops = 1;
        sound.volume = sound.volume;
        if (slot.spatial) {
            sound.manualAttenuation = sound.manualAttenuation;
            sound.position = sound.position;
        }

        slot.owner = null;
        slot.fading = true;
        slot.fade.restart();
    }

    function revokeSlot(slot) {
        const owner = slot.owner;
        if (!owner)
            return;

        parkSlot(slot);
        if (typeof owner.slotRevoked === "function")
            owner.slotRevoked();
    }

    function retuneSlot(slot, spatial, source, parentNode) {
        if (slot.spatial === spatial && slot.source === source)
            return true;

        slot.sound.stop();
        slot.sound.destroy();
        slot.sound = createSound(spatial, parentNode);
        slot.spatial = spatial;
        slot.source = "";

        if (!slot.sound) {
            slot.fade.destroy();
            slots.splice(slots.indexOf(slot), 1);
            return false;
        }

        slot.fade.target = slot.sound;

        return true;
    }

    function configureSlot(slot, owner) {
        const sound = slot.sound;

        if (slot.source !== owner.source) {
            sound.source = owner.source;
            slot.source = owner.source;
        }

        sound.loops = Qt.binding(() => owner.loops);
        sound.volume = Qt.binding(() => owner.volume);

        if (slot.spatial) {
            sound.manualAttenuation = Qt.binding(() => owner.attenuation);
            // Entities live in meters, spatial audio works in centimeters.
            sound.position = Qt.binding(() => owner.ent ? owner.ent.position.plus(owner.offset).times(100)
                                                        : Qt.vector3d(0, 0, 0));
        }

        slot.owner = owner;
        slot.lastUsed = Date.now();
    }

    function acquire(owner, parentNode) {
        if (!owner || !parentNode || !owner.source || owner.attenuation <= 0)
            return null;

        const spatial = owner.spatial;

        let slot = pickSlot(spatial, owner.source, owner.attenuation);
        if (slot) {
            revokeSlot(slot);
            if (!retuneSlot(slot, spatial, owner.source, parentNode))
                return null;
        } else {
            if (slots.length >= maxSlots)
                return null;

            slot = createSlot(spatial, parentNode);
            if (!slot)
                return null;
        }

        if (owner.channel !== 0) {
            for (const used of slots) {
                const other = used.owner;
                if (other && other !== owner && other.ent === owner.ent && other.channel === owner.channel) {
                    fadeSlot(used);
                    other.slotRevoked();
                    other.stop();
                }
            }
        }

        slot.sound.stop();
        configureSlot(slot, owner);
        slot.sound.play();

        return slot;
    }

    function release(slot, owner) {
        if (slot && slot.owner === owner)
            parkSlot(slot);
    }
}
