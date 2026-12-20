// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

#include <QDebug>
#include <algorithm>
#include <cstddef>

#include "mdlgeometry.h"

namespace {

struct GpuVertex {
    float pos0[3];
    float nrm0[3];
    float uv[2];
    float pos1[3];
    float nrm1[3];
};

void writeVec3(float *dst, const QVector3D &v)
{
    dst[0] = v.x();
    dst[1] = v.y();
    dst[2] = v.z();
}

} // namespace

MdlGeometry::MdlGeometry(QQuick3DObject *parent)
    : QQuick3DGeometry(parent)
    , m_updateAnimation{new MdlGeometryUpdate(this)}
{
    addAttribute(QQuick3DGeometry::Attribute::PositionSemantic, offsetof(GpuVertex, pos0),
                 QQuick3DGeometry::Attribute::F32Type);

    addAttribute(QQuick3DGeometry::Attribute::NormalSemantic, offsetof(GpuVertex, nrm0),
                 QQuick3DGeometry::Attribute::F32Type);

    addAttribute(QQuick3DGeometry::Attribute::TexCoordSemantic, offsetof(GpuVertex, uv),
                 QQuick3DGeometry::Attribute::F32Type);

    addAttribute(QQuick3DGeometry::Attribute::BinormalSemantic, offsetof(GpuVertex, pos1),
                 QQuick3DGeometry::Attribute::F32Type);

    addAttribute(QQuick3DGeometry::Attribute::TangentSemantic, offsetof(GpuVertex, nrm1),
                 QQuick3DGeometry::Attribute::F32Type);

    m_updateAnimation->start();
}

MdlGeometry::~MdlGeometry()
{
    m_updateAnimation->stop();
}

Mdl *MdlGeometry::mdl() const
{
    return m_mdl;
}

void MdlGeometry::setMdl(Mdl *alias)
{
    if (m_mdl == alias)
        return;

    m_mdl = alias;
    m_uploadedCurrentFrame = -1;
    m_uploadedPreviousFrame = -1;
    updateBounds();
    update();
    Q_EMIT mdlChanged();
}

void MdlGeometry::updateBounds()
{
    if (!m_mdl)
        return;

    const auto &poseVertexes = m_mdl->poseVertexes();
    if (poseVertexes.isEmpty())
        return;

    QVector3D min = poseVertexes.first().position;
    QVector3D max = min;
    for (const auto &vertex : poseVertexes) {
        min = QVector3D(std::min(min.x(), vertex.position.x()), std::min(min.y(), vertex.position.y()),
                        std::min(min.z(), vertex.position.z()));
        max = QVector3D(std::max(max.x(), vertex.position.x()), std::max(max.y(), vertex.position.y()),
                        std::max(max.z(), vertex.position.z()));
    }
    setBounds(min, max);
}

int MdlGeometry::time() const
{
    return m_time;
}

void MdlGeometry::setTime(int time)
{
    if (m_time == time)
        return;

    m_time = time;
    m_updateAnimation->setDirty(true);
    emit timeChanged();
}

bool MdlGeometry::active() const
{
    return m_active;
}

void MdlGeometry::setActive(bool active)
{
    if (m_active == active)
        return;

    m_active = active;
    Q_EMIT activeChanged();
}

int MdlGeometry::frameIndex() const
{
    return m_frameIndex;
}

void MdlGeometry::setFrameIndex(int frameIndex)
{
    if (m_frameIndex == frameIndex)
        return;

    m_frameIndex = std::max(0, frameIndex);
    Q_EMIT frameIndexChanged();
}

bool MdlGeometry::interpolate() const
{
    return m_interpolate;
}

void MdlGeometry::setInterpolate(bool interpolate)
{
    if (m_interpolate == interpolate)
        return;

    m_interpolate = interpolate;
    if (!m_interpolate)
        setBlend(1.0f);
    Q_EMIT interpolateChanged();
}

float MdlGeometry::blend() const
{
    return m_blend;
}

void MdlGeometry::setBlend(float blend)
{
    if (qFuzzyCompare(blend, m_blend))
        return;

    m_blend = blend;
    Q_EMIT blendChanged();
}

void MdlGeometry::rebuildVertexBuffer()
{
    if (!m_mdl || m_mdl->vertexesCount() <= 0)
        return;

    const int vertexCount = m_mdl->vertexesCount();
    m_vertexBuffer.resize(vertexCount * int(sizeof(GpuVertex)));
    auto *vertexes = reinterpret_cast<GpuVertex *>(m_vertexBuffer.data());
    const auto offset0 = m_previousFrame * vertexCount;
    const auto offset1 = m_currentFrame * vertexCount;
    const auto &poseVertexes = m_mdl->poseVertexes();

    if (offset0 + vertexCount > poseVertexes.size() || offset1 + vertexCount > poseVertexes.size())
        return;

    for (int i = 0; i < vertexCount; ++i) {
        const auto &vertex0 = poseVertexes[offset0 + i];
        const auto &vertex1 = poseVertexes[offset1 + i];
        auto &out = vertexes[i];
        writeVec3(out.pos0, vertex0.position);
        writeVec3(out.nrm0, vertex0.normal);
        out.uv[0] = vertex0.texCoord.x();
        out.uv[1] = vertex0.texCoord.y();
        writeVec3(out.pos1, vertex1.position);
        writeVec3(out.nrm1, vertex1.normal);
    }

    setVertexData(m_vertexBuffer);
    setStride(int(sizeof(GpuVertex)));
    setPrimitiveType(QQuick3DGeometry::PrimitiveType::Triangles);

    m_uploadedPreviousFrame = m_previousFrame;
    m_uploadedCurrentFrame = m_currentFrame;
}

QSSGRenderGraphObject *MdlGeometry::updateSpatialNode(QSSGRenderGraphObject *node)
{
    if (m_mdl
        && (m_uploadedCurrentFrame != m_currentFrame
            || m_uploadedPreviousFrame != m_previousFrame
            || m_vertexBuffer.isEmpty())) {
        rebuildVertexBuffer();
    }

    m_updateAnimation->setDirty(false);

    node = QQuick3DGeometry::updateSpatialNode(node);
    return node;
}

void MdlGeometry::componentComplete()
{
    QQuick3DGeometry::componentComplete();

    m_currentFrame = m_previousFrame = m_frameIndex;

    m_time = 0;
}

void MdlGeometry::updateCurrentTime(int currentTime)
{
    if (!m_mdl || m_frameIndex >= m_mdl->frames().size())
        return;

    const auto &frames = m_mdl->frames();
    const auto &frame = frames[m_frameIndex];

    auto posenum = frame.firstpose;
    auto numposes = frame.numposes;

    const auto timeS = static_cast<float>(currentTime / 1000.0);

    float interval = 0.1f;
    if (numposes > 1) {
        interval = frame.interval;
        posenum += static_cast<int>(timeS / interval) % numposes;
    }

    if (posenum != m_currentFrame) {
        m_startTime = timeS;
        m_previousFrame = m_currentFrame;
        m_currentFrame = posenum;
        update();
    }

    if (!m_interpolate) {
        setBlend(1.0f);
        return;
    }

    const float blend = std::clamp((timeS - m_startTime) / interval, 0.0f, 1.0f);
    setBlend(blend);
}
