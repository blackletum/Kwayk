# SPDX-License-Identifier: GPL-3.0-or-later

find_package(Python3 REQUIRED COMPONENTS Interpreter)
find_package(Qt6 REQUIRED COMPONENTS Quick3DTools)

function(kwayk_mod_assets mod)
    cmake_parse_arguments(arg "" "GAME_DIR;CONVERTER" "" ${ARGN})
    if(NOT IS_DIRECTORY "${arg_GAME_DIR}")
        message(FATAL_ERROR "${mod}: game folder ${arg_GAME_DIR} not found")
    endif()
    set(KWAYK_${mod}_GAME_DIR "${arg_GAME_DIR}" PARENT_SCOPE)
    set(KWAYK_${mod}_CONVERTER "${arg_CONVERTER}" PARENT_SCOPE)
endfunction()

function(kwayk_copy mod dir)
    cmake_parse_arguments(arg "" "FROM" "FILES" ${ARGN})
    set(output "${CMAKE_BINARY_DIR}/assets/${mod}/${dir}")
    foreach(file IN LISTS arg_FILES)
        set(source "${KWAYK_${mod}_GAME_DIR}/${arg_FROM}/${file}")
        if(NOT EXISTS "${source}")
            message(FATAL_ERROR "${mod}: ${source} not found")
        endif()
        configure_file("${source}" "${output}/${file}" COPYONLY)
    endforeach()
endfunction()

function(kwayk_convert mod dir)
    cmake_parse_arguments(arg "EVERYTHING" "" "SOURCES;BALSAM_ARGS;KEEP" ${ARGN})
    set(sources "")
    foreach(file IN LISTS arg_SOURCES)
        list(APPEND sources "${KWAYK_${mod}_GAME_DIR}/${file}")
    endforeach()
    set(qml "${CMAKE_CURRENT_SOURCE_DIR}/Assets/${dir}")
    file(GLOB qml_files "${qml}/*.qml")
    string(MAKE_C_IDENTIFIER "${mod}_${dir}" name)
    set(stamp "${CMAKE_CURRENT_BINARY_DIR}/${name}.stamp")
    set(script "${CMAKE_SOURCE_DIR}/tools/build/convert.py")
    string(JOIN " " balsam_args ${arg_BALSAM_ARGS})
    set(options "")
    if(arg_EVERYTHING)
        list(APPEND options --everything)
    endif()
    foreach(file IN LISTS arg_KEEP)
        list(APPEND options --keep "${file}")
    endforeach()
    add_custom_command(OUTPUT "${stamp}"
        COMMAND "${Python3_EXECUTABLE}" "${script}"
            --converter "$<TARGET_FILE:${KWAYK_${mod}_CONVERTER}>"
            --balsam "$<TARGET_FILE:Qt6::balsam>"
            "--balsam-args=${balsam_args}"
            --qml "${qml}"
            --work "${CMAKE_CURRENT_BINARY_DIR}/${name}"
            --output "${CMAKE_BINARY_DIR}/assets/${mod}/${dir}"
            ${options}
            ${sources}
        COMMAND "${CMAKE_COMMAND}" -E touch "${stamp}"
        DEPENDS ${sources} ${qml_files} ${KWAYK_${mod}_CONVERTER} "${script}"
        COMMENT "${mod}: ${dir}"
        VERBATIM)
    set(KWAYK_${mod}_OUTPUTS ${KWAYK_${mod}_OUTPUTS} "${stamp}" PARENT_SCOPE)
endfunction()

function(kwayk_pack mod module)
    add_custom_target(${mod}_mod_rcc ALL
        COMMAND "${Python3_EXECUTABLE}" "${CMAKE_SOURCE_DIR}/tools/build/pack.py"
            --rcc "$<TARGET_FILE:Qt6::rcc>"
            --qrc "${CMAKE_CURRENT_BINARY_DIR}/${mod}.qrc"
            --output "${CMAKE_BINARY_DIR}/Mods/${mod}.rcc"
            --module "${CMAKE_CURRENT_BINARY_DIR}/.qt/rcc"
            --add "/Kwayk/Mods/${mod}/Assets" "${CMAKE_CURRENT_SOURCE_DIR}/Assets"
            --add "/Kwayk/Mods/${mod}/Assets" "${CMAKE_BINARY_DIR}/assets/${mod}"
        DEPENDS ${KWAYK_${mod}_OUTPUTS}
        VERBATIM)
    add_dependencies(${mod}_mod_rcc ${module})
    if(TARGET appKwayk)
        add_dependencies(appKwayk ${mod}_mod_rcc)
    endif()
endfunction()
