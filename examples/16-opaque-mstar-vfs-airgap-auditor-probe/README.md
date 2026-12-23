# Starter #16 — Opaque Compressed M* (`*.m8s`) VFS Slab Verification (C11)

Cold-laptop reproducible zero-float C11 verification (`-mgeneral-regs-only`, `ARITH_FLOAT_OPCODES == 0`) for Affine's opaque physical-drive slab naming and headroom policy:

- **Opaque `M8S1` Slab Layout (`M8_SUPER.A/.B` + `<8-hex>.m8s`):** Verifies zero plaintext filenames, zero AppleDouble `._*` sidecar leaks, and `64 MiB` (`67,108,864 B`) content-addressed encrypted slab naming verified on physical removable media (`/Volumes/AffineMicroSD`).
- **Adaptive Host Headroom Guard:** Enforces `>= max(15%, 32 GiB)` host free-space headroom.

## Build & Verify
```sh
sh ./verify.sh
```
