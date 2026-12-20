// SPDX-License-Identifier: GPL-3.0-or-later

#include <algorithm>

#include "beamfollowgeometry.h"

namespace {

QVector3D screenNormal(const QVector2D &from, const QVector2D &to, const QVector3D &up,
                       const QVector3D &right)
{
    const auto screen = QVector3D(to.x() - from.x(), to.y() - from.y(), 0.0f).normalized();
    return up * screen.x() + right * screen.y();
}

} // namespace 

BeamFollowGeometry::BeamFollowGeometry()
{
    setVertices({}, {}, {});
}

int BeamFollowGeometry::vertexCount() const
{
    return m_vertexCount;
}

void BeamFollowGeometry::clearQuads()
{
    if (m_vertexCount == 0)
        return;

    setVertices({}, {}, {});
    update();
}

void BeamFollowGeometry::build(const QVector<QVector3D> &positions,
                               const QVector<QVector2D> &screenPositions,
                               const QVector<float> &fades, float width, float brightness,
                               const QVector3D &up, const QVector3D &right)
{
    const int joints = std::min({ positions.size(), screenPositions.size(), fades.size() });
    if (joints < 2) {
        clearQuads();
        return;
    }

    QVector<QVector3D> normals;
    normals.reserve(joints - 1);
    for (int i = 0; i + 1 < joints; ++i)
        normals.append(screenNormal(screenPositions[i], screenPositions[i + 1], up, right));

    const int quads = joints - 1;
    QVector<QVector3D> vertices;
    QVector<QVector2D> texCoords;
    QVector<float> brightnesses;
    vertices.reserve(quads * 6);
    texCoords.reserve(quads * 6);
    brightnesses.reserve(quads * 6);

    for (int i = 0; i < quads; ++i) {
        const auto fromEdge = normals[i > 0 ? i - 1 : i] * width;
        const auto toEdge = normals[i] * width;

        const float fromBrightness = qBound(0.0f, brightness * fades[i], 1.0f);
        const float toBrightness = qBound(0.0f, brightness * fades[i + 1], 1.0f);

        const auto fromLeft = positions[i] - fromEdge;
        const auto fromRight = positions[i] + fromEdge;
        const auto toRight = positions[i + 1] + toEdge;
        const auto toLeft = positions[i + 1] - toEdge;

        vertices.append({ fromLeft, fromRight, toRight, fromLeft, toRight, toLeft });
        texCoords.append({ QVector2D(1.0f, 1.0f), QVector2D(0.0f, 1.0f), QVector2D(0.0f, 0.0f),
                           QVector2D(1.0f, 1.0f), QVector2D(0.0f, 0.0f), QVector2D(1.0f, 0.0f) });
        brightnesses.append({ fromBrightness, fromBrightness, toBrightness,
                              fromBrightness, toBrightness, toBrightness });
    }

    setVertices(vertices, texCoords, brightnesses);
    update();
}

void BeamFollowGeometry::setVertices(const QVector<QVector3D> &positions,
                                     const QVector<QVector2D> &texCoords,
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
    setPrimitiveType(QQuick3DGeometry::PrimitiveType::Triangles);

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
