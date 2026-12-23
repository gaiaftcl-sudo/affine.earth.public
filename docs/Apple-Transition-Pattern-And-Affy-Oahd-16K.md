# Apple Transition Pattern for Affine OS — `affy-oahd` Universal Loader, 16 KiB MMU Alignment & XPC Diode (`Court #175`)

> **Status:** Ratified in `v1.1.4-complete-175courts-apple-oahd-universal-os` (`175/175` Courts · `134` Studies · `100.00%` `llvm-cov` · `ARITH_FLOAT_OPCODES == 0`, `NON_ARITH_BITCOPY == 0`).

Apple's `x86_64 -> arm64` transition succeeded because users never hit a "legacy mode" cliff. Affine Workstation & Server OS applies all five architectural mechanisms directly to the **`IEEE-754 Float -> Zero-Float Ring-0`** transition (`Court #175`, traps **`-32925 .. -32928`**):

---

## 1. Five Apple Transition Pillars Mapped to Affine OS

| Apple Silicon Pattern | Affine Workstation & Server OS Implementation (`Court #175`) | Statutory Gate |
| :--- | :--- | :--- |
| **1. `oahd` Install-Time AOT Cache** (`/var/db/oah/` keyed by CDHash) | `affy-oahd` (`/vault/oah-zerofloat-cache/`): Translates foreign-ISA (`x86_64 <-> arm64`), JVM `.jar`, `.NET` `.dll`, and Debian ELFs once at pull time, verifies `0` floats via Slot-7, and serves `< 500 µs` hot launches. | **`-32926`** (`TRAP_OAHD_RUNTIME_JIT_ON_EVERY_BOOT`) |
| **2. Universal 2 Fat Slices + XPC Out-of-Process Plugin Law** | Multi-slice zero-float OCI / `.m8pkg` bundles (`linux/arm64` + `linux/amd64`). `ld-affine` forbids Ring-0 processes from `dlopen`-ing float `.so` plugins in-process; legacy plugins spawn out-of-process over `affy-portald` `SCM_RIGHTS` / Ring-2 `vVM`. | **`-32925`** (`TRAP_OAHD_MIXED_FLOAT_DLOPEN_INPROC`) |
| **3. Hardware Mode Bit + 16 KiB Page Parity** (`ACTLR_EL1` TSO + 16K MMU) | Per-thread `CPACR_EL1.FPEN = 0` / `CR0.EM = 1` on every Ring-0 thread + mandatory `-Wl,-z,max-page-size=16384` (`16 KiB` `PT_LOAD` alignment) for zero-copy `DAX` across `Mac16,6` (`16K`), `AffyiOS` (`16K`), `AffyAndroid` (`16K`), and `x86_64` (`4K`). | **`-32927`** & **`-32928`** |
| **4. Native Host Library Thunking** | `AffineCLib` (`Court #169`) + `AffineBLAS` (`Court #170`) execute native 64-bit GPR SWAR & `Int128` `$S^4$` / Bareiss routines instead of soft-float emulation. | `ARITH_FLOAT == 0` |
| **5. Activity Monitor `Kind:` Provenance Telemetry** | Honest window-titlebar & `affy ps` provenance pills: **`[S4 NATIVE · 0-FLOAT]`**, **`[AOT LIFTED · 0-FLOAT]`**, and **`[RING-2 QUARANTINE vVM]`**. | `Court #175` |

---

## 2. Live CLI & Cold-Laptop Verification

```sh
affy oahd status
affy ps
affy ps --json
```

Run the standalone 2-second C11 proof: [`examples/07-apple-oahd-universal-16k/`](https://github.com/gaiaftcl-sudo/affine.earth.public/tree/main/examples/07-apple-oahd-universal-16k)
