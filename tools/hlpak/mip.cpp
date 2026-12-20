// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// Adapted from Xash3D FWGS, original code Copyright (C) 2007 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

#include "mip.h"
#include "mathutils.h"

#include <QDataStream>
#include <QIODevice>

using namespace Qt::Literals::StringLiterals;

namespace {

constexpr int MipNameLen = 16;
constexpr int MipLevels = 4;
constexpr int MipHeaderSize = MipNameLen + 4 + 4 + MipLevels * 4;
constexpr int PaletteColors = 256;
constexpr int PaletteSize = PaletteColors * 3;
constexpr int ImageMaxWidth = 8192;
constexpr int ImageMaxHeight = 8192;

enum class Lump {
    Normal,
    Gradient,
    Masked,
};

static quint32 hostFourCC(quint32 r, quint32 g, quint32 b, quint32 a)
{
    return r | (g << 8) | (b << 16) | (a << 24);
}

static void setPalette(const quint8 *pal, Lump mode, quint32 *d_table)
{
    switch (mode) {
    case Lump::Normal:
        for (int i = 0; i < 256; ++i)
            d_table[i] = hostFourCC(pal[i * 3 + 0], pal[i * 3 + 1], pal[i * 3 + 2], 0xFF);
        break;
    case Lump::Gradient:
        for (int i = 0; i < 256; ++i)
            d_table[i] = hostFourCC(pal[765], pal[766], pal[767], i);
        break;
    case Lump::Masked:
        for (int i = 0; i < 255; ++i)
            d_table[i] = hostFourCC(pal[i * 3 + 0], pal[i * 3 + 1], pal[i * 3 + 2], 0xFF);
        d_table[255] = 0;
        break;
    }
}

} // namespace

QImage Mip::createImage(const QByteArray &buffer, int offset, QString *errorString, bool decal)
{
    *this = {};
    if (errorString)
        *errorString = {};

    const auto error = [&](const QString &message) {
        if (errorString)
            *errorString = message;
        return QImage();
    };

    if (offset < 0 || qint64(offset) + MipHeaderSize > buffer.size())
        return error(u"Miptex header out of range"_s);

    QDataStream stream(buffer);
    stream.setByteOrder(QDataStream::LittleEndian);
    stream.setFloatingPointPrecision(QDataStream::SinglePrecision);
    if (!stream.device()->seek(offset))
        return error(u"Failed to seek miptex"_s);

    stream >> *this;
    if (stream.status() != QDataStream::Ok)
        return error(u"Failed to read miptex header"_s);

    if (m_width == 0 || m_height == 0)
        return error(u"Zero sized texture %1"_s.arg(m_name));
    if (m_width > ImageMaxWidth || m_height > ImageMaxHeight)
        return error(u"Image: (%1) dims out of range [%2x%3]"_s.arg(m_name).arg(m_width).arg(m_height));

    if (m_offsets[0] == 0)
        return {};

    const int pixelCount = int(m_width) * int(m_height);
    const int mipBytes = (pixelCount * 85) >> 6;
    const qint64 pixelsAbs = qint64(offset) + m_offsets[0];
    if (pixelsAbs < 0 || pixelsAbs + pixelCount > buffer.size())
        return error(u"Miptex pixels out of range"_s);

    const QByteArray pixels = buffer.mid(int(pixelsAbs), pixelCount);
    QByteArray palette;
    const qint64 paletteAbs = qint64(offset) + m_offsets[0] + mipBytes;
    if (paletteAbs + 2 + PaletteSize <= buffer.size()) {
        const auto *p = reinterpret_cast<const quint8 *>(buffer.constData() + paletteAbs);
        const quint16 colorCount = quint16(p[0] | (quint16(p[1]) << 8));
        if (colorCount == PaletteColors)
            palette = buffer.mid(int(paletteAbs) + 2, PaletteSize);
    }
    if (palette.size() < PaletteSize)
        return {};

    auto *imageData = new quint8[pixelCount * 4];
    auto *out = reinterpret_cast<quint32 *>(imageData);
    const auto *pal = reinterpret_cast<const quint8 *>(palette.constData());
    auto mode = Lump::Normal;
    if (m_name.contains(u'{')) {
        if (!decal || (pal[765] == 0 && pal[766] == 0 && pal[767] == 255))
            mode = Lump::Masked;
        else
            mode = Lump::Gradient;
    }
    quint32 d_table[256];
    setPalette(pal, mode, d_table);
    d_table[255] &= 0xFFFFFF;

    for (int i = 0; i < pixelCount; ++i)
        *out++ = d_table[quint8(pixels[i])];

    QImage img(imageData, int(m_width), int(m_height), QImage::Format_RGBA8888,
               [](void *ptr) { delete[] reinterpret_cast<quint8 *>(ptr); });
    const int scaledWidth = nextPowerOfTwo(int(m_width));
    const int scaledHeight = nextPowerOfTwo(int(m_height));
    if (scaledWidth != int(m_width) || scaledHeight != int(m_height))
        img = img.scaled(scaledWidth, scaledHeight, Qt::IgnoreAspectRatio, Qt::SmoothTransformation);
    return img;
}

QDataStream &operator>>(QDataStream &stream, Mip &mip)
{
    char name[MipNameLen + 1];
    name[MipNameLen] = '\0';
    if (stream.readRawData(name, MipNameLen) != MipNameLen)
        name[0] = '\0';
    mip.m_name = QString::fromLatin1(name);
    stream >> mip.m_width >> mip.m_height;
    for (int i = 0; i < MipLevels; ++i)
        stream >> mip.m_offsets[i];
    return stream;
}
