# SPDX-License-Identifier: GPL-3.0-or-later

add_executable(q1pak
    lmpfile.cpp
    lmpfile.h
    main.cpp
    modfile.cpp
    modfile.h
    palettefile.cpp
    palettefile.h
    wadfile.cpp
    wadfile.h
)

target_link_libraries(q1pak PRIVATE pakcommon)
