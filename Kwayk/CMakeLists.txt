# SPDX-License-Identifier: GPL-3.0-or-later

qt6_add_library(kwayk STATIC)

qt6_add_qml_module(kwayk
    URI "Kwayk"
    VERSION 1.0
    QML_FILES
        App.qml
    RESOURCE_PREFIX "/"
)

add_subdirectory(Core)
add_subdirectory(Mods)

