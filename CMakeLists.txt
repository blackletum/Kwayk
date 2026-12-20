# SPDX-License-Identifier: GPL-3.0-or-later

cmake_minimum_required(VERSION 3.16)

project(Kwayk VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.12 REQUIRED COMPONENTS Core)

include(cmake/KwaykPlugins.cmake)
include(cmake/KwaykAssets.cmake)
kwayk_plugin(qtquick3djoltphysics Quick3DJoltPhysics)
kwayk_plugin(qtquick3drecastnavigation Quick3DRecastNavigation)

find_package(Qt6 6.12 REQUIRED COMPONENTS Core Gui Qml Quick Quick3D Quick3DPrivate Quick3DJoltPhysics Quick3DRecastNavigation SpatialAudio Multimedia)

qt_standard_project_setup()

# for Qt Creator and qmlls
set(QML_IMPORT_PATH "${CMAKE_BINARY_DIR}" CACHE STRING "Qt Creator QML import paths" FORCE)

qt_add_executable(appKwayk 
    Kwayk/Core/src/main.cpp
    Kwayk/Core/src/mousecontroller.h
    Kwayk/Core/src/mousecontroller.cpp
    Kwayk/Core/src/keycontroller.h
    Kwayk/Core/src/keycontroller.cpp
)

if(EMSCRIPTEN)
    set_target_properties(appKwayk PROPERTIES 
        QT_WASM_INITIAL_MEMORY "150MB"
    )
    target_link_options(appKwayk PRIVATE 
        "SHELL:-s INITIAL_MEMORY=157286400"
        "SHELL:-s MAXIMUM_MEMORY=2GB"
        "SHELL:-s ALLOW_MEMORY_GROWTH=1"
        "SHELL:-s EXPORTED_FUNCTIONS=['_main','_webAudioBufferDecoded']"
        "SHELL:-s EXPORTED_RUNTIME_METHODS=['stringToNewUTF8']"
    )
endif()

set(VALVE_DIR "" CACHE PATH "The valve folder of Half-Life")
if(VALVE_DIR)
    add_subdirectory(tools)
endif()

add_subdirectory(libs)
add_subdirectory(Kwayk)

target_link_libraries(appKwayk PRIVATE
    kwayk_webspatialaudioplugin
    kwayk_coreplugin
    kwaykplugin
)

target_link_libraries(appKwayk PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    Qt6::Quick3D
    Qt6::Quick3DPrivate
    Qt6::Quick3DJoltPhysics
    Qt6::Quick3DRecastNavigation
    Qt6::SpatialAudio
    Qt6::Multimedia
)

install(TARGETS appKwayk
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
