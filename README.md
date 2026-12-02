# Low-VRAM Launcher

| Project | Description |
| --- | --- |
| **[Low-VRAM Launcher](https://github.com/dnlmksd-gif/low-vram-launcher)**<br><sub>Windows batch · GPL-3.0-or-later · Windows</sub> | Direct launcher for an existing Mode 5-2 installation. Applies the Series S, DLSS Performance and local write-hook preset using the user's installed runtime. |

## Requirements

- An existing local installation with its own title executable and a compatible Mode 5-2 runtime named `victory-unified-hooks-render.exe`.
- A DLSS-capable NVIDIA GPU and the local Streamline files `sl.interposer.dll`, `sl.common.dll`, `sl.dlss.dll` and `nvngx_dlss.dll`.

This repository contains the batch script, documentation and license. The reference Mode 5-2 runtime tested on an RTX 4060 Laptop GPU had SHA-256 `B4595C363F1C1E0211D259BEEFA3F82E77E6AFCCE6D6D8FFAACDF7D94F5984BA`.

## Usage

Place [the launcher](Low-VRAM%20Launcher.cmd) beside your title executable. Double-click the script to play. The directory layout is

```text
Your local game folder/
  game_scarlett_master.exe
  Low-VRAM Launcher.cmd
  VIctory-NVIDIA/
    victory-unified-hooks-render.exe
    Streamline/
    Cache-Unified-Hooks-Render/
    Data/
```

Use `--check` for a binding check before launching gameplay. From Command Prompt in the local game folder, run

```bat
"Low-VRAM Launcher.cmd" --check
```

Check output goes to `VIctory-NVIDIA\Logs\mode-5-2-standalone-check.log`. Normal runs log to `mode-5-2-standalone.log` in the same folder. The launcher uses the existing Mode 5-2 cache and save directories. F1 relaunches through this same script.

## Preset

| Area | Configuration |
| --- | --- |
| Resolution and timing | Series S, DLSS Performance, 540p internal to 1080p output by default, 30 FPS target, frame generation off |
| CPU writes | `VICTORY_COPY_BESIDE=1` and `VICTORY_STORE_BESIDE=1` |
| Texture staging | One Mip Drop for eligible textures, held levels, upload staging packing and timed indexed-texture work |
| Budget and descriptors | 94% dedicated and 96% shared texture-admission settings, descriptor queue removal batching |

The default preset targets 30 FPS. Observed performance varies with the scene, hardware and cache state. The binding check confirmed zero missing imports on the reference installation.

## Credits

- The reference runtime is a local binding-safe build based on VIctory-NVIDIA `v2026.11.28.01` (`63b902fe1720a5188ee79d94a88c8de0470f6349`).
- The local preset draws on the Yaekai Scarlett 3070 Mip Drop work, Bygone's descriptor batching design and SteelLegendVI's shared-memory admission check.
- Runtime shader and rendering fixes belong to their original authors. The launcher source is distributed under the [GPL-3.0-or-later license](LICENSE).

## 繁體中文

把 `.cmd` 放到既有遊戲根目錄並雙擊。腳本沿用當地的 5-2 執行檔、Streamline、快取及存檔。用 `--check` 可先做匯入綁定檢查。預設為 Series S、DLSS Performance、30 FPS 目標與本機記憶體寫入 Hooks。
