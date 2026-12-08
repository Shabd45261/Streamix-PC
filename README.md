# Streamix PC

Windows desktop build of Streamix, the three-profile media app.

- Full source: https://github.com/Shabd45261/Streamix
- Installer: `StreamixSetup.exe` - installs to `%LOCALAPPDATA%\Streamix`, creates a desktop shortcut and starts the app.
- Portable build: `Streamix-windows-latest.zip` - extract it and run `Streamix.exe`.
- Windows runner configuration: `windows/`
- Build helper: `windows/build_windows.ps1` (run from the full Flutter project)

## Requirements

Visual Studio 2022 Build Tools with the **Desktop development with C++** workload
(MSVC, Windows SDK, CMake and Ninja).

## Build from source

Clone the main repository, then:

```powershell
cd streamix_flutter
flutter build windows --release
```

or run `windows\build_windows.ps1` to build and zip the release folder.

## Updates

The app checks the latest release of this repository on Windows and offers the
matching `.exe`, `.msix` or `.zip` asset. Publish a release with a higher version
tag (for example `v1.0.1-pc`) to trigger the in-app prompt.
