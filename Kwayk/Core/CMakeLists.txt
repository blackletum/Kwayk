# SPDX-License-Identifier: GPL-3.0-or-later

qt6_add_library(kwayk_core STATIC)

set_source_files_properties(SoundPool.qml PROPERTIES
    QT_QML_SINGLETON_TYPE TRUE
)

set_source_files_properties(Music.qml PROPERTIES
    QT_QML_SINGLETON_TYPE TRUE
)

qt6_add_qml_module(kwayk_core
    URI "Kwayk.Core"
    VERSION 1.0
    SOURCES
        src/beamfollowgeometry.h src/beamfollowgeometry.cpp
        src/beampointsgeometry.h src/beampointsgeometry.cpp
        src/beamringgeometry.h src/beamringgeometry.cpp
        src/charactercontactlistener.h src/charactercontactlistener.cpp
        src/cmd.h src/cmd.cpp
        src/contactlistener.h src/contactlistener.cpp
        src/decalgeometry.h src/decalgeometry.cpp
        src/dynamiclighttexture.h src/dynamiclighttexture.cpp
        src/jointorigintexture.h src/jointorigintexture.cpp
        src/lightmaptexture.h src/lightmaptexture.cpp
        src/lightstyletexture.h src/lightstyletexture.cpp
        src/mdl.h src/mdl.cpp
        src/mdlcache.h src/mdlcache.cpp
        src/mdlgeometry.h src/mdlgeometry.cpp
        src/modsystem.h src/modsystem.cpp
        src/physicslayers.h src/physicslayers.cpp
        src/viewmodelrenderextension.h src/viewmodelrenderextension.cpp
        src/worldnode.h src/worldnode.cpp
    QML_FILES
        Cmds.qml
        Console.qml
        FpsOverlay.qml
        Decals.qml
        Main.qml
        Settings.qml
        View.qml
        Lightmap.qml
        LightmapMaterial.qml
        DynamicLight.qml
        LightPoint.qml
        Sound.qml
        SoundPool.qml
        Music.qml
        Vars.qml
        World.qml
        RenderMode.qml
        SpriteModel.qml
        Hand.qml
        Mover.qml
        RagdollRig.qml
        Think.qml
        Probe.qml
        Effects/BlendEffect.qml
        Materials/DecalMaterial.qml
        Materials/BrushMaterial.qml
        Materials/SkyMaterial.qml
        Materials/TranslucentMaterial.qml
        Materials/WaterMaterial.qml
        Beams/BeamFollow.qml
        Beams/BeamPoints.qml
        Beams/BeamRing.qml
        Beams/BeamCylinder.qml
        js/clipper.js
        js/easing.js
        js/keys.js
        js/math.js
    RESOURCES
        shaders/blend.frag
        shaders/brush.frag
        shaders/brush.vert
        shaders/decal.frag
        shaders/decal.vert
        shaders/sky.frag
        shaders/sky.vert
        shaders/translucent.frag
        shaders/translucent.vert
        shaders/water.frag
        shaders/water.vert
        Assets/gfx/water_normal.png
    RESOURCE_PREFIX "/"
)

# CustomMaterial #include looks up :/res/effectlib/<name>
qt_add_resources(kwayk_core kwayk_shaderlib
    PREFIX "/res/effectlib"
    BASE "${CMAKE_CURRENT_SOURCE_DIR}/shaders"
    FILES shaders/lightMap.glsl
          shaders/renderMode.glsl
)

qt_add_resources(kwayk_core kwayk_shaderlib_3rdparty
    PREFIX "/res/effectlib"
    BASE "${CMAKE_CURRENT_SOURCE_DIR}/shaders/3rdparty"
    FILES shaders/3rdparty/material_screenspacereflections.glsllib
)

target_link_libraries(kwayk_core PUBLIC Qt6::Quick3D Qt6::Quick3DPrivate Qt6::Quick3DJoltPhysics Qt6::Quick3DRecastNavigation)
target_include_directories(kwayk_core PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/src")
