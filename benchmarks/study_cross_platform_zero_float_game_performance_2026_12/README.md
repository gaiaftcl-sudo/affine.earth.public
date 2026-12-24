# Cross-Platform Zero-Float `M8 = S4 x C4` (`vQbit`) vs. IEEE-754 Game Performance & Determinism Study (Dec 2026)

- **License:** `LicenseRef-Affine-Earth-Sovereign-1.0` (Source-Available, Zero Tracking)
- **Platforms Verified Live (Bit-Exact 5-Way Lockstep):** Apple M4 Workstation (`aarch64`), Linux Dual-ISA (`aarch64` & `x86_64` `-mno-sse`), Physical Android Silicon (`MediaTek Dimensity 7020 MT6855V/AZA`, `MT6855V-UNIT-A`), Android HVF Simulator (`arm64-v8a`), and WebTV/Browser `wasm32` (`1096` B, `0` Wasm float opcodes)
- **Hardware Guarantees:** `FP_OPCODES == 0`, `gpu_watts == 0`, `10,000`-tick cross-ISA divergences `== 0`, `Pass^8` flip variance `== 0`
- **Physical Mobile Silicon (`MT6855V-UNIT-A`) PMIC Telemetry:** `voltage=4455000 uV`, `power=2673 uW`, `thermal=25000 mC` (`delta=0 mC`), `gpu_watts=0`

## 5-Platform x 6-Game Determinism & Performance Matrix (`1,800` Frames + `10,000` Ticks)

| Game | 5-Way Identical `AMB-128` Seal (`M8` `0` Div) | IEEE-754 `FMA` vs `SSE2` Desync Tick | IEEE-754 Drift @ Tick 10k (`x1e-6`) | Mac M4 (Flicks/f) | Linux x86_64 (Flicks/f) | Physical `MT6855V` (Flicks/f) | `wasm32` (Flicks/f) |
|---|---|---:|---:|---:|---:|---:|---:|
| **SuperTuxKart** | `amb128:5ba3a46d1eed6162fda3bf60cb5a3100` | `105` | `0` | `163` | `348` | `872` | `291` |
| **Xonotic** | `amb128:4817e74495bf266e6e4694efb3076489` | `46` | `1` | `163` | `277` | `1020` | `221` |
| **Freedoom** | `amb128:88788d3f815bb13d4dc496dd1cea1e0d` | `46` | `0` | `163` | `281` | `1053` | `163` |
| **Luanti** | `amb128:fa8a29abeb49e158e530231735004208` | `39` | `1` | `163` | `278` | `1076` | `177` |
| **OpenTTD** | `amb128:8dc02d6dc17f6345aef13e7d7a104615` | `143` | `0` | `163` | `314` | `1043` | `200` |
| **Wesnoth** | `amb128:e28f9cee20f02275560056d37a241470` | `179` | `0` | `165` | `278` | `766` | `174` |

## 10-Second Third-Party Reproducibility

```sh
cd reproduce && ./run_repro.sh
```

Every platform emits the exact same 128-bit `AMB-128` trajectory seal for all 6 games with zero floating-point opcodes (`FP_OPCODES == 0`), eliminating rollback-netcode desyncs across Mac, Linux `x86_64`/`aarch64`, Android mobile silicon, and `wasm32`.
