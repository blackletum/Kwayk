# SPDX-License-Identifier: GPL-3.0-or-later

add_subdirectory(LQ)
if(VALVE_DIR)
    add_subdirectory(HL)
else()
    message(STATUS "VALVE_DIR is not set, skipping HL mod")
endif()

