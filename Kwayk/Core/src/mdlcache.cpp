// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

#include "mdlcache.h"

MdlCache *MdlCache::instance()
{
    static MdlCache self;
    return &self;
}

MdlCache::~MdlCache()
{
    destroyCache();
}

