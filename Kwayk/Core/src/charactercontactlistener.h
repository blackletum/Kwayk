// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef CHARACTERCONTACTLISTENER
#define CHARACTERCONTACTLISTENER

#include <QObject>
#include <QPointer>
#include <QVector3D>
#include <QSet>

#include <QtQuick3DJoltPhysics/abstractcharactercontactlistener.h>

class CharacterContactListener : public AbstractCharacterContactListener
{
    Q_OBJECT
    Q_PROPERTY(QList<QObject *> passes READ passes WRITE setPasses NOTIFY passesChanged)
    QML_ELEMENT
public:
    CharacterContactListener() = default;

    void onAdjustBodyVelocity(int bodyID2, QVector3D &linearVelocity, QVector3D &angularVelocity) override;
    bool onContactValidate(const Contact &contact) override;
    void onContactAdded(const Contact &contact, CharacterContactSettings &settings) override;
    void onContactSolve(const Contact &contact, const QVector3D &contactVelocity, const QVector3D &characterVelocity, QVector3D &newCharacterVelocity, bool isSlopeToSteep) override;
    bool onCharacterContactValidate(const Contact &contact) override;
    void onCharacterContactAdded(const Contact &contact, CharacterContactSettings &settings) override;
    void onCharacterContactSolve(const Contact &contact, const QVector3D &contactVelocity, const QVector3D &characterVelocity, QVector3D &newCharacterVelocity) override;

    Q_INVOKABLE void addRejectedBodies(const QList<int> &bodyIDs);
    Q_INVOKABLE void removeRejectedBodies(const QList<int> &bodyIDs);

    QList<QObject *> passes() const;
    void setPasses(const QList<QObject *> &passes);

signals:
    void passesChanged();

private:
    bool rejects(quint32 bodyID) const;

    QSet<int> m_rejectedBodies;
    QList<QPointer<QObject>> m_passes;
};

#endif // CHARACTERCONTACTLISTENER
