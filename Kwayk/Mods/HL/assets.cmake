# SPDX-License-Identifier: GPL-3.0-or-later

kwayk_mod_assets(HL GAME_DIR "${VALVE_DIR}" CONVERTER hlpak)

file(GLOB sprites RELATIVE "${VALVE_DIR}" "${VALVE_DIR}/sprites/*.spr")
kwayk_convert(HL sprites SOURCES ${sprites})

kwayk_convert(HL decals SOURCES decals.wad)

set(skies "")
foreach(sky 2desert alien1 black cliff desert dusk morning neb6 neb7 night xen10 xen8 xen9)
    foreach(side bk dn ft lf rt up)
        list(APPEND skies "gfx/env/${sky}${side}.tga")
    endforeach()
endforeach()
kwayk_convert(HL gfx/env SOURCES ${skies})

kwayk_convert(HL gfx/resource SOURCES resource/logo.tga resource/icon_hlicon2.tga)

file(GLOB_RECURSE sounds RELATIVE "${VALVE_DIR}/sound" "${VALVE_DIR}/sound/*")
kwayk_copy(HL sounds FROM sound FILES ${sounds})

file(GLOB media RELATIVE "${VALVE_DIR}/media" "${VALVE_DIR}/media/*")
kwayk_copy(HL media FROM media FILES ${media})

kwayk_copy(HL . FROM . FILES titles.txt)

file(GLOB maps LIST_DIRECTORIES true RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}/Assets/maps"
    "${CMAKE_CURRENT_SOURCE_DIR}/Assets/maps/*")
foreach(map IN LISTS maps)
    if(IS_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/Assets/maps/${map}")
        kwayk_convert(HL maps/${map} SOURCES maps/${map}.bsp KEEP maps/lightmap.png)
    endif()
endforeach()

file(GLOB models RELATIVE "${VALVE_DIR}/models" "${VALVE_DIR}/models/*.mdl")
foreach(model IN LISTS models)
    string(REGEX REPLACE "\\.mdl$" "" name "${model}")
    string(REGEX REPLACE "[^A-Za-z0-9_]" "_" dir "${name}")
    if(IS_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/Assets/models/${dir}")
        kwayk_convert(HL models/${dir} SOURCES models/${model} EVERYTHING
            BALSAM_ARGS --useBinaryKeyframes --manualAnimations)
    endif()
endforeach()
