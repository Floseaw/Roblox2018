# Roblox 2016 Source Build Kit

This repository is a build helper and Russian-language guide for the public source tree:
[SANS3R66/roblox-2016-source-code](https://github.com/SANS3R66/roblox-2016-source-code).

> **Important:** this repository does not contain Roblox's source tree yet. The upstream repository is very large (about 1.6 GB on GitHub), so it is fetched separately by the setup script. This avoids an incomplete or truncated copy.

## Quick start (Windows)

1. Install Git.
2. Install Visual Studio 2022 with **Desktop development with C++**.
3. Install Visual Studio 2012 and Update 5 for legacy v110 projects, as required by the upstream build guide. Some projects may also require the v140 toolset.
4. Download/clone this repository.
5. Run `setup-source.bat` to clone the upstream source into `source\`.
6. Read [BUILD_TUTORIAL.md](BUILD_TUTORIAL.md), then run `build.bat`.

The first build is not one-click: the upstream tree has legacy dependencies (Qt 4.8.5, Boost 1.56, Curl, OpenSSL and SDL 2.0.4) that must be prepared first. See the tutorial.

## Scripts

- `setup-source.bat` - clones the upstream source.
- `build.bat` - invokes MSBuild for `Client_2016.sln` (Release / Win32).

## Output

The exact output location depends on the selected Visual Studio project configuration. Search the source tree for the resulting `RobloxPlayerBeta.exe` after a successful build.

## Credits and licensing

All original source files and third-party components remain the property of their respective authors and are governed by the licenses/notices included upstream. This repository is an unofficial build helper and is not affiliated with Roblox Corporation.

Upstream: https://github.com/SANS3R66/roblox-2016-source-code
