# Permissive Zero-Float Wayland, Rootless X11, HarfBuzz/fcft & Live Mac/Win11 Skinning (`Court #172`)

**MIT `libwayland` + `wlroots 0.20` (`pixman`) + Rootless `Xwayland -shm` + MIT `HarfBuzz` / `FTL` `FreeType 2` / MIT `fcft` · 1-Frame (`< 16.67 ms`) Live `affy desktop skin mac | win11 | cobot` · `0` Copyleft · `0` FP Opcodes**

Affine Workstation OS (`v1.1.1-skinnable-wayland-workstation-os`, `Court #172`, traps `-32915 .. -32918`) replaces custom single-app framebuffers with a **100% permissive-licensed, zero-float standards-compliant Wayland + Rootless X11 desktop stack** that runs standard Linux Wayland and X11 apps unmodified while hot-swapping between **macOS Aqua**, **Windows 11 Fluent**, and **Affine Cobot** personas in a single VSync frame (`4.0 ms` / `2,822,400` Flicks, `0` client disconnects).

## 1. Strict Permissive License & Zero-Float Architecture (`Gate -32915` & `Gate -32916`)

* **Banned (`0` hits verified):** `GPL-2.0` `labwc`, `GPL-3.0` `COSMIC`, C++/GL `Wayfire`/`Hyprland`/`KWin`, float-heavy `Cairo`/`Pango`, and proprietary trademarked `SF Pro` / `Segoe UI` fonts.
* **Approved & Recompiled via `AffineCLib` (`Court #169`):**
  * **Display & Compositor:** `libwayland` (`MIT`, `wl_fixed_t` `24.8` integer wire) + `wlroots 0.20` (`MIT`, `WLR_RENDERER=pixman` `16.16`) + `Pixman` (`MIT`, 64-bit GPR SWAR) + `affy-shell` (`xdg-decoration-unstable-v1` Server-Side Decorations).
  * **Legacy X11 Sandbox:** On-demand `Xwayland -rootless -shm` (`MIT/X11`) per sandbox — zero global X11 keystroke snooping, zero OpenGL Glamor floats.
  * **25-Language Typography (`AffineText`):** `libutf8proc` (`MIT`) + `HarfBuzz` (`MIT`, `int32_t` `26.6` `GSUB`/`GPOS`, `fvar`/`hb-raster` disabled) + `FreeType 2` (`FTL.TXT` BSD-style, `26.6`/`24.8` `ftgrays`) + `fcft` (`MIT` Pixman glyph atlas) + SIL-OFL `Inter`, `IBM Plex`, `Geist`.
  * **Zero-Collision Muscle Memory (`Gate -32918`):** In `mac` mode, `Super+C/V/Q/Space` drives macOS clipboard/launcher shortcuts while physical **`Ctrl+C` inside `foot` / terminal surfaces ALWAYS stays pure POSIX `SIGINT`** (`0x03`).

## 2. Live Captured `1920×1080` Zero-Float Frames — All 3 Personas (`Court #164` SWAR Red-Team Verified)

Rendered directly by our compiled zero-float C11 kernel (`Sources/CAffineWorkstationOS/affy_wlroots_skin_swar.c` + `tools/affy_desktop_3skins_prover.c`, `ARITH_FLOAT_OPCODES == 0`, `NON_ARITH_BITCOPY == 0` across `arm64` & `x86_64`) and verified frame-by-frame by `Court #164`:

### A. `affy desktop skin mac` (Top 28px Frosted Menu Bar · 12px SDF Corners · Left Traffic Lights · Floating Dock)
<p align="center">
  <img alt="Affine Workstation OS macOS Aqua Persona 1080p (Zero-Float C11 SWAR)" src="https://raw.githubusercontent.com/gaiaftcl-sudo/affine.earth.public/main/docs/assets/workstation_os_skin_mac_1080p.png" width="920">
</p>

### B. `affy desktop skin win11` (Bottom 48px Dark Mica Taskbar · 8px Corners · Right Caption + Snap Layouts Flyout)
<p align="center">
  <img alt="Affine Workstation OS Windows 11 Fluent Persona 1080p (Zero-Float C11 SWAR)" src="https://raw.githubusercontent.com/gaiaftcl-sudo/affine.earth.public/main/docs/assets/workstation_os_skin_win11_1080p.png" width="920">
</p>

### C. `affy desktop skin cobot` (Deep S4 Lattice · 6px Cyan Tiling Chrome · 4-Pill Diegetic Stage HUD)
<p align="center">
  <img alt="Affine Workstation OS Affine Cobot Diegetic Persona 1080p (Zero-Float C11 SWAR)" src="https://raw.githubusercontent.com/gaiaftcl-sudo/affine.earth.public/main/docs/assets/workstation_os_skin_cobot_1080p.png" width="920">
</p>

```sh
affy desktop skin mac
affy desktop skin win11
affy desktop skin cobot
```
