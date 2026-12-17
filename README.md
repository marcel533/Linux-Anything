<p align="center"><img src="logo.svg" width="160" alt="Linux-Anything logo"></p>

# Linux-Anything

An AI agent skill that makes apps run natively on Linux. It reads the app, lists its features, ports or packages it, and checks the result against that list.

## Install

### AI coding tools

Works with Claude Code, Codex, Cursor, GitHub Copilot, Gemini CLI and OpenCode (Linux and macOS).

```bash
git clone https://github.com/marcel533/Linux-Anything
sh Linux-Anything/install/install.sh
```

Then restart your tool.

### Any other AI (ChatGPT, Gemini, Claude chat, local models)

Upload [`PROMPT.md`](PROMPT.md) or paste its content into the chat, then add your app's code or describe the app. A chat without code execution can plan and write the port, but cannot build or test it.

## Use

Open your app's folder in your AI tool and ask, for example:

- "Use linux-anything to port this app to Linux."
- "Make this Electron app an AppImage."
- "Run this Windows program on Linux."

## What it does

1. **Identify** the app and what it is built with.
2. **Inventory** every feature and function in `LINUX_PORT.md`.
3. **Choose** a strategy: build as is, adapt a cross-platform runtime, compatibility layer, native port or rewrite.
4. **Port** platform-specific code, with XDG paths and Wayland and X11 support.
5. **Package** it with `build.sh`, `run.sh`, a `.desktop` file, an icon and an AppImage, Flatpak, .deb or .rpm.
6. **Verify** each feature and report what works, what is partial and what is blocked.

## Checks

- **Before porting:** looks for blockers such as kernel drivers, anti-cheat or DRM, using ProtonDB and WineHQ where possible.
- **Architectures:** x86_64 by default, ARM64 on request.
- **After packaging:** tests on a clean system where possible and says so if it could not.

## Supported sources

Electron, Tauri, Rust, Godot, Unity, Unreal, Qt, .NET, Java, Python, Flutter, Windows, macOS, Android, iOS, web apps and browser extensions.

Not everything can be ported natively. Some Windows and Android apps need Wine or Waydroid, iOS apps need a new interface, and closed-source macOS apps usually cannot run.

## Closed-source apps

No source code? Use [REA (Reverse Engineer Anything)](https://github.com/morluto/rea) ([rea.tools](https://rea.tools/)) to analyze the app's binaries, JavaScript bundles, APKs or .NET assemblies. It helps your AI find out what each feature does, so you can add it to `LINUX_PORT.md` and rebuild it on Linux.

```bash
npx rea-agents setup
```

Restart your AI tool afterwards. REA needs Node.js, and native binaries also need Hopper, Ghidra or IDA. Only analyze software you own or are allowed to examine, and check its license first.

## Files

| File | Content |
|---|---|
| `install/install.sh` | Installer |
| `PROMPT.md` | Everything in one file, for AIs without skill support |
| `install/SKILL.md` | Workflow and rules |
| `install/references/strategies.md` | Strategy per app type |
| `install/references/equivalents.md` | Linux replacements for platform APIs |
| `install/references/packaging.md` | Package formats |
| `LICENSE` | MIT license |

## License

[MIT](LICENSE)
