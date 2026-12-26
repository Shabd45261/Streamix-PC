# Streamix PC

Windows desktop build of Streamix, the three-profile media app. Version **1.1.3** (build `1.1.3+288`).

- Full source: https://github.com/Shabd45261/Streamix
- Installer: `StreamixSetup.exe` - native NSIS installer; installs to `%LOCALAPPDATA%\Streamix`, creates desktop/Start Menu shortcuts, registers an uninstaller and starts the app. Script: `installer/Streamix.nsi`.
- Uninstall keeps your settings by default and asks whether to also delete app data (%APPDATA%\com.streamix\Streamix).
- Portable build: `Streamix-windows-latest.zip` - extract it and run `Streamix.exe`.
- Windows runner configuration: `windows/` (includes the native `streamix/window` fullscreen channel in `windows/runner/flutter_window.*`)
- Build helper: `windows/build_windows.ps1` (run from the full Flutter project)

## CloudStream extensions

Both packages ship the extension runtime in `exthost\`:

- `exthost\streamix-exthost.jar` — the Kotlin/JVM CloudStream extension host
- `exthost\runtime\` — a trimmed Java 17 runtime

No Java installation is required. Open **Settings → Extensions** to add a
repository (URL, shortcode or the CloudStream wiki index), install `.cs3`
extensions, and pick the active provider per profile from the Home screen
provider button. This is the same `.cs3` format Android uses.

## Screenshots

<p>
  <img src="snippets/pc/pc-1.jpg" width="420" alt="PC screenshot 1" />
  <img src="snippets/pc/pc-2.jpg" width="420" alt="PC screenshot 2" />
  <img src="snippets/pc/pc-3.jpg" width="420" alt="PC screenshot 3" />
  <img src="snippets/pc/pc-4.jpg" width="420" alt="PC screenshot 4" />
  <img src="snippets/pc/pc-5.jpg" width="420" alt="PC screenshot 5" />
</p>

## Requirements

- Windows 10/11 x64
- For building from source: Visual Studio 2022 Build Tools with the **Desktop development with C++** workload (MSVC, Windows SDK, CMake and Ninja), Flutter 3.44+, and JDK 17 to build the extension host.

## Build from source

Clone the main repository, build the extension host once, then build the app:

```powershell
cd streamix_flutter\desktop_ext_host
.\gradlew.bat fatJar
jlink --add-modules java.base,java.logging,java.xml,java.naming,java.sql,java.desktop,java.net.http,jdk.unsupported,jdk.crypto.ec,jdk.zipfs --strip-debug --no-header-files --no-man-pages --compress=2 --output runtime
cd ..
powershell -ExecutionPolicy Bypass -File windows\build_windows.ps1
```

`build_windows.ps1` runs `flutter build windows --release`, copies the jar and
runtime into `Release\exthost\`, and zips the runnable folder. The NSIS installer
is built from `installer\Streamix.nsi` with `makensis`.

## Updates

The app checks the latest release of this repository on Windows and offers the
best matching asset: `StreamixSetup.exe` first, then any `.exe`, `.msix` or
`.zip`. Settings → About also has a manual **Check for updates** button. Publish
a release with a higher version tag (for example `v1.1.2-pc`) to trigger the
in-app prompt.

## 1.1.2 highlights

- No ads anywhere.
- CloudStream `.cs3` extensions run end-to-end on Windows with a bundled JVM host and runtime.
- Add to Library on every movie/series detail page, with a working Library.
- Fullscreen now covers the Windows taskbar; player controls show on mouse move and auto-hide.
- Player opens immediately with loading, retry and source fallback states.
- Settings → Extensions shows runtime errors, supports reload, and adds repositories with busy/feedback states.
- Settings → About shows the real version (`1.1.2+287`) and checks for updates manually.
