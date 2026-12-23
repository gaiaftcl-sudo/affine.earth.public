# Starter #16 — Opaque Compressed M* (`*.m8s`) VFS, Air-Gap Git Mirror, Physical GAMP 5 Auditor Probe & Live `affy vm-gui` (`Courts #205–#208`)

Verifies all four hardware-storage and live-VM GAMP 5 validation courts (`-33035 .. -33048`, `ARITH_FLOAT_OPCODES == 0`):
- **Court #205 (`-33035..-33038`):** Adaptive host disk headroom (`>= max(15%, 32 GiB)`), `--thin-host <= 256 MiB`, `F_FULLFSYNC` + `M8_SUPER.A/.B`, `COPYFILE_DISABLE=1`, and WAN-offline continuity.
- **Court #206 (`-33039..-33042`):** Air-gap Git + data backup (`affy media-sync`), zero-network clean-room restore (`affy media-restore` + `git fsck --full --strict` + exact `HEAD`), and physical GAMP 5 instance probe (`affy audit-instance`).
- **Court #207 (`-33043..-33046`):** Opaque compressed `M8S1` `64 MiB` (`67,108,864 B`) `<8-hex>.m8s` VFS slab overlay with zero raw plaintext filenames on physical drives (`/Volumes/AffineMicroSD`).
- **Court #208 (`-33047..-33048`):** Native macOS `Virtualization.framework` live interactive VM console (`affy vm-gui`) + zero-float in-guest `virtio-gpu` KMS GAMP 5 PNG snapshotter over `virtio-vsock:7056` (`0` macOS TCC prompts).

```sh
./verify.sh
```
