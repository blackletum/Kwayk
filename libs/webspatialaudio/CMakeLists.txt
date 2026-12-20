# SPDX-License-Identifier: GPL-3.0-or-later

qt6_add_library(kwayk_webspatialaudio STATIC)

qt6_add_qml_module(kwayk_webspatialaudio
    URI "WebSpatialAudio"
    VERSION 1.0
    # qmldir where QML_IMPORT_PATH points
    OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/WebSpatialAudio"
    SOURCES
        webaudioengine.h webaudioengine.cpp
        webaudiolistener.h webaudiolistener.cpp
        webaudioroom.h
        webspatialsound.h webspatialsound.cpp
        webambientsound.h webambientsound.cpp
    RESOURCE_PREFIX "/"
)

target_link_libraries(kwayk_webspatialaudio PUBLIC Qt6::Quick3D Qt6::Quick3DPrivate)

target_include_directories(kwayk_webspatialaudio PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}")
