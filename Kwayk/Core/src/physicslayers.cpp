// SPDX-License-Identifier: GPL-3.0-or-later

#include "physicslayers.h"

using namespace Layers;

bool ObjectLayerPairFilter::shouldCollide(quint16 obj1, quint16 obj2) const
{
    switch (obj1) {
    case ObjectLayers::Solid:
        return obj2 == ObjectLayers::Actor || obj2 == ObjectLayers::Player || obj2 == ObjectLayers::Clipped
               || obj2 == ObjectLayers::Item || obj2 == ObjectLayers::Toss || obj2 == ObjectLayers::Pushable
               || obj2 == ObjectLayers::Held || obj2 == ObjectLayers::Parts || obj2 == ObjectLayers::Gib
               || obj2 == ObjectLayers::Vehicle;
    case ObjectLayers::NonSolid:
        return false;
    case ObjectLayers::Actor:
        return obj2 == ObjectLayers::Solid || obj2 == ObjectLayers::Actor || obj2 == ObjectLayers::Player
               || obj2 == ObjectLayers::Clipped || obj2 == ObjectLayers::Sensor || obj2 == ObjectLayers::Pushable
               || obj2 == ObjectLayers::Vehicle;
    case ObjectLayers::Player:
        return obj2 == ObjectLayers::Solid || obj2 == ObjectLayers::Actor || obj2 == ObjectLayers::Player
               || obj2 == ObjectLayers::Clipped || obj2 == ObjectLayers::Sensor || obj2 == ObjectLayers::Pushable
               || obj2 == ObjectLayers::Vehicle || obj2 == ObjectLayers::PlayerClip;
    case ObjectLayers::Toss:
        return obj2 == ObjectLayers::Solid || obj2 == ObjectLayers::Dead || obj2 == ObjectLayers::Pushable
               || obj2 == ObjectLayers::Hitbox || obj2 == ObjectLayers::Parts || obj2 == ObjectLayers::Vehicle;
    case ObjectLayers::Item:
        return obj2 == ObjectLayers::Solid;
    case ObjectLayers::Dead:
        return false;
    case ObjectLayers::Sensor:
        return obj2 == ObjectLayers::Actor || obj2 == ObjectLayers::Player || obj2 == ObjectLayers::Clipped
               || obj2 == ObjectLayers::Pushable;
    case ObjectLayers::Pushable:
        return obj2 == ObjectLayers::Solid || obj2 == ObjectLayers::Actor || obj2 == ObjectLayers::Player
               || obj2 == ObjectLayers::Clipped || obj2 == ObjectLayers::Toss || obj2 == ObjectLayers::Pushable
               || obj2 == ObjectLayers::Held || obj2 == ObjectLayers::Parts || obj2 == ObjectLayers::Gib
               || obj2 == ObjectLayers::Vehicle || obj2 == ObjectLayers::Sensor;
    case ObjectLayers::Held:
        return obj2 == ObjectLayers::Solid || obj2 == ObjectLayers::Pushable || obj2 == ObjectLayers::Held;
    case ObjectLayers::Parts:
        return obj2 == ObjectLayers::Solid || obj2 == ObjectLayers::Pushable || obj2 == ObjectLayers::Parts
               || obj2 == ObjectLayers::Toss;
    case ObjectLayers::Hitbox:
        return obj2 == ObjectLayers::Toss;
    case ObjectLayers::Gib:
        return obj2 == ObjectLayers::Solid || obj2 == ObjectLayers::Pushable || obj2 == ObjectLayers::Gib;
    case ObjectLayers::Vehicle:
        return obj2 == ObjectLayers::Solid || obj2 == ObjectLayers::Actor || obj2 == ObjectLayers::Player
               || obj2 == ObjectLayers::Clipped || obj2 == ObjectLayers::Toss || obj2 == ObjectLayers::Pushable;
    case ObjectLayers::Lightmap:
        return false;
    case ObjectLayers::Clip:
        return false;
    case ObjectLayers::Clipped:
        return obj2 == ObjectLayers::Solid || obj2 == ObjectLayers::Actor || obj2 == ObjectLayers::Player
               || obj2 == ObjectLayers::Clipped || obj2 == ObjectLayers::Sensor || obj2 == ObjectLayers::Pushable
               || obj2 == ObjectLayers::Clip || obj2 == ObjectLayers::Vehicle;
    case ObjectLayers::PlayerClip:
        return obj2 == ObjectLayers::Player;
    case ObjectLayers::Normal:
        return obj2 == ObjectLayers::Solid || obj2 == ObjectLayers::Actor || obj2 == ObjectLayers::Player
               || obj2 == ObjectLayers::Clipped || obj2 == ObjectLayers::Dead || obj2 == ObjectLayers::Pushable
               || obj2 == ObjectLayers::Parts || obj2 == ObjectLayers::Vehicle;
    case ObjectLayers::World:
        return obj2 == ObjectLayers::Solid || obj2 == ObjectLayers::Pushable;
    case ObjectLayers::Push:
        return obj2 == ObjectLayers::Actor || obj2 == ObjectLayers::Player || obj2 == ObjectLayers::Clipped
               || obj2 == ObjectLayers::Toss || obj2 == ObjectLayers::Item || obj2 == ObjectLayers::Pushable
               || obj2 == ObjectLayers::Held || obj2 == ObjectLayers::Dead;
    case ObjectLayers::Shot:
        return obj2 == ObjectLayers::Solid || obj2 == ObjectLayers::Pushable
               || obj2 == ObjectLayers::Parts || obj2 == ObjectLayers::Hitbox || obj2 == ObjectLayers::Vehicle;
    case ObjectLayers::Grab:
        return obj2 == ObjectLayers::Solid || obj2 == ObjectLayers::Actor || obj2 == ObjectLayers::Player
               || obj2 == ObjectLayers::Clipped || obj2 == ObjectLayers::Dead || obj2 == ObjectLayers::Pushable
               || obj2 == ObjectLayers::Parts || obj2 == ObjectLayers::Vehicle || obj2 == ObjectLayers::Gib;
    case ObjectLayers::Agent:
        return obj2 == ObjectLayers::Actor || obj2 == ObjectLayers::Player || obj2 == ObjectLayers::Clipped
               || obj2 == ObjectLayers::Vehicle;
    case ObjectLayers::Mark:
        return obj2 == ObjectLayers::Solid;
    case ObjectLayers::Water:
        return obj2 == ObjectLayers::NonSolid;
    default:
        Q_ASSERT(false);
        return false;
    }
}

BroadPhaseLayer::BroadPhaseLayer()
{
    m_objectToBroadPhase[0] = BroadPhaseLayers::BP_Solid;  // Solid
    m_objectToBroadPhase[1] = BroadPhaseLayers::BP_NonSolid; // NonSolid
    m_objectToBroadPhase[2] = BroadPhaseLayers::BP_Moving; // Actor
    m_objectToBroadPhase[3] = BroadPhaseLayers::BP_Moving; // Toss
    m_objectToBroadPhase[4] = BroadPhaseLayers::BP_Moving; // Item
    m_objectToBroadPhase[5] = BroadPhaseLayers::BP_NonMoving; // Dead
    m_objectToBroadPhase[6] = BroadPhaseLayers::BP_Sensor; // Sensor
    m_objectToBroadPhase[7] = BroadPhaseLayers::BP_Moving; // Pushable
    m_objectToBroadPhase[8] = BroadPhaseLayers::BP_Lightmap; // Lightmap
    m_objectToBroadPhase[9] = BroadPhaseLayers::BP_Moving; // Held
    m_objectToBroadPhase[10] = BroadPhaseLayers::BP_Solid; // Clip
    m_objectToBroadPhase[11] = BroadPhaseLayers::BP_Moving; // Clipped
    m_objectToBroadPhase[12] = BroadPhaseLayers::BP_Moving; // Parts
    m_objectToBroadPhase[13] = BroadPhaseLayers::BP_Moving; // Hitbox
    m_objectToBroadPhase[14] = BroadPhaseLayers::BP_Moving; // Gib
    m_objectToBroadPhase[15] = BroadPhaseLayers::BP_Moving; // Vehicle
    m_objectToBroadPhase[16] = BroadPhaseLayers::BP_Solid; // PlayerClip
    m_objectToBroadPhase[17] = BroadPhaseLayers::BP_Moving; // Player
}

unsigned int BroadPhaseLayer::getNumBroadPhaseLayers() const
{
    return 6;
}

quint8 BroadPhaseLayer::getBroadPhaseLayer(quint16 layer) const
{
    Q_ASSERT(layer < sizeof(m_objectToBroadPhase) / sizeof(m_objectToBroadPhase[0]));
    return m_objectToBroadPhase[layer];
}

bool ObjectVsBroadPhaseLayerFilter::shouldCollide(quint16 layer1, quint8 layer2) const
{
    switch (layer1) {
    case ObjectLayers::Solid:
        return layer2 == BroadPhaseLayers::BP_Moving || layer2 == BroadPhaseLayers::BP_NonMoving;
    case ObjectLayers::NonSolid:
        return false;
    case ObjectLayers::Actor:
    case ObjectLayers::Player:
    case ObjectLayers::Clipped:
        return layer2 == BroadPhaseLayers::BP_Solid || layer2 == BroadPhaseLayers::BP_Moving
               || layer2 == BroadPhaseLayers::BP_Sensor;
    case ObjectLayers::Toss:
        return layer2 == BroadPhaseLayers::BP_Solid || layer2 == BroadPhaseLayers::BP_Moving
               || layer2 == BroadPhaseLayers::BP_NonMoving;
    case ObjectLayers::Item:
        return layer2 == BroadPhaseLayers::BP_Solid;
    case ObjectLayers::Dead:
    case ObjectLayers::Hitbox:
        return false;
    case ObjectLayers::Sensor:
    case ObjectLayers::PlayerClip:
        return layer2 == BroadPhaseLayers::BP_Moving;
    case ObjectLayers::Pushable:
        return layer2 == BroadPhaseLayers::BP_Solid || layer2 == BroadPhaseLayers::BP_Moving
               || layer2 == BroadPhaseLayers::BP_Sensor;
    case ObjectLayers::Held:
    case ObjectLayers::Parts:
    case ObjectLayers::Gib:
    case ObjectLayers::Vehicle:
        return layer2 == BroadPhaseLayers::BP_Solid || layer2 == BroadPhaseLayers::BP_Moving;
    case ObjectLayers::Lightmap:
        return layer2 == BroadPhaseLayers::BP_Lightmap;
    case ObjectLayers::Clip:
        return false;
    case ObjectLayers::Normal:
    case ObjectLayers::Shot:
    case ObjectLayers::Grab:
        return layer2 == BroadPhaseLayers::BP_Solid || layer2 == BroadPhaseLayers::BP_Moving
               || layer2 == BroadPhaseLayers::BP_NonMoving;
    case ObjectLayers::World:
        return layer2 == BroadPhaseLayers::BP_Solid || layer2 == BroadPhaseLayers::BP_Moving;
    case ObjectLayers::Push:
        return layer2 == BroadPhaseLayers::BP_Moving || layer2 == BroadPhaseLayers::BP_NonMoving;
    case ObjectLayers::Agent:
        return layer2 == BroadPhaseLayers::BP_Moving;
    case ObjectLayers::Mark:
        return layer2 == BroadPhaseLayers::BP_Solid;
    case ObjectLayers::Water:
        return layer2 == BroadPhaseLayers::BP_NonSolid;
    default:
        Q_ASSERT(false);
        return false;
    }
}
