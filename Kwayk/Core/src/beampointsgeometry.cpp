// SPDX-License-Identifier: GPL-3.0-or-later

#include <QRandomGenerator>

#include <cmath>

#include "beampointsgeometry.h"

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

void sineNoise(float *noise, int divs)
{
    float freq = 0.0f;
    const float step = float(M_PI) / float(divs);

    for (int i = 0; i < divs; i++) {
        noise[i] = std::sin(freq);
        freq += step;
    }
}

QVector3D beamPerpendicular(const QVector3D &delta, const QVector3D &forward)
{
    return QVector3D::crossProduct(forward, delta.normalized()).normalized();
}

QVector3D beamNormal(const QVector3D &start, const QVector3D &next, const QVector3D &viewOrigin)
{
    const auto tangentY = start - next;
    const auto dirToBeam = start - viewOrigin;
    return QVector3D::crossProduct(tangentY, dirToBeam).normalized();
}

} // namespace 

BeamPointsGeometry::BeamPointsGeometry()
{
    setVertices({}, {}, {});
}

int BeamPointsGeometry::vertexCount() const
{
    return m_vertexCount;
}

void BeamPointsGeometry::clearSegs()
{
    if (m_vertexCount == 0)
        return;

    setVertices({}, {}, {});
    update();
}

void BeamPointsGeometry::drawSegs(const QVector3D &source, const QVector3D &delta,
                            float width, float amplitude, float freq, float speed,
                            float frametime, bool sineNoiseFlag, int fade, const QVector3D &viewOrigin,
                            const QVector3D &forward, const QVector3D &up, const QVector3D &right)
{
    if (frametime != 0.0f) {
        m_noise[0] = 0.0f;
        m_noise[noiseDivisions] = 0.0f;

        if (amplitude != 0.0f) {
            if (sineNoiseFlag)
                sineNoise(m_noise, noiseDivisions);
            else
                fracNoise(m_noise, noiseDivisions);
        }
    }

    const float length = delta.length();
    int segments = amplitude >= 0.5f ? int(length * 25.0f + 3.0f)
                                     : int(length * 7.5f + 3.0f);
    if (segments < 2) {
        clearSegs();
        return;
    }

    const float maxWidth = width * 0.5f;
    float div = 1.0f / float(segments - 1);

    if (length * div < maxWidth * 1.414f) {
        segments = int(length / (maxWidth * 1.414f)) + 1;
        if (segments < 2)
            segments = 2;
    }

    if (segments > noiseDivisions)
        segments = noiseDivisions;

    div = 1.0f / float(segments - 1);
    float texLength = length;
    float scale;

    if (sineNoiseFlag) {
        if (segments < 16) {
            segments = 16;
            div = 1.0f / float(segments - 1);
        }
        scale = amplitude;
        texLength = float(segments) * 0.1f;
    } else {
        scale = amplitude * texLength * 0.02f;
    }

    const float step = texLength * div;
    float last = std::fmod(freq * speed, 1.0f);

    const float noiseStep = float(noiseDivisions - 1) * div;
    const auto perp = beamPerpendicular(delta, forward);

    QVector<QVector3D> positions;
    QVector<QVector2D> texCoords;
    QVector<float> brightnesses;
    positions.reserve(segments * 2);
    texCoords.reserve(segments * 2);
    brightnesses.reserve(segments * 2);

    const int totalSegs = segments;
    int segsDrawn = 0;
    float noiseIndex = 0.0f;
    QVector3D curPos;
    QVector3D lastNormal;
    float curWidth = 0.0f;
    float curTexcoord = 0.0f;
    float curBrightness = 1.0f;

    for (int i = 0; i < segments; ++i) {
        const float fraction = float(i) * div;
        const float brightness = fade == FadeIn ? fraction : fade == FadeOut ? 1.0f - fraction : 1.0f;
        auto pos = source + delta * fraction;

        if (scale != 0.0f) {
            const int index = qMin(noiseDivisions, int(noiseIndex));
            const float factor = m_noise[index] * scale;

            if (sineNoiseFlag) {
                const float angle = fraction * float(M_PI) * texLength + freq;
                pos += up * (factor * std::sin(angle));
                pos += right * (factor * std::cos(angle));
            } else {
                pos += perp * factor;
            }
        }

        const float nextWidth = width * 2.0f;
        const float nextTexcoord = last;

        if (segsDrawn > 0) {
            const auto normal = beamNormal(curPos, pos, viewOrigin);
            const auto aveNormal = segsDrawn > 1 ? ((normal + lastNormal) * 0.5f).normalized()
                                                 : normal;
            lastNormal = normal;

            const auto edge = aveNormal * (curWidth * 0.5f);
            positions.append(curPos + edge);
            positions.append(curPos - edge);
            texCoords.append(QVector2D(0.0f, curTexcoord));
            texCoords.append(QVector2D(1.0f, curTexcoord));
            brightnesses.append(curBrightness);
            brightnesses.append(curBrightness);
        }

        curPos = pos;
        curWidth = nextWidth;
        curTexcoord = nextTexcoord;
        curBrightness = brightness;
        segsDrawn++;

        if (segsDrawn == totalSegs) {
            const auto edge = lastNormal * (curWidth * 0.5f);
            positions.append(curPos + edge);
            positions.append(curPos - edge);
            texCoords.append(QVector2D(0.0f, curTexcoord));
            texCoords.append(QVector2D(1.0f, curTexcoord));
            brightnesses.append(curBrightness);
            brightnesses.append(curBrightness);
        }

        last += step;
        noiseIndex += noiseStep;
    }

    setVertices(positions, texCoords, brightnesses);
    update();
}

void BeamPointsGeometry::setVertices(const QVector<QVector3D> &positions, const QVector<QVector2D> &texCoords,
                                     const QVector<float> &brightnesses)
{
    clear();

    constexpr int kStride = sizeof(QVector3D) + sizeof(QVector2D) + 4 * sizeof(float);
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

        const float brightness = brightnesses[i];
        *p++ = brightness;
        *p++ = brightness;
        *p++ = brightness;
        *p++ = 1.0f;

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
    addAttribute(QQuick3DGeometry::Attribute::ColorSemantic, 5 * sizeof(float),
                 QQuick3DGeometry::Attribute::F32Type);

    if (m_vertexCount != positions.size()) {
        m_vertexCount = positions.size();
        Q_EMIT vertexCountChanged();
    }
}
