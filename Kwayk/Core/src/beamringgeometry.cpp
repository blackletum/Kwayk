// Adapted from Xash3D FWGS, original code Copyright (C) 2009 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

#include <QRandomGenerator>

#include <cmath>

#include "beamringgeometry.h"

namespace {

float randomFloat(float low, float high)
{
    return low + float(QRandomGenerator::global()->generateDouble()) * (high - low);
}

void fracNoise(float *noise, int divs)
{
    const int div2 = divs >> 1;
    if (divs < 2)
        return;

    noise[div2] = (noise[0] + noise[divs]) * 0.5f + float(divs) * randomFloat(-0.125f, 0.125f);

    if (div2 > 1) {
        fracNoise(&noise[div2], div2);
        fracNoise(noise, div2);
    }
}

QVector3D beamNormal(const QVector3D &start, const QVector3D &next, const QVector3D &viewOrigin)
{
    const auto tangentY = start - next;
    const auto dirToBeam = start - viewOrigin;
    return QVector3D::crossProduct(tangentY, dirToBeam).normalized();
}

} // namespace

BeamRingGeometry::BeamRingGeometry()
{
    setVertices({}, {});
}

int BeamRingGeometry::vertexCount() const
{
    return m_vertexCount;
}

void BeamRingGeometry::clearRing()
{
    if (m_vertexCount == 0)
        return;

    setVertices({}, {});
    update();
}

// Adapted from xash3d-fwgs (GPLv3): ref/gl/gl_beams.c, R_DrawRing.
void BeamRingGeometry::drawRing(const QVector3D &source, const QVector3D &delta,
                                  float width, float amplitude, float freq, float speed,
                                  float frametime, const QVector3D &viewOrigin,
                                  const QVector3D &up, const QVector3D &right)
{
    if (frametime != 0.0f) {
        m_noise[0] = 0.0f;
        m_noise[noiseDivisions] = 0.0f;
        if (amplitude != 0.0f)
            fracNoise(m_noise, noiseDivisions);
    }

    const float diameter = delta.length();
    const int baseSegments = amplitude >= 0.5f ? int(diameter * 25.0f + 3.0f)
                                               : int(diameter * 7.5f + 3.0f);
    if (baseSegments < 2) {
        clearRing();
        return;
    }

    const int segments = qMin(int(float(baseSegments) * float(M_PI)), noiseDivisions * 8);
    const float length = qMax(diameter * float(M_PI), 0.5f);
    const float div = 1.0f / float(segments - 1);
    const float step = length * div / 8.0f;
    const float scale = amplitude * length / 800.0f;
    const int noiseStep = int(float(noiseDivisions - 1) * div * 65536.0f) * 8;

    const QVector3D xaxis = delta * 0.5f;
    const QVector3D center = source + xaxis;
    const float radius = xaxis.length();
    const QVector3D yaxis = QVector3D(-xaxis.z(), 0.0f, xaxis.x()).normalized() * radius;

    QVector<QVector3D> positions;
    QVector<QVector2D> texCoords;
    positions.reserve((segments + 1) * 2);
    texCoords.reserve((segments + 1) * 2);

    float last = std::fmod(freq * speed, 1.0f);
    int noiseIndex = 0;
    int j = segments / 8;
    QVector3D lastPoint;

    for (int i = 0; i < segments + 1; ++i) {
        const float fraction = float(i) * div;
        const float angle = fraction * 2.0f * float(M_PI);
        QVector3D point = center + xaxis * std::sin(angle) + yaxis * std::cos(angle);

        const float factor = m_noise[(noiseIndex >> 16) & (noiseDivisions - 1)] * scale;
        point += up * factor;
        point += right * (factor * std::cos(fraction * float(M_PI) * 24.0f + freq));

        if (i != 0) {
            const auto edge = beamNormal(lastPoint, point, viewOrigin) * width;
            last += step;
            positions.append(point + edge);
            positions.append(point - edge);
            texCoords.append(QVector2D(0.0f, last));
            texCoords.append(QVector2D(1.0f, last));
        }

        lastPoint = point;
        noiseIndex += noiseStep;

        if (--j == 0 && amplitude != 0.0f) {
            j = segments / 8;
            fracNoise(m_noise, noiseDivisions);
        }
    }

    setVertices(positions, texCoords);
    update();
}

void BeamRingGeometry::setVertices(const QVector<QVector3D> &positions, const QVector<QVector2D> &texCoords)
{
    clear();

    constexpr int kStride = sizeof(QVector3D) + sizeof(QVector2D);
    QByteArray vertexData(positions.size() * kStride, Qt::Initialization::Uninitialized);
    auto *p = reinterpret_cast<float *>(vertexData.data());

    QVector3D min;
    QVector3D max;

    for (int i = 0; i < positions.size(); ++i) {
        const auto &position = positions[i];
        *p++ = position.x();
        *p++ = position.y();
        *p++ = position.z();
        *p++ = texCoords[i].x();
        *p++ = texCoords[i].y();

        if (i == 0) {
            min = position;
            max = position;
        } else {
            min = QVector3D(qMin(min.x(), position.x()), qMin(min.y(), position.y()),
                            qMin(min.z(), position.z()));
            max = QVector3D(qMax(max.x(), position.x()), qMax(max.y(), position.y()),
                            qMax(max.z(), position.z()));
        }
    }

    setVertexData(vertexData);
    setStride(kStride);
    setBounds(min, max);
    setPrimitiveType(QQuick3DGeometry::PrimitiveType::TriangleStrip);

    addAttribute(QQuick3DGeometry::Attribute::PositionSemantic, 0,
                 QQuick3DGeometry::Attribute::F32Type);
    addAttribute(QQuick3DGeometry::Attribute::TexCoordSemantic, 3 * sizeof(float),
                 QQuick3DGeometry::Attribute::F32Type);

    if (m_vertexCount != positions.size()) {
        m_vertexCount = positions.size();
        Q_EMIT vertexCountChanged();
    }
}
