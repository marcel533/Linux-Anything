# Platform API equivalents (to Linux)

| Original | Linux equivalent |
|---|---|
| Windows registry | Config file in `$XDG_CONFIG_HOME/<app>/` (TOML/JSON), or GSettings / KConfig |
| `%APPDATA%`, `%LOCALAPPDATA%` | `$XDG_CONFIG_HOME` (~/.config), `$XDG_DATA_HOME` (~/.local/share) |
| `~/Library/Application Support` | `$XDG_DATA_HOME` |
| `C:\` paths, `\` separators | `/` and platform path APIs (`std::path`, `os.path`, `pathlib`) |
| Win32 windows/GDI | GTK4, Qt, SDL2, or toolkit already used |
| DirectX | Vulkan / OpenGL / wgpu |
| Metal | Vulkan / wgpu |
| WASAPI / CoreAudio | PipeWire / PulseAudio / ALSA (cpal, miniaudio, SDL2) |
| System tray (Win/mac) | StatusNotifierItem (`libayatana-appindicator`, KDE native) |
| Notifications | `org.freedesktop.Notifications` (libnotify) |
| File dialogs | `xdg-desktop-portal` FileChooser (or toolkit dialogs) |
| Global hotkeys | Wayland: GlobalShortcuts portal; X11: XGrabKey. Wayland has restrictions, tell the user |
| Clipboard | `wl-clipboard` / X11 selections via toolkit |
| Screen capture | PipeWire + xdg-desktop-portal ScreenCast |
| Autostart (Run key / LaunchAgent) | `~/.config/autostart/<app>.desktop` or systemd user unit |
| Windows services / launchd | systemd (user) unit |
| Auto-update | Package manager, Flatpak, or AppImageUpdate |
| `ShellExecute` / `open` | `xdg-open` |
| COM / ActiveX | D-Bus, or library replacement |
| Credential store / Keychain | libsecret (Secret Service API) |
| Registry file associations | `.desktop` MimeType + shared-mime-info |
| .exe / .dll | ELF binaries / `.so` |
| Code signing | Optional on Linux; sign packages (GPG) if distributing |
