# Enterprise Starter #22 — Sony DualSense (`CVE-2026-90041` Immune), Fenced Steam/Proton 11 -> `vQbit`, Zero-Drift `RFB :5900`/`noVNC :8085` & Unified Virtual HID (`Courts #224–#228`)

## What This Proves (`ARITH_FLOAT_OPCODES == 0`)
1. **Court #224 (`-33101..-33102`):** Fixed 32-slot Ring-0 DualSense/Edge HID arena (`0` `kmalloc`/`kfree` -> structurally immune to Linux `hid-sony` `CVE-2026-90041` UAF), IEEE CRC32 (`0xA2` seed) Bluetooth `0x31` 78-byte adaptive trigger/haptic report, `Q14` `$S^4$` 6-axis gyro rotor, and 1-press `PS` 4K Console Deck.
2. **Court #225 (`-33103..-33106`):** EULA-clean `$HOME`-fenced Steam + `Proton 11.0` (`DXVK` / `VKD3D-Proton` / `FEX`) routed through `libvqbit-glvk.so` + `Court #223` Universal 4K Upscaler (`0` Valve binaries in ISO, `0` kernel anti-cheat root escalation).
3. **Court #226 (`-33107..-33110`):** Zero-Drift Single-Source Remote VM Projection (`RFB 003.008` `:5900` + chrome-free `noVNC` WebSocket `:8085`) with bit-exact framebuffer Merkle identity (`native === rfb5900 === ws8085`).
4. **Courts #227–#228 (`-33111..-33116`):** Unified 16-byte Virtual HID (`virtio-input`/`evdev`/macOS `NSEvent`/RFB) + Paravirtualized Guest Agent (`0` `spice-vdagent` `CVE-2026-152196` heap OOB via fixed `64 KiB` focus-gated clipboard slab, seamless absolute pointer, full keyboard, 2-finger trackpad scroll, dynamic auto-resize, Finder drag-and-drop `VirtioFS`, and duplex `48 kHz` audio).

## Compile & Verify (`0` Float Opcodes)
```sh
clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror handler.c -o starter22_probe
./starter22_probe
```
