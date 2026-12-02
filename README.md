# Low-VRAM Launcher

| Project | Description |
| --- | --- |
| **[Low-VRAM Launcher](https://github.com/NPLD-7763/low-vram-launcher)**<br><sub>Windows batch · GPL-3.0-or-later · Windows</sub> | Windows launcher for an existing VIctory installation with an NVIDIA 8 GB preset. Applies Series S, DLSS Performance and local memory-write hooks. |

## Requirements

- An existing local installation with its own title executable and a compatible VIctory runtime named `victory-unified-hooks-render.exe`.
- A DLSS-capable NVIDIA GPU and the local Streamline files `sl.interposer.dll`, `sl.common.dll`, `sl.dlss.dll` and `nvngx_dlss.dll`.

This repository contains the batch scripts, documentation and license. The reference runtime tested on an RTX 4060 Laptop GPU had SHA-256 `B4595C363F1C1E0211D259BEEFA3F82E77E6AFCCE6D6D8FFAACDF7D94F5984BA`.

## Usage

### v2026.12.03 · 2048 MiB preset

Copy both Windows batch files to the game folder, beside your existing title executable. If upgrading, replace the existing main script and put the new 2048 MiB shortcut beside it. The shortcut calls the main script. Both share the same renderer, saves, shader cache and DLSS settings.

| Entry point | What it starts |
| --- | --- |
| [Low-VRAM Launcher.cmd](Low-VRAM%20Launcher.cmd) | Press **1** for the default render-target reserve or **2** for 2048 MiB. After five seconds the default starts. |
| [Low-VRAM Launcher - 2048 MiB.cmd](Low-VRAM%20Launcher%20-%202048%20MiB.cmd) | Starts the 2048 MiB preset immediately. |

The reserve is the headroom the texture uploader leaves for render targets. The reference renderer defaults to 3072 MiB and honors a value inherited from the calling environment. Selecting 2048 sets only `VICTORY_CARD_ROOM_FOR_TARGETS_MB=2048` for rendering. F1 relaunches the selected preset.

```text
Your local game folder/
  game_scarlett_master.exe
  Low-VRAM Launcher.cmd
  Low-VRAM Launcher - 2048 MiB.cmd
  VIctory-NVIDIA/
    victory-unified-hooks-render.exe
    Streamline/
    Cache-Unified-Hooks-Render/
    Data/
```

From Command Prompt, use an explicit option to skip the menu. Add `--check` to check import bindings before playing.

```bat
"Low-VRAM Launcher.cmd" --default
"Low-VRAM Launcher.cmd" --2048
"Low-VRAM Launcher.cmd" --check
"Low-VRAM Launcher - 2048 MiB.cmd" --check
```

| Preset | Play log under `VIctory-NVIDIA\Logs` | Binding-check log |
| --- | --- | --- |
| Default | `low-vram-launcher.log` | `low-vram-launcher-check.log` |
| 2048 MiB | `low-vram-launcher-2048.log` | `low-vram-launcher-2048-check.log` |

### Local gameplay check

On an RTX 4060 Laptop GPU with 8 GB VRAM, two paired runs used copies of the same save and cache and replayed the same 18 seconds of alley movement. The share of texture-slot visits deferred for memory headroom fell from **86.50% to 77.35%** in the first pair and from **85.48% to 69.77%** in the second. The crates showed more surface detail at 2048 MiB, although the camera angles differed. The FPS change varied between runs. The 2048 MiB run in the second pair still had a **1.23-second frame after movement stopped**. Both installed launchers passed their binding checks with zero missing imports.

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

升級時，將兩個 `.cmd` 放在遊戲執行檔旁，並用新版取代原本的 `Low-VRAM Launcher.cmd`。雙擊正式入口後，按 **1** 或等五秒使用預設（通常為 3072 MiB），按 **2** 選 2048 MiB。雙擊 `Low-VRAM Launcher - 2048 MiB.cmd` 可直接啟動 2048 MiB。

2048 MiB 是貼圖上傳時留給渲染目標的預算。兩種模式共用既有存檔、著色器快取和 DLSS 設定。可加上 `--check` 檢查綁定並在 `VIctory-NVIDIA\Logs` 查看對應日誌。兩輪本機巷道測試都觀察到貼圖延後率下降，幀率增幅則因測試而異。
