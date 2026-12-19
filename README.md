# Minimap V2 Ecosystem

Native application ecosystem for map collection and synchronization.

## Platforms
- Windows Desktop (WPF)
- Windows Server (ASP.NET Core)
- Android Phone (Kotlin + Jetpack Compose)
- Wear OS Watch (Kotlin + Compose for Wear OS)
- ESP32 Firmware (C/C++ with ESP-IDF)

## V2.0 Milestone
- Native Windows server and desktop
- Windows installer (Inno Setup)
- Shared data models and synchronization specifications
- Automated build scripts

## V2.1-V2.5 Implementations
- GIS collection engine with Wisconsin data sources
- Map tile creation and offline MBTiles packages
- Windows map rendering and layer controls
- Native Android GPS/compass/pins/trails/offline maps
- Native Wear OS GPS/compass/map interface/pins/trails

## Build Scripts
- `build-windows.ps1` - Windows Desktop + Server
- `build-server.ps1` - Server only
- `build-desktop.ps1` - Desktop only
- `build-android.ps1` - Android application
- `build-wearos.ps1` - Wear OS application
- `build-esp32.ps1` - ESP32 firmware
- `build-all.ps1` - Complete orchestration

## Installation
- Windows: Run `MinimapSetup.exe`
- Android: Install `Minimap-Android.apk`
- Wear OS: Install `Minimap-WearOS.apk`
- ESP32: Flash `minimap-esp32.bin` using ESP-IDF

## Repository Structure
```
/release/windows     - MinimapSetup.exe, MinimapServerSetup.exe, executables
/release/android     - Minimap-Android.apk (release)
/release/wearos     - Minimap-WearOS.apk (release)
/release/firmware   - minimap-esp32.bin (compiled firmware)
/src/Shared         - Shared data models used across all platforms
/src/Windows        - Desktop (WPF) and Server (ASP.NET Core) source
/src/Android        - Kotlin source for Android phone
/src/WearOS         - Kotlin source for Wear OS
/src/ESP32          - Firmware source (when toolchain available)
```

## Quick Start
1. Download `MinimapSetup.exe` and run installer
2. Install `Minimap-Android.apk` on phone
3. Install `Minimap-WearOS.apk` on compatible watch
4. Flash `minimap-esp32.bin` to ESP32 hardware
5. Begin collecting maps and synchronizing across devices
```
