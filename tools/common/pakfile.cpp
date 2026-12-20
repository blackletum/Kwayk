// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

#include "pakfile.h"

#include <QFile>
#include <QFileInfo>

using namespace Qt::Literals::StringLiterals;

[[nodiscard]] static inline constexpr quint32 makeMagic(const char *string)
{
    return ((uint32_t)((string[0] << 24) + (string[1] << 16) + (string[2] << 8) + string[3]));
}

static constexpr quint32 PackMagic = makeMagic("KCAP");

QString PakFile::extract(const QString &sourceFile, const QDir &outputPath, QStringList *generatedFiles)
{
    QFileInfo fileInfo(sourceFile);
    if (!fileInfo.exists())
        return u"File does not exist"_s;

    QFile file(sourceFile);
    if (!file.open(QIODevice::ReadOnly))
        return u"File open error"_s;

    QDataStream stream(&file);
    stream.setByteOrder(QDataStream::LittleEndian);
    stream >> m_pakHeader;
    if (m_pakHeader.ident != PackMagic)
        return u"Incorrect PACK ident %1"_s.arg(m_pakHeader.ident);

    loadPakEntries(stream);

    auto filePath = outputPath.absolutePath();
    if (!filePath.endsWith(u"/"_s))
        filePath += u"/"_s;

    QStringList written;
    for (auto it = m_pakEntries.begin(); it != m_pakEntries.end(); ++it) {
        const auto &outputFilePath = filePath + it.key();
        QFileInfo outputFileInfo(outputFilePath);
        auto outputDirectory = outputFileInfo.absoluteDir();
        if (!outputDirectory.exists()) {
            if (!outputDirectory.mkpath(u"."_s))
                return u"Failed to create directory for file: %1"_s.arg(outputFilePath);
        }

        const auto &pakEntry = it.value();
        file.seek(pakEntry.offset);
        const auto &fileData = file.read(pakEntry.size);

        QFile outputFile(outputFilePath);
        if (!outputFile.open(QIODevice::WriteOnly))
            return u"File %1 open error"_s.arg(outputFilePath);

        outputFile.write(fileData);
        written << outputFilePath;
    }

    if (generatedFiles)
        *generatedFiles = written;

    return {};
}

void PakFile::loadPakEntries(QDataStream &stream)
{
    stream.device()->seek(m_pakHeader.offset);
    for (qint32 i = 0; i < m_pakHeader.numFiles / 64; ++i) {
        PakEntry pakEntry;
        stream >> pakEntry;
        const auto &path = QString::fromLatin1(pakEntry.data);
        m_pakEntries[path] = pakEntry;
    }
}

QDataStream &operator>>(QDataStream &stream, PakFile::PakHeader &header)
{
    stream >> header.ident >> header.offset >> header.numFiles;
    return stream;
}

QDataStream &operator>>(QDataStream &stream, PakFile::PakEntry &entry)
{
    stream.readRawData(entry.data, sizeof(entry.data));
    stream >> entry.offset >> entry.size;
    return stream;
}
