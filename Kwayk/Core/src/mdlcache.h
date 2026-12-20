// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef MDLCACHE_H
#define MDLCACHE_H

#include <QObject>
#include <QUrl>
#include <QHash>

class MdlData;

class MdlCache : public QObject
{
    Q_OBJECT

public:
    static MdlCache *instance();
    ~MdlCache() override;

private:
    MdlCache() = default;
    Q_DISABLE_COPY(MdlCache)

private:
    void destroyCache(); // implemened in mdl.cpp

    QHash<QUrl, MdlData *> m_cache;

    friend class Mdl;
    friend class MdlData;
};

#endif // MDLCACHE_H
