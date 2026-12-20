// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef BEAMPOINTSGEOMETRY_H
#define BEAMPOINTSGEOMETRY_H

#include <QQuick3DGeometry>
#include <QVector3D>

class BeamPointsGeometry : public QQuick3DGeometry
{
    Q_OBJECT
    Q_PROPERTY(int vertexCount READ vertexCount NOTIFY vertexCountChanged)
    QML_ELEMENT

public:
    static constexpr int noiseDivisions = 64;

    enum Fade { FadeNone, FadeIn, FadeOut };
    Q_ENUM(Fade)

    BeamPointsGeometry();

    int vertexCount() const;

    Q_INVOKABLE void drawSegs(const QVector3D &source, const QVector3D &delta,
                              float width, float amplitude, float freq, float speed,
                              float frametime, bool sineNoise, int fade,
                              const QVector3D &viewOrigin, const QVector3D &forward,
                              const QVector3D &up, const QVector3D &right);
    Q_INVOKABLE void clearSegs();

Q_SIGNALS:
    void vertexCountChanged();

private:
    void setVertices(const QVector<QVector3D> &positions, const QVector<QVector2D> &texCoords,
                     const QVector<float> &brightnesses);

    float m_noise[noiseDivisions + 1] = {};
    int m_vertexCount = 0;
};

#endif
