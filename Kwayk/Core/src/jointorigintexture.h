// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef JOINTORIGINTEXTURE_H
#define JOINTORIGINTEXTURE_H

#include <QList>
#include <QMatrix4x4>
#include <QQuick3DTextureData>
#include <QtQml/qqmlregistration.h>

// bind pose origin of each joint
class JointOriginTexture : public QQuick3DTextureData
{
    Q_OBJECT
    QML_ELEMENT
    Q_PROPERTY(QList<QMatrix4x4> inverseBindPoses READ inverseBindPoses WRITE setInverseBindPoses
                   NOTIFY inverseBindPosesChanged)

public:
    JointOriginTexture();

    QList<QMatrix4x4> inverseBindPoses() const;
    void setInverseBindPoses(const QList<QMatrix4x4> &inverseBindPoses);

signals:
    void inverseBindPosesChanged();

private:
    void updateTexture();

    QList<QMatrix4x4> m_inverseBindPoses;
};

#endif // JOINTORIGINTEXTURE_H
