# Affine.Earth — Zero-Float Sovereign Compute Substrate (`M8 = S4 x C4`)

![Swift 6.4](https://img.shields.io/badge/Core-Swift_6.4_%2B_C11-orange) ![Zero Float](https://img.shields.io/badge/ARITH__FLOAT__OPCODES-0-brightgreen) ![Python](https://img.shields.io/badge/Python_Runtime-0%25-success) ![Wasm](https://img.shields.io/badge/Core_Wasm-168%2C987_B-blue)

**Pure Swift 6.4 & C11 · `ARITH_FLOAT_OPCODES == 0` (`-mgeneral-regs-only`) · Bit-Exact Rational Replay Across `ARM64`, `x86_64` & `WebAssembly` · Opaque `*.m8s` VFS Hardware Storage**

> **Verification Policy (Zero Synthetic Evidence):** Every example and capability listed in this repository is backed by runnable Bucket-A code compiled and audited with `-mgeneral-regs-only` (`ARITH_FLOAT_OPCODES == 0`). Uninstalled third-party Linux desktop packages, games, and external application suites are **not** pre-loaded here and are actively tracked under our ISPE GAMP 5 Stage-0 native Linux `aarch64` compiler bootstrap.

---

## 1. Runnable Cold-Laptop Verification (`examples/`)

Every example below compiles locally in `< 5` seconds with standard `clang` (`-std=c11 -O3 -mgeneral-regs-only`) or `swift` and zero GPU/Docker dependencies:

| Example | Verified Bucket-A Capability |
| :--- | :--- |
| [`examples/01-actuarial-claims-reserve`](./examples/01-actuarial-claims-reserve) | Zero-float deterministic actuarial reserve kernel |
| [`examples/02-clinical-gamp5-dosing-guard`](./examples/02-clinical-gamp5-dosing-guard) | Zero-float clinical dosing boundary & audit guard |
| [`examples/03-tactical-swap-sensor-fusion`](./examples/03-tactical-swap-sensor-fusion) | Zero-float integer sensor-fusion state kernel |
| [`examples/04-sovereign-mcp-ledger-gateway`](./examples/04-sovereign-mcp-ledger-gateway) | Deterministic MCP verification & ledger gateway starter |
| [`examples/05-fusion-mhd-rt-control`](./examples/05-fusion-mhd-rt-control) | Zero-float integer MHD control-loop solver (`div(B) == 0`) |
| [`examples/09-clinical-trials-kaplan-meier-and-os-av`](./examples/09-clinical-trials-kaplan-meier-and-os-av) | Exact `128-bit` GCD rational Kaplan-Meier survival (`729/1000`) & exact `147:160` integer audio resampler |
| [`examples/16-opaque-mstar-vfs-airgap-auditor-probe`](./examples/16-opaque-mstar-vfs-airgap-auditor-probe) | Opaque `M8S1` (`M8_SUPER.A/.B` + `64 MiB` `<8-hex>.m8s`) physical-drive VFS slab naming & headroom verifier |

---

## 2. Live Public Endpoints & Read-Only Clean-Room Audit

```sh
cd /tmp && curl -fsSL https://affine.earth/verify-60sec.sh | sh
```

- **Live OpenAI-Compatible Endpoint:** `https://affine.earth/v1/models`
- **Remote MCP Mathematical Verification Court:** `https://affine.earth/language-invariant/mcp`
- **Live Sovereign WebDAV Virtual Drive:** `https://dav.affine.earth/`
- **Interactive RPN Affine Quantum-State Calculator:** `https://affine.earth/language-game/calculator.html`
- **Interactive World-0 Browser Sandbox:** `https://affine.earth/play/`

---

## 3. Linux Stage-0 Dual-Libc Compiler & OS Bootstrap (In Active GAMP 5 Qualification)

We are actively building and qualifying a real booted `aarch64` Linux `6.12` (`Virtualization.framework`) Stage-0 dual-libc (`musl` + `glibc`) zero-float compiler VFS (`EROFS`) under ISPE GAMP 5 (Second Edition) & FDA CSA ALCOA+ evidence rules. No desktop suite or third-party Linux package is claimed as shipped until its native `ELF64` binary is compiled and verified inside the booted Linux guest.

---
*Core `.m8wasm` engine: `168,987 B`. Code-Available Sovereignty License. Headquartered in Norwich, Connecticut.*
