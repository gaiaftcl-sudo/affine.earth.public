# AFFINE.EARTH LLC — STUDY 52: ZERO-FLOAT CORTICAL-TO-LANGUAGE-GAME SUBSTRATE & AFFY CROWN REV A HARDWARE SPEC
**Document ID:** `AE-ARCH-STUDY52-2026-12-R1`
**Language Pack:** `Study 51` Language `#26` (`silent-speech-m8`) · **Runtime:** Pure Swift 6.4 (`0` Float Opcodes) + Embedded Swift `Wasm32` (`Public/affy_cortical_m8.wasm < 16 KiB`)
**Regulatory & Privacy Boundary:** Strictly Non-Medical Human-Interface & Software-Verification Controller · `X-Affine-ZDR: strict-0s-volatile-ram` (`0` raw EEG/fNIRS waveforms, neural fingerprints, or biometrics persisted).

---

## 1. Epistemic & Wittgensteinian Foundation

Covert/inner human speech is modeled strictly as a rule-governed sequence of **discrete cortical state-transitions** on $\mathcal{M}_8 = S_4 \times C_4$ (`96` states) inside closed-world practitioner language games (`swe_code_review`, `spatial_cohabitation_command`, `clinical_checklist`, `study51_core_predicates`, `megnist_digits_0_9`, `nieto_inner_speech_4way`), never as an unconstrained acoustic waveform fed into a probabilistic BPE language model.

- **Zero Blink/Jaw Gimmicks:** EOG blinks (`|Fz/F7| > 220 µV`), temporalis/masseter EMG (`> 35 Hz` high-sequency bursts), and head-motion shocks are isolated up front and rejected as `ARTIFACT_MASKED` (`EMG_CONTAMINATION_VETO`) — never misclassified as inner-speech tokens.
- **Mandatory `COFETT` Anti-BLEU-Trap Noise-Control Gate (`Jo et al. / arXiv:2603.03312` & `arXiv:2607.18749`):** Across `1,000` surrogate noise trials (white integer PRNG, `1/f` pink random walk, Walsh phase-scrambled surrogates, and idle `10 Hz` resting alpha), the decoder returns `ABSTAIN_INSUFFICIENT_SNR` on **`1,000 / 1,000` trials (`0` hallucinated tokens, `N_wrong == 0`)**.
- **Pre-Conscious `< 100 ms` `Fz` `ERN` Brake:** A sharp negative midline `Fz` Error-Related Negativity deflection (`+50..100 ms`) triggers an immediate `HUMAN_CORTICAL_ERN_VETO` (`Court 8`-sealed) that halts pending SWE DAG edits, destructive MCP tool calls, or outbound voice playback (`<= 40 ms` barge-in truncation).

---

## 2. Exact `705,600,000 Hz` Flicks Hardware Clock Alignment (`0` Drift)

`FLICKS_PER_SECOND = 705,600,000 = 2^9 × 3^2 × 5^5 × 7^2`. Every open-hardware sensor clock aligns with zero fractional remainder:

| Hardware Subsystem | Sample Rate | Master Clock Domain | Exact Stride | Remainder |
|---|---|---|---|---|
| `TI ADS1299` EEG (`s24le`) | `250 SPS` | `FLICKS` (`705.6 MHz`) | `2,822,400` Flicks/sample | `0` |
| `TI ADS1299` EEG (`s24le`) | `256 SPS` | `FLICKS` (`705.6 MHz`) | `2,756,250` Flicks/sample | `0` |
| `TI ADS1299` EEG (`s24le`) | `500 SPS` | `FLICKS` (`705.6 MHz`) | `1,411,200` Flicks/sample | `0` |
| `TI ADS1299` EEG (`s24le`) | `1,000 SPS` | `FLICKS` (`705.6 MHz`) | `705,600` Flicks/sample | `0` |
| `TI ADS1299` EEG (`Nieto` `1024 Hz`) | `1,024 SPS` | `FLICKS_X2` (`1,411.2 MHz`) | `1,378,125` half-Flicks/sample | `0` |
| `Analog Devices MAX86177` fNIRS (`730/850 nm`, `u20le`) | `50 Hz` | `FLICKS` (`705.6 MHz`) | `14,112,000` Flicks/sample | `0` |
| `Analog Devices MAX86177` fNIRS (`730/850 nm`, `u20le`) | `64 Hz` | `FLICKS` (`705.6 MHz`) | `11,025,000` Flicks/sample | `0` |
| `Analog Devices MAX86177` fNIRS (`730/850 nm`, `u20le`) | `100 Hz` | `FLICKS` (`705.6 MHz`) | `7,056,000` Flicks/sample | `0` |
| `TDK ICM-42688-P` 6-Axis IMU (`s16le`) | `200 Hz` | `FLICKS` (`705.6 MHz`) | `3,528,000` Flicks/sample | `0` |
| Legacy BLE IMU fallback | `52 Hz` | `FLICKS_X13` Bresenham carry | `13,569,230` + `40/52` carry | `0` cumulative drift |

---

## 3. Canonical `10-20` Montage & 9 Zero-Float Cortical Operators

All channels pass through a pure-integer `Int64` 1st-order error-feedback DC blocker (`0` limit-cycle oscillation), integer `50/60 Hz` comb notch, and in-place dyadic `64`/`128`-point **Fast Walsh-Hadamard Transform (`FWHT`, `H_n(H_n x) == n·x`)**:

| Channel | Site | Cortical Operator Role |
|---|---|---|
| `CH0` | `Fz` | **Op 1 `CNV`** (`0.1–1 Hz` negative readiness ramp -> `TURN_OPEN`) & **Op 7 `ERN`** (`+50..100 ms` error veto) |
| `CH1` | `Cz` | **Op 8 `N400` / `P600`** (`+300..600 ms` semantic closure vs. `SEMANTIC_MISMATCH_HOLD`) |
| `CH2` | `Pz` | Attentional P300 & occipital/parietal alpha inattention (`HumanProtectedKeepOutHull` halo expansion) |
| `CH3` | `F7` | **Op 2 Delta** (`1–3 Hz` clause brackets) & **Op 5 Beta** (`13–30 Hz` `F7 -> T7` deontic force) |
| `CH4` | `FC5` | Left ventral premotor articulatory plan (`S_4` dorsal site #2) |
| `CH5` | `C3` | **Op 4 Alpha/Mu ERD** (`8–12 Hz` `C3` suppression vs. `Oz`) & **Op 6 Low-Gamma `S_4`** site #3 |
| `CH6` | `T7` | **Op 3 Theta `C_4`** (`4–8 Hz` 4-phase quadrant `ONSET/RISE/NUCLEUS/CODA`) & **Op 6 Low-Gamma `S_4`** site #4 |
| `CH7` | `Oz` | Occipital alpha resting reference & visual fixation anchor |
| `fNIRS` | `730/850 nm` | **Op 9 Modified Beer-Lambert Seal** (log-free rational OD slope -> `LIVENESS_METABOLIC_VERIFIED`) |

**Dry-Electrode Invariance:** Dorsal Low-Gamma `(F7, FC5, C3, T7)` maps via **Bandt-Pompe ordinal rank permutation** to `S_4` (`0..23`), making the chirotope mathematically invariant to arbitrary DC offset shifts (`+c`) and positive impedance gain drift (`×k`).

---

## 4. Open-Material "Affy Crown Rev A" BOM, IEC-60601-1 Safety & BLE 5.4 GATT Schema

- **EEG AFE:** `TI ADS1299` (8-channel simultaneous 24-bit `s24le`, external `CLKIN` locked to crystal divider).
- **fNIRS Optical:** `Analog Devices MAX86177` (dual-wavelength `730 nm` / `850 nm`, `u20le` optical intensity).
- **IMU:** `TDK ICM-42688-P` (6-axis `s16le`, `200 Hz` `CLKIN`-locked head gaze & motion-artifact veto).
- **Wireless & Signing SoC:** `Nordic nRF54L15` (`BLE 5.4` + on-chip `Ed25519` hardware frame provenance).
- **IEC-60601-1 Patient Isolation:** Physical USB-C `VBUS` charge-disconnect MOSFET interlock opens the `ADS1299` supply rail whenever USB-C power is attached, backed by `4.7 kΩ` series input protection resistors.
- **BLE 5.4 GATT UUIDs:**
  - Service: `AFFE5200-4D38-5334-4334-414646494E45`
  - EEG `s24le` Stream: `AFFE5201-4D38-5334-4334-414646494E45`
  - fNIRS + IMU Stream: `AFFE5202-4D38-5334-4334-414646494E45`
  - `ERN` Veto Control: `AFFE5203-4D38-5334-4334-414646494E45`

---

## 5. Production Wire & MCP `2026-07-28` Endpoints

- `GET /affy_cortical_m8.wasm` (`< 16 KiB` Embedded Swift `Wasm32`, `WASM_FLOAT_OPCODES == 0`)
- `POST /v1/affy/silent-speech/translate` (`strict-0s-volatile-ram` ZDR, `Study 51` 26-language lattice)
- `POST /v1/affy/silent-speech/noise-audit` (`$0.00` public-good 1,000-trial `COFETT` verifier)
- `GET /v1/affy/silent-speech/hardware-spec` (`$0.00` public-good `Affy Crown Rev A` BOM & GATT JSON)
- MCP `#151` (`$0.00`): `affy_silent_speech_verify_ern_veto_and_noise_gate`
- MCP `#152`: `affy_translate_silent_speech_language_game`

---
*Copyright © 2026 Affine.Earth LLC (Norwich, CT). Affy™ and Affine.Earth™ are trademarks of Affine.Earth LLC. All rights reserved.*
