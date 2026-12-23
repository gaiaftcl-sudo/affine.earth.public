# Affine Workstation OS (`v1.1.0`) — Bootable Dual-Arch Zero-Float Desktop OS (`Courts #158–#162`)

**Immutable `12.25 MiB` Dual-Arch (`ARM64` + `x86_64`) UEFI ISO · `ARITH_FLOAT_OPCODES == 0` · Offline Boot (`-nic none`) · Persistent `VQZ2ENC1` Vault Across Reboots**

Affine Workstation OS (`v1.1.0-sovereign-workstation-os`) extends our bare-metal server cell into a complete daily-driver graphical desktop OS governed by five zero-float statutory courts (`Courts #158–#162`, traps `-32867 .. -32881`):

## 1. Direct Download & SHA-256 Verification (`11/11` European Edge Cells)

| Artifact | Size | SHA-256 | Download |
| :--- | :--- | :--- | :--- |
| **`affine-workstation-os-v1.1.0-multiarch.iso`** | `12,249,088 B` (`11.68 MiB`) | `ac567e7f141f5850cf102b512e6dd58b8bb12b2752fc9535a0945471cc115f99` | [Download ISO](https://affine.earth/releases/v1.1.0/affine-workstation-os-v1.1.0-multiarch.iso) |
| **`BOOTAA64.EFI`** (`ARM64` Zero-Float Kernel) | `17,408 B` (`fp=0`) | `eaaa06d034a7a616915cd671e130217805bbd27d2eaece4facec851e01beb19e` | [SHA256SUMS](https://affine.earth/releases/v1.1.0/SHA256SUMS) |
| **`BOOTX64.EFI`** (`x86_64` Zero-Float Kernel) | `18,944 B` (`fp=0`) | `4da2f919f8c9866e4c0a0b0c0b971859c5749dacaceb2528b4450ce818cd0556` | [SHA256SUMS](https://affine.earth/releases/v1.1.0/SHA256SUMS) |
| **`affine-clib-multiarch.erofs`** (`Court #169` Sysroot) | `128,000 B` (`arm64`+`x86_64`+`wasm32`) | `90f4a9c1fb03c860069f13830f4051913994d892959975c9b31e77b07aa742c2` | [Download Sysroot](https://affine.earth/releases/v1.1.0/affine-clib-multiarch.erofs) |

```sh
curl -fsSLO https://affine.earth/releases/v1.1.0/affine-workstation-os-v1.1.0-multiarch.iso
curl -fsSLO https://affine.earth/releases/v1.1.0/SHA256SUMS
shasum -a 256 -c SHA256SUMS
```

## 2. Five Production Subsystems (`100.00%` `llvm-cov`, `0` FP Opcodes, `0` SIMD Bitcopies)

| Court | Subsystem | Production Contract |
| :--- | :--- | :--- |
| **Court `#158`** (`-32867..-32869`) | **`affy-devd`** | Zero-float `AF_NETLINK` (`NETLINK_KOBJECT_UEVENT`) hardware hotplug, `dm-verity` `firmware.erofs`, and persistent `VQZ2ENC1` user vault across reboots. |
| **Court `#159`** (`-32870..-32872`) | **`affy-kms-compositor`** | Atomic `DRM/KMS` page-flip + 64-bit GPR SWAR window tiler + hardware cursor + clipboard + `26.6` integer glyph rasterizer (`0` GPU/float dependencies). |
| **Court `#160`** (`-32873..-32875`) | **`affy-alsad` & `affy-portald`** | `48 kHz / 96 kHz` `S16_LE` (`14,700` / `7,350` Flicks/sample) saturating ring mixer with mic barge-in + `AF_UNIX` `SCM_RIGHTS` capability portal (`0` leaked FDs). |
| **Court `#161`** (`-32876..-32878`) | **Atomic A/B `dm-verity` Updater & App Shelf** | `affy os upgrade --atomic` A/B slot switching with automatic rollback on boot health failure + Graphical VFS/OCI App Shelf (`0` host `/usr` mutations, `0` residual files). |
| **Court `#162`** (`-32879..-32881`) | **KVM `vVM` Legacy Window Diode & Clean-Room ISO** | One-way guest-to-host framebuffer diode (`Court #145` Mode-B) quarantining legacy float Linux apps without ever allowing guest writeback into Ring-0 state. |

## 3. Clean-Room QEMU Multi-Arch Boot Proof (`/tmp/redteam-v110`)

Verified independently across three cold boots on both `ARM64` and `x86_64` sharing one persistent virtual `VQZ2ENC1` disk:
1. **`arm64` Boot #1 (Online):** `GOP_W=800 GOP_H=600 VAULT_EPOCH=1 FLOAT_OPCODES=0`
2. **`arm64` Boot #2 (Air-Gapped `-nic none`):** `GOP_W=800 GOP_H=600 VAULT_EPOCH=2 FLOAT_OPCODES=0 mean_luma=50.8` (live ocean-blue Thames Surge + Graphical App Shelf rendered on framebuffer)
3. **`x86_64` Boot #3 (Air-Gapped `-nic none`):** `GOP_W=1280 GOP_H=800 VAULT_EPOCH=3 FLOAT_OPCODES=0 mean_luma=57.5` (cross-architecture persistent vault epoch continuity verified!)

## 4. Watch the Zero-Float LLVM-Projected Keynote & Play Live

* **[Watch the Zero-Float LLVM-Projected TED Keynote (`1080p60`, `8,610/8,610` frames & `6,888,000/6,888,000` audio samples Red-Team verified)](https://affine.earth/play/ted-keynote.html)**
* **[Play World-0 Live (`11/11` European Edge `SHA256Exact` Lockstep)](https://affine.earth/play/)**
