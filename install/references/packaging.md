# Packaging on Linux

Pick one primary format.

| Format | Use when | Tool |
|---|---|---|
| AppImage | Single-file, runs on most distros, easiest to share | `linuxdeploy`, `appimagetool`, `electron-builder` |
| Flatpak | Sandboxed, works on KDE/GNOME software centers | `flatpak-builder`, manifest YAML, Flathub |
| .deb | Debian / Ubuntu | `dpkg-deb`, `cargo-deb`, `cpack` |
| .rpm | Fedora / openSUSE | `rpmbuild`, `cargo-generate-rpm` |
| Arch PKGBUILD | Arch / Manjaro | `makepkg` |
| Tarball + install.sh | Simple fallback | `tar`, `install` |

## .desktop template

```
[Desktop Entry]
Type=Application
Name=<App Name>
Exec=<binary> %U
Icon=<icon-name>
Categories=<Utility;>
Terminal=false
StartupWMClass=<app-id>
```

Install to `~/.local/share/applications/`, icon to `~/.local/share/icons/hicolor/<size>/apps/`.

## Checks before delivering

- `ldd <binary>` shows no missing libs
- App starts on both Wayland and X11 (if testable)
- Icon and name appear in the app menu
- Config and data go to XDG dirs
