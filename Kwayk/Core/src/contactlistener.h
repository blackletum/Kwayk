// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef CONTACTLISTENER_H
#define CONTACTLISTENER_H

#include <QtQuick3DJoltPhysics/abstractcontactlistener.h>

#include <QtQml/QQmlEngine>
#include <QHash>
#include <QSet>
#include <QMutex>
#include <QVector3D>

class ContactListener : public AbstractContactListener
{
    Q_OBJECT
    QML_ELEMENT
public:
    ContactListener() = default;

    ValidateResult contactValidate(const BodyContact &bodyContact, const QVector3D &baseOffset, const CollideShapeResult &collisionResult) override;
    void contactAdded(const BodyContact &bodyContact, ContactSettings &settings) override;
    void contactPersisted(const BodyContact &bodyContact, ContactSettings &settings) override;
    void contactRemoved(const BodyContact &bodyContact) override;

    Q_INVOKABLE void addRejectedBodyPairs(int bodyID, const QList<int> &otherBodyIDs);
    Q_INVOKABLE void removeRejectedBodyPairs(int bodyID, const QList<int> &otherBodyIDs);
    Q_INVOKABLE void setBeltVelocity(int bodyID, const QVector3D &velocity);
    Q_INVOKABLE void clearBeltVelocity(int bodyID);

private:
    struct BodyAndCount {
        int bodyID;
        unsigned int count;

        bool operator < (const BodyAndCount &rhs) const { return bodyID < rhs.bodyID; }
    };

    void applyBeltSurface(const BodyContact &bodyContact, ContactSettings &settings);

    QSet<QPair<int, int>> m_rejectedBodyPairs;
    QHash<int, QList<BodyAndCount>> m_bodiesInSensor;
    QHash<int, QVector3D> m_beltVelocity;
    mutable QMutex m_mutex;
};

#endif // CONTACTLISTENER_H
