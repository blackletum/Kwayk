# SPDX-License-Identifier: GPL-3.0-or-later

cmake_minimum_required(VERSION 3.16)

project(KwaykTools LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Gui)
if(NOT TARGET Qt6::QTgaPlugin)
    message(FATAL_ERROR "hlpak reads TGA through Qt: install the Qt Image Formats module")
endif()
find_package(assimp REQUIRED)
find_package(CGAL REQUIRED)

add_library(pakcommon STATIC
    common/assetkind.cpp
    common/assetkind.h
    common/clipmesh.cpp
    common/clipmesh.h
    common/geometryhelpers.cpp
    common/geometryhelpers.h
    common/mathutils.h
    common/pakfile.cpp
    common/pakfile.h
)

target_include_directories(pakcommon PUBLIC common)

target_link_libraries(pakcommon PUBLIC
    Qt6::Core
    Qt6::Gui
    assimp::assimp
    CGAL::CGAL
)

target_compile_definitions(pakcommon PUBLIC CGAL_DEBUG)

add_subdirectory(hlpak)
add_subdirectory(q1pak)
