# Defense, Aerospace & Tactical Edge (SWaP) Overview

> **8.7 MiB `dm-verity` Bootable UEFI ISO · `0` IEEE-754 Float Opcodes · `604 KiB` Scratch OCI (`0` `/bin/sh`) · Air-Gapped Offline `.m8license`**

<p align="center">
  <img alt="Study 129 64x64 Cell Multiplexing" src="https://raw.githubusercontent.com/gaiaftcl-sudo/affine.earth.public/main/docs/assets/affine-64x64-cell-multiplexing.svg" width="880">
</p>

## Why Defense & Undersea Buyers Evaluate Affine Cobot OS

1. **Extreme SWaP Compression:** The complete dual-arch (`ARM64` + `x86_64`) immutable bootable appliance (`EROFS` + `dm-verity` + `CONFIG_PREEMPT_RT`) fits in **`8.7 MiB` (`9,117,696 B`)**, replacing multi-gigabyte mutable Linux images on tactical drones, subsea UUVs, and shipboard compute blades.
2. **Hardware-Trapped Zero-Float Determinism:** Core kernels compile with `-mgeneral-regs-only` (`ARITH_FLOAT_OPCODES == 0`, `NON_ARITH_BITCOPY == 0`) and lock out floating-point registers in silicon (`CPACR_EL1.FPEN = 0` on ARM64; `CR0.EM = 1` on x86_64), eliminating cross-architecture drift in GNC, radar PDW deinterleaving, and digital-twin replay.
3. **Near-Zero Shell CVE Surface:** Micro-containers (`604 KiB` `FROM scratch`) ship with `0` `/bin/sh`, `0` `apt`, `0` `glibc` float math, and `0` Python interpreter, paired with our inline Civic Shield malware airlock (`STIX 2.1` + `CMMC 2.0 OSCAL`).
4. **Zero-Telemetry Air-Gapped Operation:** Enterprise and defense deployments run offline using cryptographically sealed `64 B` `.m8license` capsules (`Court #108`) with zero outbound network telemetry.

### Verify Right Now (No NDA Required)
```sh
cd /tmp && curl -fsSL https://affine.earth/verify-60sec.sh | sh
```
*Related:* [Affine Seed Linux OS for Drones & Robotics](https://github.com/gaiaftcl-sudo/affine.earth.public/wiki/Affine-Seed-Linux-OS-For-Drones-Robotics-SBCs-And-Shared-VM-Stacks) · [Civic Shield Turnkey Cybersecurity Appliance](https://github.com/gaiaftcl-sudo/affine.earth.public/wiki/Civic-Shield-Turnkey-Cybersecurity-Appliance-CMMC20-OSCAL) · [Home](./Home.md)
