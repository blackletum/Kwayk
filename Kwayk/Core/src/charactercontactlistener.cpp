// SPDX-License-Identifier: GPL-3.0-or-later

#include "charactercontactlistener.h"

void CharacterContactListener::onAdjustBodyVelocity(int bodyID2, QVector3D &linearVelocity, QVector3D &angularVelocity)
{
    Q_UNUSED(bodyID2)
    Q_UNUSED(linearVelocity)
    Q_UNUSED(angularVelocity)
}

bool CharacterContactListener::onContactValidate(const Contact &contact)
{
    return !rejects(contact.bodyID2);
}

void CharacterContactListener::onContactAdded(const Contact &contact, CharacterContactSettings &settings)
{
    Q_UNUSED(settings)

    // a sensor knows itself who is inside
    if (contact.isSensor)
        return;

    registerContact(contact);
}

void CharacterContactListener::onContactSolve(const Contact &contact, const QVector3D &contactVelocity, const QVector3D &characterVelocity, QVector3D &newCharacterVelocity, bool isSlopeToSteep)
{
    Q_UNUSED(contact)
    Q_UNUSED(contactVelocity)
    Q_UNUSED(characterVelocity)
    Q_UNUSED(newCharacterVelocity)
    Q_UNUSED(isSlopeToSteep)
}

bool CharacterContactListener::onCharacterContactValidate(const Contact &contact)
{
    return !rejects(contact.bodyID2);
}

void CharacterContactListener::onCharacterContactAdded(const Contact &contact, CharacterContactSettings &settings)
{
    settings.canPushCharacter = false;
    settings.canReceiveImpulses = false;

    registerContact(contact);
}

void CharacterContactListener::onCharacterContactSolve(const Contact &contact, const QVector3D &contactVelocity, const QVector3D &characterVelocity, QVector3D &newCharacterVelocity)
{
    Q_UNUSED(contact)
    Q_UNUSED(contactVelocity)
    Q_UNUSED(characterVelocity)
    Q_UNUSED(newCharacterVelocity)
}

void CharacterContactListener::addRejectedBodies(const QList<int> &bodyIDs)
{
    for (const int bodyID : bodyIDs)
        m_rejectedBodies.insert(bodyID);
}

void CharacterContactListener::removeRejectedBodies(const QList<int> &bodyIDs)
{
    for (const int bodyID : bodyIDs)
        m_rejectedBodies.remove(bodyID);
}

QList<QObject *> CharacterContactListener::passes() const
{
    QList<QObject *> bodies;
    for (const auto &body : m_passes) {
        if (body)
            bodies.append(body);
    }
    return bodies;
}

void CharacterContactListener::setPasses(const QList<QObject *> &passes)
{
    m_passes.clear();
    for (QObject *body : passes)
        m_passes.append(body);
    emit passesChanged();
}

// known by id only once Jolt has made it
bool CharacterContactListener::rejects(quint32 bodyID) const
{
    if (m_rejectedBodies.contains(int(bodyID)))
        return true;
    for (const auto &body : m_passes) {
        if (body && body->property("bodyID").toUInt() == bodyID)
            return true;
    }
    return false;
}
