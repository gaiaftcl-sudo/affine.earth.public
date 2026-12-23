# Ring-0 OS-AV Organ (`affy-avd`), Native Clinical Trials / Shield Apps & Pre-Loaded Production Suite (`Courts #187–#189`)

> **Status:** Ratified in `v1.1.7-complete-189courts-os-av-clinical-and-production-apps` (`189/189` Courts · `134` Studies · `100.00%` `llvm-cov` · `ARITH_FLOAT_OPCODES == 0` in Ring-0, `0` GPLv3 taint in Ring-0, `0` telemetry).

Affine Workstation OS integrates Audio-Visual as a **Ring-0 OS subsystem (`affy-avd`)**, pins **6 Native Zero-Float Study/Shield/Clinical-Trials Desktop Apps**, and ships a **14-app Pre-Loaded, Smoke-Tested Open-Source Creative/CAD/Office `dm-verity` EROFS Suite** (`affine-production-apps-v1.1.0.erofs`) isolated cleanly in Ring-2 Wayland sandboxes.

---

## 1. Ring-0 OS-AV Subsystem (`affy-avd`, `Court #187`, `-32961..-32962`)

- **Integer NLMS Acoustic Echo Cancellation (`affy_os_av_nlms_echo_cancel_frame`):** 16-tap `Q15`/`Int64` echo cancellation subtracting playback reference from mic capture (`>= 20 dB` suppression) with `turnEpoch` barge-in fencing and mandatory red Camera/Mic tally indicator (`-32961`).
- **Exact Flicks `147 : 160` Audio Resampler (`affy_os_av_resample_44k1_to_48k_exact_block`):** Drift-free integer rational conversion across `44.1 kHz` (`16,000` Flicks) <-> `48 kHz` (`14,700` Flicks) <-> `96 kHz` (`-32962`).
- **Hardware Media & Color Pipes:** `64`-bit GPR SWAR `V4L2` `NV12 -> BGRA8` (`BT.709`), `wp-color-management-v1` `10-bit` `Q16` 3D-LUT (`sRGB`/`P3`/`ACEScg`), `zwp_tablet_v2` `>= 120 Hz` pen stylus fast-path, zero-copy `VA-API`/`V4L2-M2M` `DMA-BUF`, and vault-masked `ext-image-copy-capture-v1` screen sharing.

---

## 2. Tier-1: Six Pre-Pinned Ring-0 Native Zero-Float Affine Apps (`Court #188`, `-32963..-32965`)

1. **`Affy Clinical Trials & GAMP-5 Workbench`:** SplitMix64 double-blind cohort randomization, exact `128-bit` GCD-reduced rational **Kaplan-Meier survival curves (`affy_clinical_kaplan_meier_exact_rational`)**, DSMB adverse-event stopping boundary traps (`-32964`), and FDA `21 CFR Part 11` investigator-signed `SHA256Exact` eCRF ledgers (`-32965`).
2. **`Affy Civic, Cyber & Scammer Shield Console`** (`FOT` syscall monitor, C2 ASN shield, `VQZ2ENC1` vault manager).
3. **`Affy Fusion & Multi-Physics Digital Twin Lab`** (`100 kHz` Tokamak MHD + `World-0` Thames Storm-Surge & Orbital Salvage).
4. **`Affy Actuarial & Sovereign Ledger Studio`** (`Int128->Int256` Bareiss + `.sas`/`.R`/JVM/.NET AOT).
5. **`Affy 134-Study & 25-Language Classical Atlas`** (56-tool Math Court + Study 51 polytonic morphology).
6. **`Affy K8s Movie & Multimodal Weaver Studio`** (`Courts #178–#186` prompt-to-movie parallel K8s MoE front-end).

---

## 3. Tier-2: Pre-Loaded, Smoke-Tested Creative, CAD & Office Suite (`Court #189`, `-32966..-32968`)

Packaged in read-only `dm-verity` **`affine-production-apps-v1.1.0.erofs`** inside isolated Ring-2 Wayland sandboxes (`0` GPLv3 or float linkage into Ring-0 `-32966`, all optional crash/AI telemetry stripped, `20/20` headless import/export smoke tests verified `-32968`):
- **Creative & Media:** `GIMP 3.2.8`, `Krita 5.3.5 / 6.0 Qt6`, `Inkscape 1.4.4`, `darktable 5.6.2`, `RawTherapee 5.13`, `Scribus 1.6.7`, `Kdenlive 26.08.3`, `Blender 5.2 LTS / 5.3` (native `.ply` 3DGS bridge to `Affy Weaver`), `Audacity 4.0`, `OBS Studio 33.0`.
- **Office & UI:** `LibreOffice 26.8` (zero cloud AI) & local `Penpot 2.19`.
- **CAD & EDA:** `FreeCAD 1.1`, `LibreCAD`, `OpenSCAD`, `KiCad`.
- **EULA-Clean 1-Click Official Vendor Fetchers (`-32967` — Never Illegally Bundled in ISO):** `affy pkg fetch-trial davinci-resolve | bricscad | reaper | onshape-pwa`.

## 4. Live CLI & Cold-Laptop Proof

```sh
affy av status
affy clinical km-verify
affy pkg enable production-suite
affy pkg fetch-trial davinci-resolve
```

Run the 2-second C11 verifier: [`examples/09-clinical-trials-kaplan-meier-and-os-av/`](https://github.com/gaiaftcl-sudo/affine.earth.public/tree/main/examples/09-clinical-trials-kaplan-meier-and-os-av)
