// SPDX-License-Identifier: GPL-3.0-or-later

#include "jointorigintexture.h"

#include <QByteArray>
#include <QSize>
#include <cstring>

JointOriginTexture::JointOriginTexture()
{
    setFormat(QQuick3DTextureData::RGBA32F);
    setHasTransparency(false);
    updateTexture();
}

QList<QMatrix4x4> JointOriginTexture::inverseBindPoses() const
{
    return m_inverseBindPoses;
}

void JointOriginTexture::setInverseBindPoses(const QList<QMatrix4x4> &inverseBindPoses)
{
    if (m_inverseBindPoses == inverseBindPoses)
        return;
    m_inverseBindPoses = inverseBindPoses;
    emit inverseBindPosesChanged();
    updateTexture();
}

void JointOriginTexture::updateTexture()
{
    const int joints = qMax(1, int(m_inverseBindPoses.size()));

    QByteArray imageData;
    imageData.resize(joints * 4 * int(sizeof(float)));
    auto *texels = reinterpret_cast<float *>(imageData.data());
    std::memset(texels, 0, size_t(imageData.size()));

    for (int i = 0; i < m_inverseBindPoses.size(); ++i) {
        const auto origin = m_inverseBindPoses[i].inverted().column(3);
        float *texel = texels + i * 4;
        texel[0] = origin.x();
        texel[1] = origin.y();
        texel[2] = origin.z();
        texel[3] = 1.0f;
    }

    setSize(QSize(joints, 1));
    setTextureData(imageData);
}
