// Adapted from Xash3D FWGS, original code Copyright (C) 2007 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

#ifndef MATHUTILS_H
#define MATHUTILS_H

inline int nextPowerOfTwo(int value)
{
    int power = 1;
    while (power < value)
        power *= 2;
    return power;
}

#endif // MATHUTILS_H
