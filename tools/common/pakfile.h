// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef PAKFILE_H
#define PAKFILE_H

#include <QString>
#include <QDir>
#include <QHash>
#include <QDataStream>

class PakFile
{
public:
    struct PakHeader {
        qint32 ident;
        qint32 offset;
        qint32 numFiles;
    };

    struct PakEntry {
        char data[56];
        qint32 offset;
        qint32 size;
    };

    QString extract(const QString &sourceFile, const QDir &outputPath, QStringList *generatedFiles);

private:
    void loadPakEntries(QDataStream &stream);

    PakHeader m_pakHeader;
    QHash<QString, PakEntry> m_pakEntries;
};

QDataStream &operator>>(QDataStream &stream, PakFile::PakHeader &header);
QDataStream &operator>>(QDataStream &stream, PakFile::PakEntry &entry);

#endif // PAKFILE_H
