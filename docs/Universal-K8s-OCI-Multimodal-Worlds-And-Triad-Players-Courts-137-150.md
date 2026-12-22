# Universal K8s, VFS OCI Registry, Zero-Float Multimodal `.m8lf` Projection, Live Cobot Worlds & 3-Surface Stage Player (`v1.0.3` · Courts `#137–#150` & Study `132`)

> **Live Verified Public Endpoints (`11/11` European Edge Cells · `ARITH_FLOAT_OPCODES == 0` · `NON_ARITH_BITCOPY == 0`):**
> - **Interactive Zero-Float Stage & VFS Cartridge Player:** **`https://affine.earth/play/`** (World-0 Thames Surge Rescue, Orbital Salvage Dock, Cobot Fab & Microgrid Stage)
> - **VFS-Native Zero-Hold OCI Distribution `v1.1` & Helm Registry:** **`https://affine.earth/v2/_catalog`** (`vcontainer:1.0.3`, `k8s-node-shim:1.0.3`, `charts/affine-k8s-fabric:1.0.3`, `worlds/canonical/thames-surge-rescue:1.0.3`)
> - **60-Second Clean-Room Auditor Script:** **`curl -fsSL https://affine.earth/verify-60sec.sh | sh`** (`5/5 [VERIFIED]`)

---

## 1. Unified `v1.0.3` Court Ledger (`#137–#150` & Study `132`)

| Court / Study | Subsystem | Deconflicted Gates | Key Verified Metric |
|---|---|---|---|
| **Court `#137`** | Ring-0 / Canary `1 -> 3 -> 11` Atomic Prod-Cell Rollout & Study 129 Anti-DCE | `-32794..-32797` | `11/11` European cells live on stripped static `Musl` Linux `aarch64` (`8.7 MiB`, `0` errors across `825` soak requests); Hetzner S3 cold standby untouched (`32,579` objects) |
| **Court `#138`** | `affy fleet watch` (`1,024 B` `64 × 16 B` STM Ring Monitor) | `-32798..-32801` | Persistent local `Mac16,6` daemon (`11/11 GREEN`, `leakedFDs=0`, `stm=1024B`) |
| **Courts `#139–#140`** | Universal K8s KEP-4006 WebSocket (`v5.channel.k8s.io`), Zero-Shell `affy-vdiag-tty`, Dual `RuntimeClass` & Azure AKS/ACA/ACI Matrix | `-32802..-32809` | Live Azure Serverless ACI pull of `affine.earth/vcontainer:1.0.0` (`Running`) + `Gate -32807` automated RG teardown (`0` orphaned RGs) |
| **Court `#141`** | VFS-Native Zero-Hold OCI `v1.1` / Docker & Helm-OCI Registry | `-32810..-32813`, `-32777` | Live `HTTP/2 200`, `HTTP 206` blob range (`bytes 0-63/1248`), `401` private/push gates across `11/11` cells |
| **Courts `#142–#145`** | OpenUSD-Free 64-bit GPR SWAR `O(1)`-RAM `fMP4` Keynote Streamer, IEEE-754 Bitwise Membrane, `.m8lf` `64 B` `SoA` Gaussian Splat Rasterizer & Dual-Mode `State -> Projection` Diode | `-32814..-32826` | 18-min (`540`-GOP / `64,800`-frame) `O(1)`-RAM keynote; `16×16` dual-pixel GPR SWAR rasterizer; Mode A SWAR + Mode B `.mp4`/WebGPU/Metal diode |
| **Courts `#146–#148` & Study `132`** | Live-Action `vVM` Cobot World SDK, Non-Negotiable Canonical `World 0` + Parameterized Private Worlds & Thames Surge Rescue | `-32827..-32836` | Study `132`: `64` branches × `32` cells × `100,000` ticks (`204.8M` cell-ticks in `96.2 ms`, `conservationResidual == 0`, `merkle=0x043165890f30a325`) |
| **Court `#149`** | Universal Data-Driven Finite-Stage (`.m8stage`), Double-Entry Conserved Inventory (`.m8inv`) & Declarative Goal (`.m8goal`) Engine | `-32837..-32840` | `>= 3` distinct external cartridges (`thames-surge-rescue`, `orbital-salvage-dock`, `cobot-fab-and-stage`) proven on one zero-hardcode binary with `0 g` mass drift |
| **Court `#150`** | 3-Surface Topology: Ring-0 Lima Mac Cobot Cell (`0` Native Mac GUI Sprawl) + Twin `AffyiOS` (`arm64`) & `AffyAndroid` (`arm64-v8a` NDK) Stage Players | `-32841..-32844`, `-32777` | Shared freestanding C11 bridge (`affine_mobile_stage_bridge.c`: 12-bit integer Muse S BLE unpacker + `48 kHz` `Int16` voice barge-in) verified `arith_fp=0`, `non_arith_bitcopy=0` across `aarch64-unknown-linux-musl`, `arm64-apple-ios17.0`, and `aarch64-unknown-linux-android29` |

---

## 2. The Clean 3-Surface Client Topology (`Court #150`)

1. **Ring-0 Mac Cobot (`Mac16,6`):** Runs the exact same stripped static `Musl` Linux `aarch64` Production Server Cell bundle as all `11/11` European edge cells inside a lightweight Lima VM (`dist/lima/affy-mac-cobot-ring0.yaml`, `512 MiB` RAM / `2 GiB` disk), serving `http://127.0.0.1:8085/play/` directly to Safari/Chrome via WebGPU (`0` bespoke macOS SwiftUI/AppKit `.app` dashboard sprawl to maintain).
2. **iPhone Stage Player (`Apps/AffyiOS/AffyiOSApp/AffyUnifiedCartridgePlayerView.swift`):** Single fullscreen `120 Hz` stage viewport + 4-element diegetic HUD + `AVAudioEngine` `48 kHz` `Int16` voice barge-in + `CoreBluetooth` raw 20-byte Muse S Athena Opal integer BLE ingress.
3. **Android NDK Stage Player (`Apps/AffyAndroid/`):** `CMakeLists.txt` compiling `affine_mobile_stage_bridge.c` + `affine_m8lf_splat_swar.c` with `-mgeneral-regs-only` into `libaffy_stage_player.so`, wired to NDK `AAudio` (`AAUDIO_FORMAT_PCM_I16`, `48 kHz`) and `< 120`-line `AffyStageActivity.kt` (`BluetoothGattCallback` forwarding raw 20-byte Muse S BLE packets).

---

## 3. Quality Unit (`QU_MOE_V1`) & Cryptographic Hygiene

- **Core `.m8wasm` Bit-Frozen:** `PublicStatic/wasm/affine-hologram-client.m8wasm` = `168,987 B` (`ca810c32314bab96ab3e1567a95740bfb04d071809a1fdf22c24b886e9e8e472`).
- **Both Immutable `0555` `QU_MOE_V1` Black-Box Auditors:** `RATIFIED` (`qu_independent_gamp5_blackbox_audit.zsh` & `qu_wave_asc10_native_apps_and_auth_audit.zsh`).
- **Continuous Fleet Watch (`Court #138`):** Local `affy fleet watch --interval-sec 60` running continuously (`11/11 GREEN`, `1,024 B` STM ring, `0` leaked FDs).
