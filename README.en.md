# EplStudio

**A visual desktop development tool with a Chinese-first scripting language** — write scripts in Chinese, drag controls to build the UI, and compile to a Windows app in one click.

[![Latest release](https://img.shields.io/github/v/release/sfgzs/EplStudio?label=latest&color=%232563eb)](https://github.com/sfgzs/EplStudio/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/sfgzs/ElpStudio/total?label=downloads&color=%2316a34a)](https://github.com/sfgzs/ElpStudio/releases)
[![Platform](https://img.shields.io/badge/Windows-10%20%2F%2011%20x64-0078d4)](#download-and-install)
[![UI languages](https://img.shields.io/badge/UI%20languages-%E4%B8%AD%E6%96%87%20%C2%B7%20English%20%C2%B7%20Bahasa-16a34a)](#ui-languages)
[![Toolbox](https://img.shields.io/badge/toolbox-73%20control%20types-7c3aed)](#capabilities)
[![Samples](https://img.shields.io/badge/samples-123%20projects-f97316)](#learning-samples-123)
[![License](https://img.shields.io/badge/license-free%20for%20personal%20%26%20commercial-eab308)](#license)

[Official website (English)](https://ssbi.cn/en.html) · [Latest release](https://github.com/sfgzs/ElpStudio/releases/latest) · [Changelog](CHANGELOG.md) · [Scoop bucket](https://github.com/sfgzs/scoop-bucket) · [Installation guide](https://ssbi.cn/guide.html#en)

<p align="center">
  <img src="docs/images/ui-en.png" alt="EplStudio main window in English" width="920">
</p>

> This repository publishes **runnable installers and update packages only** — no source code.
>
> [中文](README.md) · [Bahasa Indonesia](README.id.md)

---

## Contents

| Section | What you get |
| --- | --- |
| [What it is](#what-it-is) | Positioning, trade-offs, how it differs from web low-code |
| [Download and install](#download-and-install) | Current release links, installer / portable / Scoop, SHA-256 |
| [UI](#ui) | Four-pane layout, live language switching, designer |
| [Capabilities](#capabilities) | Languages, controls, industrial protocols, debugging, packaging, dual backends |
| [AI assistant](#ai-assistant) | 65 tools, AI form design, edits/builds/publishes for you |
| [Learning samples (123)](#learning-samples-123) | Runnable samples grouped by direction |
| [Updating](#updating) | Built-in self-update and versioning rules |
| [License](#license) | Terms and third-party notices |
| [FAQ](#faq) | SmartScreen, portable build, device connectivity |
| [Feedback](#feedback) | Support center and issue template |

## What it is

EplStudio is an IDE for **industrial automation and desktop tooling**. Its design choices are deliberate:

- **Chinese keywords, no framework knowledge required** — the EPL language uses Chinese identifiers, the UI is drag-and-drop, and build/package is one click.
- **Talks to real devices** — Modbus, Siemens S7, OPC UA, MQTT, EtherNet/IP, serial, CAN and more ship as components; configure them in the property grid.
- **Real Windows binaries** — EPL is transpiled to C# and compiled by Roslyn, producing EXE/DLL output that can be distributed, installed and auto-updated.

It is **not** a browser-based low-code tool: designer, debugger and compiler host all run locally and work offline.

| You get | Instead of |
| --- | --- |
| Standalone EXE / DLL / console app / ASP.NET Core web app | A config file that only opens inside some runtime or browser |
| 73 draggable control types with Chinese event binding | Fixed form templates |
| Breakpoints, stepping, watches, diagnostics with fix hints | “Script failed” and nothing else |
| Self-update plus installer, portable, Scoop and MSIX delivery | Users hunting for new builds themselves |

## Download and install

**Current release: v0.5.3 (2026-12-26)**

| Artifact | Size | Direct link |
| --- | --- | --- |
| **Installer (recommended)** `EplStudio-Setup-0.5.3.exe` | 356.1 MB | [Download](https://github.com/sfgzs/ElpStudio/releases/download/v0.5.3/EplStudio-Setup-0.5.3.exe) |
| **Portable** `EplStudio-0.5.3-win-x64.zip` | 347.9 MB | [Download](https://github.com/sfgzs/ElpStudio/releases/download/v0.5.3/EplStudio-0.5.3-win-x64.zip) |

SHA-256 (check with `Get-FileHash .\EplStudio-Setup-0.5.3.exe -Algorithm SHA256`):

```
EplStudio-Setup-0.5.3.exe        8f1b22d01eb78dbbae64444ee1171aca62f1f6b05090cdb15993b7f6d927b69d
EplStudio-0.5.3-win-x64.zip      29b40756978b02e5c89c250ae0db103ebacbde4af5ccb330d3d33d37f86a2438
```

> The package bundles the .NET runtime, the compiler host, all 73 control implementations, 123 samples and the distribution installer templates for x64 / x86 / arm64 — that is why it is large. Nothing else has to be downloaded after install.

| Option | Steps |
| --- | --- |
| **Installer (recommended)** | Download `EplStudio-Setup-x.y.z.exe` → run → accept license → choose folder → finish. No admin rights; desktop shortcut and uninstall entry are created |
| **Portable** | Download `EplStudio-x.y.z-win-x64.zip` → **extract the whole archive** → run `EplStudio.App.exe` |
| **Auto-update** | In the app: Help → Check for updates → Download and install; files are replaced after exit and the app restarts |
| **Requirements** | Windows 10 / 11 (x64); the .NET runtime is bundled |

Default install folder: `%LOCALAPPDATA%\Programs\EplStudio`. Older versions and pre-releases are on [Releases](https://github.com/sfgzs/ElpStudio/releases).

### Install using the publisher's Scoop bucket

With [Scoop](https://scoop.sh/) and Git installed, run in Windows PowerShell:

```powershell
scoop bucket add eplstudio https://github.com/sfgzs/scoop-bucket
scoop install eplstudio/eplstudio
```

Run `scoop update` and `scoop update eplstudio` to update, or `scoop uninstall eplstudio` to remove. Keep your own projects outside the installation folder. This is a publisher-maintained bucket, not the community Extras bucket. v0.5.0 passed the [live bucket installation, startup and uninstall test](https://github.com/sfgzs/scoop-bucket/actions/runs/51868819351).

The current installer is unsigned. Verify the official source and SHA-256 above, keep Windows security protections enabled and contact support if Windows reports a security warning.

## UI

Four panes by default; every panel can dock, float or hide, and layouts can be saved:

| Area | Purpose |
| --- | --- |
| Left | **Project** tree (sources, forms, resources, references), **resources**, **toolbox** (73 control types in categories) |
| Center | **Visual designer**: drag controls, edit properties, live preview; tabs switch between code pages and form pages |
| Right | **Properties** (search, categories, events) and **document outline** (control tree) |
| Bottom | **Output / console / error list / hints**; double-click a diagnostic to jump to the line |

Non-visual components (timers, comm clients, DB connections) live in a tray below the canvas. Context menus work on the editor, project tree, code tabs and design surface; closing an unsaved page asks save / discard / cancel first.

### UI languages

Switch at **Help → Language** between **简体中文 / English / Bahasa Indonesia** — instantly, no restart:

<p align="center">
  <img src="docs/images/ui-zh.png" alt="中文界面" width="440">
  <img src="docs/images/ui-id.png" alt="Antarmuka Bahasa Indonesia" width="440">
</p>

- Titles, menus, toolbars, panels, buttons and tooltips are re-translated on the fly; the choice is persisted.
- Translations live in `Localization/ui-texts.tsv` (Chinese source / English / Indonesian, one line per string). Unmatched text stays in Chinese — never blank, never garbled.
- Project names and control captions are user content and are not translated.

## Capabilities

| Area | Details |
| --- | --- |
| **Three languages, one project** | EPL (Chinese script), C# and C++ side by side; EPL is transpiled to C# and compiled |
| **Visual designer** | Multi-form, drag-and-drop, property grid, object tree, live preview, align/distribute; canvas up to 4000×4000 with 200% zoom |
| **Toolbox: 73 control types** | Grid, tree, list, chart, trend curve, alarm list, gauge, barcode/QR, numeric spinner, date picker, layout containers, menu/toolbar/status bar, image and media, DB table/view (76 registrations incl. SQLite / MySQL variants) |
| **Industrial comms** | Modbus TCP/RTU/UDP, Siemens S7, OPC UA, Omron FINS, MQTT, EtherNet/IP (CIP), serial, TCP/UDP, WebSocket, CAN, FTP, HTTP proxy |
| **Debugging** | Breakpoints, step over/into/out, call stack, watches, run log, diagnostics with fix hints |
| **Packaging** | One-click EXE / DLL / console / ASP.NET Core web app, plus installer (MSI / Setup) and update package; built-in self-update |
| **Dual backends** | Default .NET WPF output; optional Rust backend that compiles a native EXE via rustc (string, date, SQLite, trend chart and alarm bridges included) |
| **AI assistance** | AI code assistant and AI form designer with 65 tools that edit control properties, build nested layouts, run builds and publish (see below) |
| **Learning samples** | **123** sample projects, from language basics to industrial dashboards, multi-form apps and protocol labs |

Communication parameters can also be driven from code (code wins over the property grid):

```epl
PLC.地址 = "127.0.0.1";
PLC.端口 = 44818;
PLC.超时 = 3000;

如果 PLC.连接() 则
    输出("已连接：" + PLC.读取("D100"))
结束如果
```

Control properties are bilingual too, and anything editable in the designer is readable and writable from code; read-only properties are rejected at compile time:

```epl
编辑框.文本 = "就绪";
按钮.X = 120;
按钮.Tab顺序 = 3;
按钮.启用 = 假;

// Alarm list: tag, message, level, value, limit, unit, time
长整数 编号 = 报警列表.新增报警("DT-01.TEMP.HI", "温度超限", 3, 82.4, 80, "°C", "");
输出("Alarm #" + 编号 + ", unacknowledged: " + 报警列表.未确认数);
```

## AI assistant

Open it from **View → AI assistant** and connect DeepSeek, Tongyi, Zhipu, Kimi, OpenRouter, local Ollama or any OpenAI-compatible API. Keys are DPAPI-encrypted locally and never shipped with projects. It is not just a chat box:

- **65 tools drive the IDE**: read projects and sources, edit the editor, set breakpoints, fold or tidy text, batch-build, publish, check for updates, manage window layouts and connectors.
- **AI form design**: generate controls and nested layouts (Grid / StackPanel / DockPanel / WrapPanel / UniformGrid / Canvas / Border / GroupBox / Expander / ScrollViewer / Viewbox / Frame) with parent containers, tab indices and cycle checks validated.
- **Industrial components configurable**: CIP, OPC UA, TCP, serial, CAN, Modbus, FINS, MQTT, WebSocket, timers, file watchers and DB connections — endpoints and events included; database credentials are never sent to the model.
- **Access modes**: full access / confirm every write / read-only / answer-only, so write actions stay visible in the transcript.

## Learning samples (123)

Open them from **Help → Learning samples**; every sample runs offline:

| Direction | Examples |
| --- | --- |
| Language basics | EPL lessons, numeric/string/date capability labs, exceptions, regex workbench, collections and dictionaries |
| UI design | Multi-form value passing, container layouts, selection and input controls, Frame/Viewbox/Canvas, control property tours |
| Industrial comms | Modbus loopback and frame parsing, S7 / OPC UA read-write, MQTT workbench, WebSocket long connection, CAN, EtherNet/IP |
| Data and business | SQLite ledgers with paging, alarm traceability, OEE and Andon, SPC control charts, recipe batch tracing, energy monitoring |
| Engineering | Update and version management, NuGet usage, tests and diagnostics, layered architecture, release pipeline |
| C# track | Modern syntax, async deep dive, EF Core migrations, local ASP.NET Core APIs, MVVM comparison |

## Updating

Open **Help → Check for updates**: the app downloads and installs new versions for you, keeping your projects and settings.

Versions follow semantic versioning (e.g. `0.5.2`); pre-releases carry a suffix such as `-beta.1` and are not pushed by default. Every release title includes its publish date, so you can see at a glance which build is newer. Full history in [CHANGELOG.md](CHANGELOG.md).

## License

Free for personal and commercial use; **the software you build is yours**. Reverse engineering, resale of the tool, or removing copyright notices is not allowed. Provided "as is", without warranty.

Copyright (C) 2026 EplStudio author (https://github.com/sfgzs). All rights reserved.

- Full text: [LICENSE.txt](LICENSE.txt)
- Third-party notices: `THIRD-PARTY-NOTICES.txt` (AvalonEdit, NetSparkleUpdater, WebView2, NModbus, OPC UA, OpenCvSharp and others)

## FAQ

**Windows says “Windows protected your PC”.**
The installer is currently unsigned, so SmartScreen may warn. Verify the official source and the SHA-256 above, keep Windows protections on, and stop if you see a security warning — the [support center](https://ssbi.cn/support.html#en) can help.

**The portable build will not start / reports missing files.**
Extract the whole zip into one folder; copying only `EplStudio.App.exe` leaves the runtime, compiler host and samples behind.

**“You are up to date” but I want a newer build.**
Download the latest installer from [Releases](https://github.com/sfgzs/ElpStudio/releases) and install over the old one — projects and settings are kept.

**Cannot reach a device.**
Validate the link with a built-in sample first: “Modbus multi-transport test bench” for Modbus, the matching sample for S7 / OPC UA. Check address, port, station / NodeId and firewall. Writes are disabled by default and must be enabled explicitly after you confirm the device is safe.

**Can it build web or console apps?**
Yes. The same project can target Windows desktop (EXE), library (DLL), console and ASP.NET Core web app; the Rust backend covers single-file native programs.

## Feedback

See the [support center](https://ssbi.cn/support.html#en), or open an [issue](https://github.com/sfgzs/ElpStudio/issues) with **version, steps, what happened, screenshot/log**. “Help → Create diagnostics bundle” exports redacted logs.

- Downloads: [Releases](https://github.com/sfgzs/ElpStudio/releases)
- Changelog: [CHANGELOG.md](CHANGELOG.md)
- Install guide: [ssbi.cn/guide.html](https://ssbi.cn/guide.html#en)
