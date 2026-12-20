// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef BEAMFOLLOWGEOMETRY_H
#define BEAMFOLLOWGEOMETRY_H

#include <QQuick3DGeometry>
#include <QVector2D>
#include <QVector3D>

class BeamFollowGeometry : public QQuick3DGeometry
{
    Q_OBJECT
    Q_PROPERTY(int vertexCount READ vertexCount NOTIFY vertexCountChanged)
    QML_ELEMENT

public:
    BeamFollowGeometry();

    int vertexCount() const;

    Q_INVOKABLE void build(const QVector<QVector3D> &positions,
                           const QVector<QVector2D> &screenPositions,
                           const QVector<float> &fades, float width, float brightness,
                           const QVector3D &up, const QVector3D &right);
    Q_INVOKABLE void clearQuads();

Q_SIGNALS:
    void vertexCountChanged();

private:
    void setVertices(const QVector<QVector3D> &positions, const QVector<QVector2D> &texCoords,
                     const QVector<float> &brightnesses);

    int m_vertexCount = 0;
};

#endif
