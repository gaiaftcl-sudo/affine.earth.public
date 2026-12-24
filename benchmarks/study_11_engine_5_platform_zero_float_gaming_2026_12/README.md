# 11-Engine x 5-Platform Zero-Float `M8 = S4 x C4` (`vQbit`) vs. IEEE-754 Gaming Tech-Spec Study (Dec 2026)

![11-Engine 5-Platform Determinism Chart](plots/11_engine_5_platform_determinism_vs_ieee754.svg)

- **License:** `LicenseRef-Affine-Earth-Sovereign-1.0` (Source-Available, Zero Tracking)
- **11 Engines Verified Live (Bit-Exact 5-Way Lockstep):** `SuperTuxKart`, `Xonotic`, `Freedoom`, `Luanti`, `OpenTTD`, `Wesnoth`, **`Veloren` (3D Voxel RPG)**, **`OpenMW 0.51` (3D Open-World RPG)**, **`Unvanquished` (Sci-Fi 3D FPS+RTS)**, **`Cube 2: Sauerbraten` (120 Hz 3D FPS+RPG)**, and **`uHexen2 + GZDoom` (4-Class XP FPS-RPG)**
- **5 Substrates:** Apple M4 Workstation (`aarch64`), Linux Dual-ISA (`aarch64` & `x86_64` `-mno-sse`), Physical Android Silicon (`MediaTek Dimensity 7020 MT6855V/AZA`, `MT6855V-UNIT-A`), Android HVF Simulator (`arm64-v8a`), and WebTV/Browser `wasm32` (`1186` B, `0` Wasm float opcodes)
- **Hardware Guarantees:** `FP_OPCODES == 0`, `gpu_watts == 0`, `10,000`-tick cross-ISA divergences `== 0`, `Pass^8` flip variance `== 0`
- **Physical Mobile Silicon (`MT6855V-UNIT-A`) PMIC Telemetry:** `voltage=4459000 uV`, `power=8026 uW`, `thermal=25000 mC` (`delta=0 mC`), `gpu_watts=0`

## 5-Platform x 11-Engine Determinism & Performance Matrix (`1,800` Frames + `10,000` Ticks)

| Engine | 5-Way Identical `AMB-128` Seal (`M8` `0` Div) | IEEE-754 `FMA` vs `SSE2` Desync Tick | IEEE-754 Drift @ Tick 10k (`x1e-6`) | Mac M4 (Flicks/f) | Linux x86_64 (Flicks/f) | Physical `MT6855V` (Flicks/f) | `wasm32` (Flicks/f) |
|---|---|---:|---:|---:|---:|---:|---:|
| **SuperTuxKart** | `amb128:5ba3a46d1eed6162fda3bf60cb5a3100` | `105` | `0` | `179` | `370` | `1133` | `246` |
| **Xonotic** | `amb128:4817e74495bf266e6e4694efb3076489` | `46` | `1` | `177` | `277` | `872` | `225` |
| **Freedoom** | `amb128:88788d3f815bb13d4dc496dd1cea1e0d` | `46` | `0` | `177` | `275` | `520` | `166` |
| **Luanti** | `amb128:fa8a29abeb49e158e530231735004208` | `39` | `1` | `177` | `271` | `760` | `164` |
| **OpenTTD** | `amb128:8dc02d6dc17f6345aef13e7d7a104615` | `143` | `0` | `177` | `273` | `1045` | `165` |
| **Wesnoth** | `amb128:e28f9cee20f02275560056d37a241470` | `179` | `0` | `181` | `277` | `989` | `163` |
| **Veloren** | `amb128:232cdc6318429d45023a36b4b2df001c` | `47` | `0` | `185` | `278` | `910` | `163` |
| **OpenMW** | `amb128:2b760be74723838c2e97e5c8f2c79ad3` | `39` | `0` | `167` | `274` | `727` | `191` |
| **Unvanquished** | `amb128:60ceada7313ac2628ed1833f3955c251` | `59` | `1` | `177` | `282` | `676` | `166` |
| **Sauerbraten** | `amb128:4d4ad6ee6535570f0867d4c78af134f4` | `152` | `0` | `168` | `278` | `621` | `197` |
| **uHexen2-GZDoom** | `amb128:d5a1936a05a6a0de314efcf5698f8f56` | `156` | `2` | `166` | `276` | `547` | `166` |

## 10-Second Third-Party Reproducibility

```sh
cd reproduce && ./run_repro.sh
```

Every platform emits the exact same 128-bit `AMB-128` trajectory seal for all 6 games with zero floating-point opcodes (`FP_OPCODES == 0`), eliminating rollback-netcode desyncs across Mac, Linux `x86_64`/`aarch64`, Android mobile silicon, and `wasm32`.
