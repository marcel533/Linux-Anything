# Source type to Linux strategy

| Source | Best strategy | Notes |
|---|---|---|
| Electron / Node | Rebuild with electron-builder for linux (AppImage, deb) | Fix `process.platform` branches, tray, auto-update, native modules (`node-gyp`) |
| Tauri / Rust | `cargo tauri build` | Needs `webkit2gtk`, `libayatana-appindicator` |
| Rust (egui, iced, bevy) | `cargo build --release` | Check `cfg(windows)` blocks, add `cfg(target_os = "linux")` |
| Godot | Export template for Linux/X11 | Check OS.* calls, shell commands, paths |
| Unity | Linux build target | Replace Windows-only plugins (`.dll`) |
| Unreal | Linux target + toolchain | Large; check platform plugins |
| Qt / C++ / CMake | Build with CMake on Linux | Replace WinAPI calls, `windows.h` |
| .NET Framework (WinForms/WPF) | Port to modern .NET + Avalonia/MAUI alternative, or Wine | WPF has no native Linux; Avalonia is the closest |
| .NET modern | `dotnet publish -r linux-x64` | Check P/Invoke into Win32 |
| Java / Kotlin JVM | Run on JVM | Check native libs, file paths |
| Python | Run as is, package with PyInstaller / briefcase | Check `win32api`, `winreg`, paths |
| Flutter | `flutter build linux` | Replace platform channels |
| Win32 / C++ native (source) | Port with SDL2/GTK/Qt + Linux APIs | See equivalents.md |
| Windows .exe (no source) | Wine / Proton / Bottles | Compat layer, state it clearly |
| macOS app (source, Swift/ObjC) | Port UI to GTK/Qt; logic to Swift on Linux or rewrite | AppKit has no Linux equivalent |
| macOS .app (no source) | Usually not runnable; look for alternatives | Say so honestly |
| Android APK / source | Waydroid for run-as-is; for native, rebuild UI with Flutter/Kotlin Multiplatform/Qt | Needs Google services check |
| iOS app | Rewrite UI layer; keep logic | No runtime layer exists |
| Web app | Wrap with Tauri / Electron, or serve locally | PWA install also works |
| Browser extension | Works in Linux browsers as is | Check native messaging host paths |
