// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef BEAMRINGGEOMETRY_H
#define BEAMRINGGEOMETRY_H

#include <QQuick3DGeometry>
#include <QVector3D>

class BeamRingGeometry : public QQuick3DGeometry
{
    Q_OBJECT
    Q_PROPERTY(int vertexCount READ vertexCount NOTIFY vertexCountChanged)
    QML_ELEMENT

public:
    static constexpr int noiseDivisions = 64;

    BeamRingGeometry();

    int vertexCount() const;

    Q_INVOKABLE void drawRing(const QVector3D &source, const QVector3D &delta,
                              float width, float amplitude, float freq, float speed,
                              float frametime, const QVector3D &viewOrigin,
                              const QVector3D &up, const QVector3D &right);
    Q_INVOKABLE void clearRing();

Q_SIGNALS:
    void vertexCountChanged();

private:
    void setVertices(const QVector<QVector3D> &positions, const QVector<QVector2D> &texCoords);

    float m_noise[noiseDivisions + 1] = {};
    int m_vertexCount = 0;
};

#endif
