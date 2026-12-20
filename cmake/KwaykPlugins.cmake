# SPDX-License-Identifier: GPL-3.0-or-later

find_package(Git REQUIRED)

cmake_host_system_information(RESULT KWAYK_CORES QUERY NUMBER_OF_LOGICAL_CORES)
cmake_host_system_information(RESULT KWAYK_MEMORY QUERY TOTAL_PHYSICAL_MEMORY)
math(EXPR KWAYK_JOBS "${KWAYK_MEMORY} / 1536")
if(KWAYK_JOBS GREATER KWAYK_CORES)
    set(KWAYK_JOBS ${KWAYK_CORES})
endif()
if(KWAYK_JOBS LESS 1)
    set(KWAYK_JOBS 1)
endif()

function(kwayk_plugin repository module)
    find_package(Qt6${module} CONFIG QUIET PATHS "${QT6_INSTALL_PREFIX}" NO_DEFAULT_PATH)
    if(Qt6${module}_FOUND)
        return()
    endif()

    set(source "${CMAKE_BINARY_DIR}/_deps/${repository}")
    set(build "${source}-build")
    message(STATUS "${module}: building from https://github.com/glazunov999/${repository}")

    if(NOT EXISTS "${source}")
        execute_process(
            COMMAND "${GIT_EXECUTABLE}" clone --depth 1 "https://github.com/glazunov999/${repository}.git" "${source}"
            RESULT_VARIABLE result)
        if(NOT result EQUAL 0)
            message(FATAL_ERROR "${module}: git clone failed")
        endif()
    endif()

    execute_process(
        COMMAND "${CMAKE_COMMAND}" -S "${source}" -B "${build}" -G "${CMAKE_GENERATOR}"
            "-DCMAKE_PREFIX_PATH=${QT6_INSTALL_PREFIX}" -DCMAKE_BUILD_TYPE=Release
        RESULT_VARIABLE result)
    if(NOT result EQUAL 0)
        message(FATAL_ERROR "${module}: configure failed")
    endif()

    execute_process(
        COMMAND "${CMAKE_COMMAND}" --build "${build}" --config Release --parallel ${KWAYK_JOBS}
        RESULT_VARIABLE result)
    if(NOT result EQUAL 0)
        message(FATAL_ERROR "${module}: build failed")
    endif()

    execute_process(
        COMMAND "${CMAKE_COMMAND}" --install "${build}" --config Release
        RESULT_VARIABLE result)
    if(NOT result EQUAL 0)
        message(FATAL_ERROR "${module}: install into ${QT6_INSTALL_PREFIX} failed")
    endif()
endfunction()
