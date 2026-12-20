// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef MIP_H
#define MIP_H

#include <QByteArray>
#include <QImage>
#include <QString>

class QDataStream;

class Mip
{
public:
    QImage createImage(const QByteArray &buffer, int offset, QString *errorString,
                       bool decal = false);

    const QString &name() const { return m_name; }
    quint32 width() const { return m_width; }
    quint32 height() const { return m_height; }
    const quint32 (&offsets() const)[4] { return m_offsets; }

private:
    QString m_name;
    quint32 m_width = 0;
    quint32 m_height = 0;
    quint32 m_offsets[4] = {};

    friend QDataStream &operator>>(QDataStream &stream, Mip &mip);
};

#endif // MIP_H
