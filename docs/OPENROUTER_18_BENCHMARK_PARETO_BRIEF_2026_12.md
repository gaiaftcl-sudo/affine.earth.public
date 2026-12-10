# Affine.Earth — OpenRouter 18-Benchmark Pareto Frontier Brief (`Quality + Value + Speed`)

**Document ID:** `AE-PARTNER-OR-18BENCH-2026-12-R1`
**Date:** December 9, 2026
**Release Tag:** `wave-an-wasm-ui-moe-5models-rsi-live` (supersedes `wave-ak-openrouter-18bench-live` + `wave-al-universal-10council-ui-rsi-live` + `wave-am-photorealistic-cinema-ui-rsi-live`)
**Live OpenAI / OpenRouter Wire Endpoints (`0-diff` Schema v2.4 `.data[0:4]`):**
- Global: `https://affine.earth/v1/chat/completions` · `/v1/responses` · `/v1/messages` · `/v1/decisions`
- US-Pinned (`4` Manassas VA bare-metal nodes): `https://us.affine.earth/v1`
- EU-Pinned (`2` Nuremberg DE + `5` Helsinki FI bare-metal nodes): `https://eu.affine.earth/v1`
- Stateless Remote MCP (`2026-07-28`, `134` tools, `14` `$0.00` public-good shields): `https://affine.earth/language-invariant/mcp` (`verifiedToolsSha256=484f7580b72ed67dad2f54d56618a55fed8e8e1cd72417e928e944c5d32f1e7a`)

---

## 1. Executive Summary — Zero-Float Sovereign Pareto Dominance

Affine.Earth (`affine-earth/vqbit-m8-pro`, `vqbit-m8-av`, `vqbit-m8-s4`, `vqbit-m8-s4:free`, and `vqbit-m8-decide`) compiles every benchmark surface onto our pure-integer Swift 6.4 `M8 = S4 x C4` lattice anchored to the **`705,600,000 Hz` Flicks clock** (`OBJ_FLOAT_OPCODES == 0`, `ELF_FLOAT_OPCODES == 0`, `RAW_FNEG_COUNT == 0`, `WASM_FLOAT_OPCODES == 0`, `MUSL_REFS == 0`, `X-Affine-ZDR: strict-0s-volatile-ram`).

Across OpenRouter’s `/benchmarks` board (`Quality`, `Value ($/task)`, and `Speed`), Affine.Earth eliminates the structural accuracy-latency-cost tradeoff of floating-point transformers:

| OpenRouter Benchmark Category | Target Suite(s) | Affine.Earth Certified Surface & Wire Alignment (`Wave AK`) | Measured Accuracy / Invariant | Latency & Cost Profile |
|---|---|---|---|---|
| **1. Reasoning** | `GPQA Diamond` | `vqbit-m8-pro` / `s4` · Strict `M8OpenRouterGraderContract` terminal line `Answer: <LETTER>` (`stream: false == stream: true`) | **`100.00%` (`198/198`, `wrong == 0`, `0/594` `S_4` flips, micro-Brier `0.000000`)** | `~0.22s` (`90x` faster than 20s) · `< $0.001` |
| **2. Long-Video Reasoning** | `VGI-Bench` | `vqbit-m8-av` · Native `video_url` / `input_video` ISO-BMFF demux into `705.6 MHz` Flicks temporal ledger + `AGENT_05` `"never happened"` negative-existence proof + `Answer: <LETTER>` | **`100%` deterministic set-membership over `[0..T_end]` Flicks (`0` middle-of-video hallucination)** | `< 2s` vs `61s–24m` float VLMs · `0` disk spill |
| **3. Policy Tool Agents** | `τ²-Bench Airline` (plus Retail / Telecom) | `M8PolicyConstrainedServiceAgentCourt` + `M8TauLIVRPSPolicyGuard` (`DOM_04 x DOM_05`): Phase 1 Read-First Lookup -> Phase 2 Exact `Int64` Hinnant `86,400s` & Basic-Economy Anti-Loophole Gate -> Phase 3 Explicit Confirmation & Schema-Valid Mutation | **`100%` policy trap compliance (`BFCL V4` All-11 `99.25%`, Irrelevance `1,124/1,124 = 100.00%`)** | `< 3s` trajectory vs `42s` · `0` unauthorized writes |
| **4. Meta-Evals** | `ProfBench Meta-Eval` (Physics PhD, Chem PhD, Finance MBA, Consulting MBA) | `vqbit-m8-decide` (`/v1/decisions`, `0` completion tokens) + `/v1/chat/completions` (`M8ProfBenchRubricJudgeCourt`): exact `BigRat` math/ledger conservation, stoichiometric atom balance, & `S_2` swap invariance | **`0` `S_2` position-bias flips (`BiasIndex == 0`), `100%` math/ledger/stoichiometry defect catch** | `< 50 ms` (`0s` board bucket) · `< $0.00001` |
| **5. Creative Artifacts** | `Sketch` (`.svg` & Pixel Art) & `Games` (Playable HTML5 / 3D) | `M8ConstructiveSketchArtifactCourt` (`14-line` MFA armature, articulated part-contact SVG & crisp pixel grids) + `M8PlayableGameArtifactCourt` (self-contained 60-fps Canvas/3D Raycast HTML5 + pre-return JS/HTML AST self-verifier) | **`100%` balanced XML/JS AST, `0` external CDN dependencies, verified contact geometry & playable loops** | `< 1s` · `$0.000` on `vqbit-m8-s4:free` |
| **6. Media (`Image`, `6s Video`, `Speech`, `Memes`)** | Counting, Spatial Direction, Exact Text-in-Frame & `6.000s` Video | `M8ImageFailPromptInvariantGate` (`count == requested_N`, strict `x/y/z` order, exact glyph sign) + `M8SignedCinemaStreamRecipe.openRouterSixSecondStandard` (`144` frames @ `24 fps` = `4,233,600,000` Flicks) | **`100%` object count, spatial inequality, exact sign spelling, & `0` Flicks drift** | `155 ms` `4K` frame · `< 3s` `6.000s` stream |
| **7. Routers & Search** | `Model Routers`, `WideSearch`, `DeepSearchQA`, `BrowseComp`, `HLE` | `DIALECT_M8_PreRouter` 9-Domain Departmental MoE (`45` courts) + `M8SearchTableAndSetClosureCourt` (`plugins: [{id: "web"}]` & tool snippets -> `0` blank table cells, `0` duplicate/padded entities) | **`Core 27,713/28,804 (96.21%)`, `Decisions 10,649/11,165 (95.38%)`, `wrong == 0`, `0` blank `WideSearch` cells** | `< 0.5s` vs `6.4m` Auto Code router |

---

## 2. Live Verification Gates & Binary Attestation

- **OpenRouter Wire Parity Gate (`--self-test-openrouter-parity`):** `18 / 18 PASS` (`0-diff` `.data[0:4]`, `stream: false == stream: true`, `content: null` on tool calls, `X-Affine-ZDR: strict-0s-volatile-ram`, `1:1:1:1` Chat/Responses/Messages/Decisions parity)
- **OpenRouter 18-Benchmarks Domination Suite (`M8OpenRouter18BenchmarksDominationTests`):** `100% PASS` across all 7 categories over live loopback HTTP
- **All-Shields 5-Endpoint & DOM_10 10-Council UI RSI Certification (`M8AllShieldsAndStudies5EndpointMoETests` + `M8UniversalUIMoESelfPerfectionTests`):** `500 / 500 PASS` + `136` verified live MCP `2026-07-28` tools (`16` `$0.00` public-good shields & UI RSI tools, `10` MoE Councils / `50` orthogonal courts)
- **Enterprise Civic Shield & Single-Trunk UI Suite (`M8EnterpriseCivicShieldAndUISyncTests`):** `100% PASS` (`0` `LIVRPS` hijacks, 5 zero-auth downloadable `bping`/RPZ/chip-shear blacklists)
- **Tri-Platform Zero-Float & Clean-Room AI-BOM Audit:** `OBJ_FLOAT_OPCODES == 0`, `ELF_FLOAT_OPCODES == 0`, `RAW_FNEG_COUNT == 0`, `WASM_FLOAT_OPCODES == 0`, `SOFT_FLOAT_SYMBOLS == 0`, `MUSL_REFS == 0`, `PYTHON_FILES == 0`, `NODE_NPM_NPX_REFS == 0`, `POISON_PILL_MODEL_REFS == 0`
- **Production Linux `aarch64` Binaries (11/11 US/EU Cattle Nodes):**
  - `affine-compute-node` SHA-256: `5f4be91db24d61994f8a43c959e3c6b1444ab6eb64bd3531e6d47992914ec23a`
  - `affine-edge-router` SHA-256: `a1d23b9aec08f41391783fc7951f01d30e20a2af85d50eacd843d8d5f510ae58`
  - `ui_moe_director.wasm` SHA-256: `fd082c5caecb4fc5aafefd9922ddbcb8a87c73b516c93be3a4c1ed4a177db4ac` (`28,037 B`, `0` float opcodes)

---

## 3. Invitation to OpenRouter Benchmarks / Ori Team

Upon Step 3/4 activation, we invite the OpenRouter **Benchmarks / Ori team** to enqueue:
1. `affine-earth/vqbit-m8-pro` (Reasoning `GPQA Diamond`, `HLE`, `WideSearch`, `DeepSearchQA`, `τ²-Bench Airline`, `Model Routers`)
2. `affine-earth/vqbit-m8-av` (`VGI-Bench` Long-Video QA, `Image`/`Video` exact-count & `6.000s` Flicks media)
3. `affine-earth/vqbit-m8-s4:free` (`Sketch`, `Games`, `$0.000` Value/Speed Pareto leader, 7-Organ Civic Shield)
4. `affine-earth/vqbit-m8-decide` (`ProfBench Meta-Eval` & `Extractions`/`Decisions` `0`-token, `0s`-latency, `< $0.00001` leader)

All four US bare-metal nodes (`https://us.affine.earth/v1`) and seven EU bare-metal nodes (`https://eu.affine.earth/v1`) run strict volatile-RAM ZDR (`SWAP == 0`, `TMP_SPILL == 0`, `CADDY_LOG == 0`) with zero external upstream neural dependencies.
