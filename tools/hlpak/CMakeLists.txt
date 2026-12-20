# SPDX-License-Identifier: GPL-3.0-or-later

add_executable(hlpak
    main.cpp
    mip.cpp
    mip.h
    modfile.cpp
    modfile.h
    wadfile.cpp
    wadfile.h
)

target_link_libraries(hlpak PRIVATE pakcommon)
