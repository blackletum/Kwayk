# Kwayk

Kwayk is a game engine written with [Qt Quick 3D](https://doc.qt.io/qt-6/qtquick3d-index.html) and QML, in the spirit of the classic Quake and Half-Life engines. Physics runs on [Jolt Physics](https://github.com/jrouwe/JoltPhysics) and monster navigation on [Recast Navigation](https://github.com/recastnavigation/recastnavigation), both through their Qt Quick 3D modules.

Games are mods. Each mod is a single `Mods/<mod>.rcc` next to the executable, with all of its QML code and assets; the executable itself holds only the engine. Two mods are included:

* **LQ** — Quake, played with the free [LibreQuake](https://github.com/lavenderdotpet/LibreQuake) maps and assets instead of the original game data
* **HL** — the Half-Life campaign, built from the game files of your own copy of Half-Life

<p align="center">
  <img src="screenshot_lq.png" alt="LQ mod" width="49%">
  <img src="screenshot_hl.png" alt="HL mod" width="49%">
</p>

## Getting Started

These instructions are for Linux. The following are required:
* Qt 6.12 with Qt Quick 3D, Qt Spatial Audio, Qt Multimedia and Qt Image Formats
* CMake 3.16 or later and a C++17 compiler
* Python 3
* Git

The Qt Quick 3D Jolt Physics and Qt Quick 3D Recast Navigation modules are installed into the Qt prefix. If they are not there yet, the first configure clones them from [qtquick3djoltphysics](https://github.com/glazunov999/qtquick3djoltphysics) and [qtquick3drecastnavigation](https://github.com/glazunov999/qtquick3drecastnavigation), builds and installs them.

The `hlpak` and `q1pak` converters also need [assimp](https://github.com/assimp/assimp) and [CGAL](https://www.cgal.org/).

On Ubuntu and Debian:

```
sudo apt install libassimp-dev libcgal-dev
```

### Building Kwayk

Without Half-Life, only the LQ mod is built:

```
git clone https://github.com/glazunov999/Kwayk.git
cd Kwayk
cmake -B build -DCMAKE_PREFIX_PATH=/path/to/Qt/6.12.1/gcc_64 -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel 4
./build/appKwayk
```

### Building with Half-Life

Point `VALVE_DIR` at the `valve` folder of your Half-Life installation:

```
cmake -B build -DCMAKE_PREFIX_PATH=/path/to/Qt/6.12.1/gcc_64 -DCMAKE_BUILD_TYPE=Release \
  -DVALVE_DIR=/path/to/Half-Life/valve
cmake --build build --parallel 4
./build/appKwayk
```

The build compiles `hlpak`, converts the maps and models with `hlpak` and Qt's `balsam`, copies the sounds and music, and packs everything into `build/Mods/HL.rcc`. The first build takes about an hour; later builds convert again only what changed. Without `VALVE_DIR` the HL mod is skipped.

## License

Kwayk is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation, either version 3 of the License, or (at your option) any later version. See [LICENSE](LICENSE).

### Third-party components

Parts of the code are adapted from:

* **Quake** and **QuakeC** by id Software (GPL-2.0-or-later)
* **Xash3D FWGS** (GPL-3.0-or-later)

Such files name the original authors in their header, and the adapted functions in a comment.

The screen-space reflections shader in `Kwayk/Core/shaders/3rdparty` is from the Qt Quick 3D examples (BSD-3-Clause, see [LICENSE](Kwayk/Core/shaders/3rdparty/LICENSE)).

### Quake

Quake is a trademark of id Software. Kwayk is not affiliated with or endorsed by id Software.

This repository contains no Quake game data. The LQ mod uses the free LibreQuake maps and assets, which are under the BSD-3-Clause license of the [LibreQuake](https://github.com/lavenderdotpet/LibreQuake) project. See [LICENSE](Kwayk/Mods/LQ/Assets/LICENSE). LibreQuake also includes work from the [Freedoom](Kwayk/Mods/LQ/Assets/LICENSE.Freedoom) and [Blasphemer](Kwayk/Mods/LQ/Assets/LICENSE.Blasphemer) projects, under the same kind of license.

### Half-Life

Half-Life is a trademark of Valve Corporation. Kwayk is not affiliated with or endorsed by Valve.

This repository does not include the original Half-Life game files. The maps, models, textures, sounds and music of Half-Life are the property of Valve Corporation and are not covered by this license. To build the HL mod, use the game files of a legally obtained copy of Half-Life, for example from [Steam](https://store.steampowered.com/app/70/HalfLife/).
