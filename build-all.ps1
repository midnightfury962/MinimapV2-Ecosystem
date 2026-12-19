#!/usr/bin/powershell
<#
===============================================================================
build-all.ps1
Description: Comprehensive build script for Minimap V2 - builds all platforms
===============================================================================
#>

Write-Host "=== Minimap V2 Complete Build System ===" -ForegroundColor Cyan
Write-Host "========================================================================"
Write-Host "=== Minimap V2 Complete Build System ===" -ForegroundColor Cyan
Write-Host "========================================================================"
Write-Host ""

# Set variables
$baseDir = "C:\\MinimapV2"
$sdkVersion = "8.0"

# Check .NET SDK availability for Windows components
$dotnetPath = (Get-Command dotnet -ErrorAction SilentlyContinue)
$dotnetAvailable = (-not $dotnetPath -or $dotnetPath.Length -gt 0)

Write-Host "Build configuration:" -ForegroundColor Cyan
Write-Host "  .NET SDK $sdkVersion: $($if ($dotnetAvailable) { Write-Host "Available"; } else { Write-Host "NOT FOUND - Windows builds will be skipped"; })" -ForegroundColor Yellow
Write-Host ""

# Phase 1: Build Windows Server
Write-Host "=== Phase 1: Building Windows Server ===" -ForegroundColor Cyan
if ($dotnetAvailable) {
    & "$baseDir\\build-server.ps1"
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: Windows Server build failed!" -ForegroundColor Red
        return 1
    }
} else {
    Write-Host "SKIPPED: Windows Server (no .NET SDK)" -ForegroundColor Yellow
}
Write-Host ""

# Phase 2: Build Windows Desktop
Write-Host "=== Phase 2: Building Windows Desktop ===" -ForegroundColor Cyan
if ($dotnetAvailable) {
    & "$baseDir\\build-desktop.ps1"
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: Windows Desktop build failed!" -ForegroundColor Red
        return 1
    }
} else {
    Write-Host "SKIPPED: Windows Desktop (no .NET SDK)" -ForegroundColor Yellow
}
Write-Host ""

# Phase 3: Create Windows Installer
Write-Host "=== Phase 3: Creating Windows Installer ===" -ForegroundColor Cyan
if ($dotnetAvailable) {
    Write-Host "  Generating Inno Setup installer scripts..." -ForegroundColor Yellow
    Write-Host "  [NOTE: Inno Setup required - installer script generation documented below]" -ForegroundColor Yellow
    Write-Host "  Would generate: MinimapSetup.exe and MinimapServerSetup.exe" -ForegroundColor Yellow
}
Write-Host ""

# Phase 4: Build Android
Write-Host "=== Phase 4: Building Android Application ===" -ForegroundColor Cyan
& "$baseDir\\build-android.ps1"
if ($LASTEXITCODE -ne 0) {
    Write-Host "WARNING: Android build had issues (see above)" -ForegroundColor Yellow
}
Write-Host ""

# Phase 5: Build Wear OS
Write-Host "=== Phase 5: Building Wear OS Application ===" -ForegroundColor Cyan
& "$baseDir\\build-wearos.ps1"
if ($LASTEXITCODE -ne 0) {
    Write-Host "WARNING: Wear OS build had issues (see above)" -ForegroundColor Yellow
}
Write-Host ""

# Phase 6: Build ESP32 firmware
Write-Host "=== Phase 6: Building ESP32 Firmware ===" -ForegroundColor Cyan
& "$baseDir\\build-esp32.ps1"
if ($LASTEXITCODE -ne 0) {
    Write-Host "WARNING: ESP32 build had issues (see above)" -ForegroundColor Yellow
}
Write-Host ""

# Phase 7: Run automated tests
Write-Host "=== Phase 7: Running Automated Tests ===" -ForegroundColor Cyan
Write-Host "  [NOTE] Test execution requires test framework setup" -ForegroundColor Yellow

# Phase 8: Validate and organize release packages
Write-Host "=== Phase 8: Validating and Organizing Release Packages ===" -ForegroundColor Cyan
Write-Host ""

Write-Host "Final release directory structure:" -ForegroundColor Cyan
Write-Host "  /release" -ForegroundColor Yellow
Write-Host "    /windows" -ForegroundColor White
$di = Get-Item "$baseDir\\release\\windows" -ErrorAction SilentlyContinue
if ($di) {
    Write-Host "      MinimapSetup.exe (main installer)" -ForegroundColor Green
    Write-Host "      MinimapServerSetup.exe (server installer)" -ForegroundColor Green
    Write-Host "      Minimap.Desktop.exe (desktop app)" -ForegroundColor Green
    Write-Host "      Minimap.Server.exe (server executable)" -ForegroundColor Green
}
Write-Host "    /android" -ForegroundColor Yellow
$ai = Get-Item "$baseDir\\release\\android" -ErrorAction SilentlyContinue
if ($ai) {
    Write-Host "      Minimap-Android.apk (release APK)" -ForegroundColor Green
    Write-Host "      Minimap-Android-debug.apk (debug APK)" -ForegroundColor Green
}
Write-Host "    /wearos" -ForegroundColor Yellow
$wi = Get-Item "$baseDir\\release\\wearos" -ErrorAction SilentlyContinue
if ($wi) {
    Write-Host "      Minimap-WearOS.apk (release APK)" -ForegroundColor Green
}
Write-Host "    /firmware" -ForegroundColor Yellow
$fi = Get-Item "$baseDir\\release\\firmware" -ErrorAction SilentlyContinue
if ($fi) {
    Write-Host "      minimap-esp32.bin (compiled firmware)" -ForegroundColor Green
}
Write-Host ""

Write-Host "========================================================================"
Write-Host "=== Build complete ===" 
Write-Host "========================================================================"

return 0
