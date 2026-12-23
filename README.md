# Affine.Earth — The Zero-Float Sovereign Compute & Cobot Operating Substrate

![Swift 6.4](https://img.shields.io/badge/Core-Swift_6.4_%2B_C11-orange) ![Zero Float](https://img.shields.io/badge/ARITH__FLOAT__OPCODES-0-brightgreen) ![Boot ISO](https://img.shields.io/badge/Workstation_ISO-12.25_MiB_Multiarch-blue) ![Python](https://img.shields.io/badge/Python_Runtime-0%25-success) ![Courts](https://img.shields.io/badge/Verified_Courts-186_Courts_100%25_cov-blueviolet)

**Pure Swift 6.4 & C11 · `ARITH_FLOAT_OPCODES == 0` (Hardware-Enforced) · `8.7 MiB` Bootable Cloud · `1.75 MiB` Micro-Containers · Bit-Exact Causal Replay Across `ARM64`, `x86_64` & `WebAssembly`**

> **Why This Exists:** Modern AI, simulation, and cloud stacks burn tens of kilowatts on GPU racks, ship gigabyte-scale Linux containers riddled with shell CVEs, and rely on IEEE-754 floating-point approximations that drift across batch sizes and hardware revisions.
>
> **Affine Cobot OS** executes exact rational `M8 = S4 x C4` integer state transitions strictly inside commodity CPU general-purpose registers (`CPACR_EL1.FPEN = 0` on ARM64; `CR0.EM = 1` on x86_64)—delivering deterministic reasoning, multi-physics digital twins, photorealistic live media projections, and `4,096` isolated micro-sandboxes inside `68 MiB` of RAM on CPUs you already own.

---

## 1. Don't Trust Our Deck — Verify Every Claim on Your Laptop in 60 Seconds

No NDA. No account sign-up. No Docker daemon or GPU required. Run our read-only POSIX clean-room audit from `/tmp` on macOS or Linux:

```sh
cd /tmp && curl -fsSL https://affine.earth/verify-60sec.sh | sh
```

**What your own machine independently verifies in under a minute (`5/5 [VERIFIED]`):**
1. **Sovereign VFS OCI/Docker Registry (`/v2/`):** Handshakes live with `https://affine.earth/v2/` (`Docker-Distribution-Api-Version: registry/2.0`, `X-Zero-Float-Opcodes: 0`).
2. **Hardware Disassembly (`0` Float Instructions):** Downloads our static micro-container daemon and runs your local `llvm-objdump` / `objdump` to verify **`0` IEEE-754 floating-point opcodes**.
3. **`8.7 MiB` `dm-verity` Bootable UEFI Cloud ISO:** Verifies `HTTP 206` byte-range streaming on the `9,117,696-byte` dual-arch (`ARM64` + `x86_64`) bare-metal/KVM appliance image.
4. **`4,096` Isolated Cells (`64 × 64` Topology):** Compiles `study129_cell_bench.c` locally with `-mgeneral-regs-only` and verifies exact `S4` norm conservation (`Residual == 0`, anti-DCE checksum `0x39ae7bdb69b8bc4c`).
5. **Drop-In OpenAI (`/v1`) & Mathematical MCP Court:** Queries our live zero-data-retention inference and formal verification endpoints.

---

## 2. See & Play It Live in Your Browser (Zero Install)

| Live Experience | What You Will See | Launch |
| :--- | :--- | :--- |
| **World-0: Thames & Sound Storm-Surge Rescue + VFS Cartridge Switcher** | Real-time symplectic Arakawa-C hurricane surge + 8 autonomous `S4` Rescue Cobots + Court `#149` VFS Cartridge Switcher (`thames-surge-rescue`, `orbital-salvage-dock`, `cobot-fab-and-stage`) with exact double-entry `.m8inv` mass conservation. Press **`[G]`** to watch IEEE-754 float physics shear into the seawall while Affine conserves mass to `0 mm / 0 g` drift. | **[Play Live in Browser](https://affine.earth/play/)** |
| **Generic Prompt -> K8s Parallel LLVM MoE Team Weaver (`Courts #178–#186`)** | Compiles any prompt (`affy create "<prompt>"`) into autonomous `1.75 MiB` K8s specialist `vContainers` locked to `705.6 MHz` Flick barriers (`K=4` Deep A-Buffer, `60`-frame GOP pre-roll, `343 m/s` ToF acoustics, `0` hardcoded scenes). Public staging held at `Gate -32940` pending Chairman `0xA7` sign-off. | **[Architecture & Proofs](./docs/K8s-Flick-Frame-Team-Weaver-And-Gotcha-Guards.md)** |
| **Affine Workstation OS (`v1.1.0`) Dual-Arch Bootable UEFI ISO (`Courts #158–#162`)** | `12.25 MiB` (`12,249,088 B`) dual-arch (`ARM64` + `x86_64`) zero-float desktop OS with persistent `VQZ2ENC1` vault, `affy-kms-compositor`, `affy-alsad`, `affy-portald`, atomic A/B `dm-verity` updater, and `AffineCLib` (`128 KiB` zero-float POSIX + `libaffineblas` sysroot). | **[Download ISO & Sysroot](./docs/Affine-Workstation-OS-Download-And-Install.md)** |
| **Live Sovereign Virtual Drive (`https://dav.affine.earth/`)** | Mount one HTTPS WebDAV drive directly into macOS Finder, Windows 11 Explorer, iOS Files, or Linux `davfs2` — zero install, 419,291 computational FDA dossiers, 172 materials, 936 constructive proofs, and live `*.question.md` streaming. | **[Mount Drive Guide](https://github.com/gaiaftcl-sudo/affine.earth.public/wiki/HowTo-Mount-Affine-vQbit-Drive-Mac-Linux-iPhone)** |
| **RPN Affine Quantum-State Calculator** | Interactive browser verifier for exact rational `S4 x C4` rotor composition and norm conservation. | **[Open Calculator](https://affine.earth/language-game/calculator.html)** |

<p align="center">
  <img alt="Affine.Earth One-Way State to Projection Diode Architecture" src="./docs/assets/affine-one-way-projection-diode.svg" width="920">
</p>

---

## 3. Infrastructure & SWaP Economics: Incumbent Stack vs. Affine Cobot OS

*Measured baseline figures below were captured on `Mac16,6` (M4 Pro) and bare-metal/KVM `aarch64` & `x86_64` Linux `6.12` production cells (`v1.0.3`, `11/11` European edge nodes live); third-party timings typically vary with host CPU core count, kernel page size, and I/O configuration.*

| Operational Metric | Conventional GPU + Linux Container Stack | Affine Cobot OS (`v1.0.3`) | Why Buyers Care |
| :--- | :--- | :--- | :--- |
| **Bootable OS / Cloud Image** | `1.5 – 4.5 GiB` Linux VM + mutable packages | **`8.7 MiB` (`9,117,696 B`)** `dm-verity` dual-arch UEFI ISO | Fits tactical air-gapped flash & boots in milliseconds. |
| **OCI Container Image & CVE Surface** | `400 MiB – 3 GiB` (`/bin/sh`, `apt`, Python, `glibc` floats) | **`604 KiB` (`619,008 B`)** `FROM scratch` (`0` `/bin/sh`) | Near-zero shell-injection surface; minimal CVE re-certification churn. |
| **Per-Sandbox Memory Overhead** | `128 MiB+` (QEMU VM) or `32 MiB` (AKS Kata v2 1:1 VM) | **`1.75 MiB` RSS** (`vContainer`) / **`6.02 MiB`** (`EL2 vVM`) | **`18×` to `73×` higher agent density** per server blade. |
| **`4,096` Sandboxes on One Node** | Crashes `kubelet` above `110–250` Pods/node | **`1.93 ms` spawn in `68 MiB` RAM** (`64` K8s Pods × `64` cells) | Breaks Kubernetes' `110`-Pod cliff on existing commodity CPUs. |
| **Cross-Hardware Audit Replay** | Drifts across GPU batches, drivers, and `arm64` vs `x86_64` | **Bit-Identical (`Residual == 0`)** across `arm64`, `x86_64`, `wasm32` | Meets FDA `21 CFR Part 11`, GAMP 5, actuarial & forensic replay rules. |
| **Turn & State Persistence Bus** | JSON + Vector DB bloat (`~12+ TB` per billion turns) | **`70.2M` turns/s** zero-fork Packv2 (`32 B`/turn) + **`112.2M` turns/s** `64 KiB` binary NATS | Scales conversational & physical digital twins without database sprawl. |

<p align="center">
  <img alt="Study 129 64x64 Cell Multiplexing" src="./docs/assets/affine-64x64-cell-multiplexing.svg" width="920">
</p>

---

## 4. Drop-In Adoption in 30 Seconds (Works With the Tools You Already Use)

### A. Pull From Our Sovereign VFS Docker & Helm-OCI Registry (`11/11` Cells Live)
```sh
docker pull affine.earth/vcontainer:1.0.3
helm install affine-fabric oci://affine.earth/charts/affine-k8s-fabric --version 1.0.3
```

### B. Point Any OpenAI SDK, Azure Foundry Local BYOM, or MCP Host at Affine
```sh
curl -fsS https://affine.earth/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{"model":"affine-earth/vqbit-m8-s4:free","messages":[{"role":"user","content":"Verify exact S4 rotor conservation."}]}'
```
* **Remote MCP Mathematical Verification Court:** `https://affine.earth/language-invariant/mcp`
* **Universal Kubernetes Compatibility:** Works out of the box with `kubectl`, `helm`, `k9s`, `Lens Desktop`, `Rancher`, `Argo CD`, and `Azure Arc` / `AKS` (`RuntimeClass: affine-vcontainer` & `affine-vvm`).

<p align="center">
  <img alt="Zero-Hold Packv2 Streaming and 64 KiB NATS Bus" src="./docs/assets/affine-zero-hold-packv2-streaming.svg" width="920">
</p>

---

## 5. Choose Your Technical Track

* **1. Defense, Aerospace & Tactical Edge (SWaP):** [Defense & Tactical SWaP Overview](./docs/Defense-And-Tactical-SWaP-Overview.md) — Air-gapped `8.7 MiB` Cattle OS, zero-shear orbital/subsea control, and hardware float trapping.
* **2. Insurance, Finance & Healthcare (`21 CFR Part 11` / GAMP 5):** [Actuarial & Clinical Auditability](./docs/Actuarial-And-Clinical-Auditability.md) — Bit-exact replay, `419,291` FDA candidate dossiers, per-Cobot `VQZ2ENC1` encrypted vaults, and zero telemetry.
* **3. Cloud, Kubernetes & Benchmark Evaluators:** [Universal Kubernetes & OCI Fabric](./docs/Universal-Kubernetes-And-OCI-Fabric.md) — `64×64` cell density (`Study 129`), `63.71 GIOPS` / streaming Graph500 (`Study 130`), `70.2M` turns/s Packv2 (`Study 131`), and `204.8M`-tick zero-drift weather ensemble (`Study 132`).
* **4. Developers, Creators & Embodied Cobots (`Sim-to-Real`):** [Multimodal LLVM & Cobot Worlds](./docs/Multimodal-LLVM-And-Cobot-Worlds.md) — Universal finite-stage `.m8stage`/`.m8inv`/`.m8goal` engine (`Court #149`), `.m8lf` 64-bit GPR SWAR splats, and 3-surface Lima + `AffyiOS` + `AffyAndroid` players (`Court #150`).
* **5. Build Your Own Enterprise Container in 5 Minutes (`Court #152`):** [Build Your Own Container in 5 Min](./docs/Build-Your-Own-Enterprise-Container.md) — Copy-paste `affy sdk init/build/verify` + 4 turnkey `FROM scratch` templates (`Actuarial`, `Clinical GAMP 5`, `Tactical SWaP`, `MCP Financial Guard`).
* **6. Production Workstation OS, Universal 8-Domain LLVM MoE & Softmax-Free Scientific Salvage (`v1.1.0`, `Courts #154–#170`):** [Affine Workstation OS v1.1.0](./docs/Affine-Workstation-OS-Download-And-Install.md) · [Universal 8-Domain LLVM MoE Spine](./docs/Universal-8-Domain-LLVM-MoE-And-RedTeam-Architecture.md) · [Study 133: Self-Hosting LLVM MoE Coding Agent](./docs/Study-133-Long-Horizon-LLVM-MoE-Coding-Agent-Building-Affine-Workstation-OS.md) · [Study 134: Recompiling R/Python/SAS & Replacing Softmax](./docs/Study-134-Recompiling-R-Python-SAS-And-Replacing-AI-Softmax-Without-Floats.md)
* **Complete Evidence Archive:** [Master Study & Court Ledger (170 Courts · 134 Studies)](./docs/Master-Study-And-Court-Ledger.md) · [Category Thesis & 6-Market TAM](https://github.com/gaiaftcl-sudo/affine.earth.public/wiki/Sovereign-Deterministic-Operating-Infrastructure-Category-And-TAM) · [File Managers & Visual Workflows](https://github.com/gaiaftcl-sudo/affine.earth.public/wiki/Complete-Visual-Workflows-And-File-Managers-Showcase)

---
*Code-Available Sovereignty License (Free non-commercial verification & research; offline `64 B` `.m8license` enterprise & defense deployment with zero phone-home telemetry). Core `.m8wasm` bit-frozen at `168,987 B` (`ca810c32314b...`). Headquartered in Norwich, Connecticut.*
