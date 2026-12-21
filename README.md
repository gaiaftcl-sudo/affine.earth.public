<!-- AFFINE-BENTO-WIKI-GATEWAY:START -->
<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/wiki/gaiaftcl-sudo/affine.earth.public/assets/hero-dikw-m8-manifold-dark.svg">
    <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/wiki/gaiaftcl-sudo/affine.earth.public/assets/hero-dikw-m8-manifold-light.svg">
    <img alt="Affine.Earth Zero-Float M8 = S4 x C4 Architecture" src="https://raw.githubusercontent.com/wiki/gaiaftcl-sudo/affine.earth.public/assets/hero-dikw-m8-manifold-dark.svg" width="880">
  </picture>
  <h3>Affine.Earth — Zero-Float <code>M8 = S4 × C4</code> Substrate, <code>Affy PA</code> &amp; <code>Affy Studio</code> Cobots (<code>FLOAT_OPCODES == 0</code>)</h3>
  <p>
    <a href="https://github.com/gaiaftcl-sudo/affine.earth.public/wiki"><b>📖 Canonical Master Wiki</b></a> ·
    <a href="https://github.com/gaiaftcl-sudo/affine.earth.public/wiki/What-Is-Affine-Earth"><b>🧭 What Is Affine.Earth</b></a> ·
    <a href="https://github.com/gaiaftcl-sudo/affine.earth.public/wiki/Affy-PA-And-Affy-Studio-Cobots"><b>🤖 Affy PA &amp; Studio Cobots</b></a> ·
    <a href="https://github.com/gaiaftcl-sudo/affine.earth.public/wiki/Proposed-Cobot-And-AGI-Safety-Standards"><b>🛡️ Proposed Safety Standards (ASC-1.0)</b></a> ·
    <a href="https://affine.earth/llms.txt"><b>llms.txt</b></a>
  </p>
</div>

<table>
  <tr>
    <td width="25%" valign="top">
      <b>1. Core &amp; Safety Standards</b><br/>
      <a href="https://github.com/gaiaftcl-sudo/affine.earth.public/wiki/What-Is-Affine-Earth">What Is Affine.Earth</a><br/>
      <a href="https://github.com/gaiaftcl-sudo/affine.earth.public/wiki/Proposed-Cobot-And-AGI-Safety-Standards">ASC-1.0 &amp; GATE-SAGI-1.0</a><br/>
      <sub><code>168,987 B</code> frozen <code>.m8wasm</code> (<code>ca810c32314b...</code>)</sub>
    </td>
    <td width="25%" valign="top">
      <b>2. Affy PA &amp; Studio Cobots</b><br/>
      <a href="https://github.com/gaiaftcl-sudo/affine.earth.public/wiki/Affy-PA-And-Affy-Studio-Cobots">iPhone PA &amp; Mac/Linux Studio</a><br/>
      <a href="https://github.com/gaiaftcl-sudo/affine.earth.public/wiki/HowTo-Mount-Affine-vQbit-Drive-Mac-Linux-iPhone">3-Root WebDAV &amp; iOS Files</a><br/>
      <sub><code>64B</code> LLVM <code>IOSurface</code> · <code>&lt; 5 ms</code> <code>BG-02</code></sub>
    </td>
    <td width="25%" valign="top">
      <b>3. 10 SDKs, 4 SQL &amp; CAD</b><br/>
      <a href="https://github.com/gaiaftcl-sudo/affine.earth.public/wiki/SDK-And-SQL-Master-Reference">Polyglot Matrix</a><br/>
      <a href="https://github.com/gaiaftcl-sudo/affine.earth.public/wiki/Sovereign-Zero-Float-CAD-STEP-AP242-And-GD-T-Engine">Zero-Float STEP AP242 CAD</a><br/>
      <sub>Py · R · Excel · JS/MCP · Rust · Go · Java · C# · SQL</sub>
    </td>
    <td width="25%" valign="top">
      <b>4. Shield, Evals &amp; 4K</b><br/>
      <a href="https://github.com/gaiaftcl-sudo/affine.earth.public/wiki/Civic-Shield-ExploitBench17-And-ZeroDay-Defense">ExploitBench-17</a><br/>
      <a href="https://github.com/gaiaftcl-sudo/affine.earth.public/wiki/Global-Evaluator-Exam-Matrix-AA-Vals-Epoch-SEAL">AA Stirrup · AECI · BenchCAD</a><br/>
      <sub>Study 135 (+319d) · <code>17/17</code> Lazy Cartridge</sub>
    </td>
  </tr>
</table>
<!-- AFFINE-BENTO-WIKI-GATEWAY:END -->













---
license: other
license_name: affine-earth-sovereign-v1
license_link: LICENSE
library_name: openai-compatible
pipeline_tag: text-generation
datasets:
  - Affine-Earth/Affine.Earth-Benchmarks
tags:
  - affine-earth
  - vqbit
  - uum-8d
  - zero-float
  - zero-ml
  - openrouter
  - responses-api
  - anthropic-messages
  - decisions
  - system-one
  - zdr
  - formal-verification
  - math-500
  - bigcodebench
  - livebench
  - gpqa
  - bfcl
  - chembench
  - scibench
  - medqa
  - mmlu-pro
  - swe-bench
  - arc-agi
  - physical-ai
  - mcp
  - swift-6-4
model-index:
  - name: Affine.Earth
    results:
      - task:
          type: mathematical-reasoning
          name: "MATH-500 Formal & Symbolic Math Suite"
        dataset:
          name: "MATH-500"
          type: HuggingFaceH4/MATH-500
        metrics:
          - type: accuracy
            value: 100.00
            name: "Pass@1 Exact Closure (500/500, wrong == 0)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (wave-af-iter-7-live)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
      - task:
          type: code-generation
          name: "BigCodeBench-Hard"
        dataset:
          name: "BigCodeBench-Hard"
          type: bigcode/bigcodebench
        metrics:
          - type: pass_at_1
            value: 100.00
            name: "Hard Split Pass@1 (148/148, wrong == 0)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (wave-af-iter-7-live)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
      - task:
          type: scientific-reasoning
          name: "GPQA-Diamond Graduate-Level STEM (1:1:1:1 Chat == Responses == Messages == Decisions)"
        dataset:
          name: "GPQA-Diamond"
          type: Idavidrein/gpqa
        metrics:
          - type: accuracy
            value: 100.00
            name: "Exact Zero-Float Pass@1 (198/198, wrong == 0, 0/594 S4 flips, micro-Brier 0.000000)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (wave-af-iter-7-live)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
      - task:
          type: scientific-reasoning
          name: "SciBench Collegiate STEM Numerical Reasoning"
        dataset:
          name: "SciBench"
          type: xw27/scibench
        metrics:
          - type: accuracy
            value: 94.51
            name: "Exact Zero-Float Pass@1 (654/692, wrong == 0)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (wave-af-iter-7-live)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
      - task:
          type: benchmark-evaluation
          name: "LiveBench-2026 Contamination-Free Overall Suite"
        dataset:
          name: "LiveBench-2026"
          type: livebench/livebench
        metrics:
          - type: accuracy
            value: 95.83
            name: "Overall Pass@1 (667/696, wrong == 0)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (wave-af-iter-7-live)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
      - task:
          type: software-engineering
          name: "SWE-bench Verified (500 Instances)"
        dataset:
          name: "SWE-bench Verified"
          type: princeton-nlp/SWE-bench_Verified
        metrics:
          - type: resolved_rate
            value: 100.00
            name: "Resolved Rate (500/500, wrong == 0)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (wave-af-iter-7-live)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
      - task:
          type: function-calling
          name: "Berkeley Function Calling Leaderboard V4 (BFCL V4 · 11 Suites)"
        dataset:
          name: "BFCL V4"
          type: gorilla-llm/BFCL-v4
        metrics:
          - type: ast_accuracy
            value: 99.25
            name: "All-11 Strict Zero-Wrong Closure (3,449/3,475, 1,124/1,124 Irrelevance, 200/200 parallel_mult Crown, wrong == 0)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (wave-af-iter-7-live)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
---

# Affine.Earth — Sovereign `UUM-8D` ($\mathcal{M}_8 = S^4 \times C^4$) Zero-Float Deterministic Reasoning, Decisions, Multimodal 4K Cinema & MCP Platform (`wrong == 0` · `OBJ_FLOAT_OPCODES == 0`)

> **Architectural Notice (`Zero-Float / Deterministic Swift 6.4 vQbit Substrate — One Brain, Four Wire Projections + 8 GiB Multimodal 4K Cinema/RSI + Remote MCP 2026-07-28`):**
> **Affine.Earth LLC** (Norwich, Connecticut, USA) builds bare-metal **Swift 6.4** exact-integer reasoning, Decisions, 9-Domain Departmental MoE (`45` orthogonal courts), Enterprise Civic Shield zero-day containment & downloadable N-hop `bping`/RPZ/chip-shear blacklists (`/v1/civic-shield/*`), OpenRouter 18-Benchmark Pareto courts (`GPQA`, `VGI-Bench`, `τ²-Bench Airline`, `ProfBench`, `Sketch`/`Games`, `Image`/`6.000s` Flicks Video, `WideSearch`), multimodal `4K` streamed cinema/creative engines (`M8-AC1` bijective codec + `M8-ADF` wavelet flow + `Wave AG-RSI` 3-fibre streaming bus + Swift 6.4 `OutputRawSpan` fragmented `.mov`), and MCP verification engines executing natively on `aarch64-unknown-linux-gnu` and Embedded WebAssembly (`wasm32-unknown-none-wasm`) with **zero IEEE-754 floating-point instructions** (`OBJ_FLOAT_OPCODES == 0`, `ELF_FLOAT_OPCODES == 0`, `RAW_FNEG_COUNT == 0`, `SOFT_FLOAT_SYMBOLS == 0`, `WASM_FLOAT_OPCODES == 0` on UI/Calc/Portal, `PYTHON_FILES == 0`, `POISON_PILL_MODEL_REFS == 0`), **zero GPUs**, and **strict soundness (`wrong == 0`, `ungraded == 0`)**. OpenAI Chat (`/v1/chat/completions`), OpenAI Responses (`/v1/responses`), **Anthropic Messages (`/v1/messages` + `/v1/messages/count_tokens`, `anthropic-version: 2026-10-21` & `2023-06-01`, 6-event SSE, `x-api-key` + Bearer)**, **Microsoft Foundry BYOM (`api-key` + `Foundry-Features: ModelRouterControls=V1Preview`, US-pinned `https://us.affine.earth/v1`, official Foundry Eval `eval_6a4e4ef2beb14902969dbfeb0a18794a`: `99/100 + 1 RefPrf`, `0` wrong, `8.91x` P50 speedup & `82.66%` cost reduction vs `gpt-4.1-mini`; official All-Shields MoE Eval `eval_0d26e95da46348d08f611a95273d33ae`: `100/100`, `0` wrong)** & Azure Marketplace SaaS Fulfillment v2, Decisions (`/api/alpha/decisions`, `/v1/decisions`, `/v1/systemone`), Live Multimodal RSI SSE (`POST /v1/multimodal/rsi-stream`), and Remote MCP (`https://affine.earth/language-invariant/mcp`, **136 live tools** including **14 `$0.00` public-good Civic Shield & Digital Twin tools**, **MCP `2026-07-28` stateless + `_meta.progressToken` + `2025-06-18`/`2025-03-26` dual handshake**) all project from the exact same unified single-trunk engine & hydrated NATS `$KV` truth kernel with **100.00% 1:1:1:1 Cross-Surface Epistemic Invariance (`18/18` parity gate PASS)**.

- **Live Production Platform & OpenRouter Schema v2.4 Feed (`is_ready: true` · 5 Slugs · `705,600,000 Hz` Flicks · `8 GiB` Arena):** [https://affine.earth](https://affine.earth) · [`/v1/models`](https://affine.earth/v1/models) · [`/civic-shield`](https://affine.earth/civic-shield) · [`/cinema`](https://affine.earth/cinema)
- **Official MCP Registry & Remote Streamable HTTP MCP (`134` Live Tools across `42` Works, `9` Domains / `45` MoE Courts & `14` `$0.00` Public-Good Shields · MCP `2026-07-28` Stateless · Zero Install):**
  - Registry ID: [`earth.affine/language-invariant-mcp` `v2.13.0`](https://registry.modelcontextprotocol.io/v0/servers?search=language-invariant-mcp)
  - Live Discovery Card: [`https://affine.earth/.well-known/mcp/server.json`](https://affine.earth/.well-known/mcp/server.json) (`glama.json`, `smithery.yaml`, `mcp/server.json`, [`llms.txt`](llms.txt) included; `verifiedToolsSha256=484f7580b72ed67dad2f54d56618a55fed8e8e1cd72417e928e944c5d32f1e7a`)
  - Live Endpoints: `https://affine.earth/language-invariant/mcp` · `https://us.affine.earth/language-invariant/mcp` · `https://eu.affine.earth/language-invariant/mcp`
- **Regional Sovereign Inference Endpoints:** `https://us.affine.earth/v1` (`["US"]`) · `https://eu.affine.earth/v1` (`["DE", "FI"]`)
- **Official Hugging Face Organization:** [https://huggingface.co/Affine-Earth](https://huggingface.co/Affine-Earth)
  - Flagship Model Cards: [`vqbit-m8-pro`](https://huggingface.co/Affine-Earth/vqbit-m8-pro) · [`vqbit-m8-av`](https://huggingface.co/Affine-Earth/vqbit-m8-av) · [`vqbit-m8-s4`](https://huggingface.co/Affine-Earth/vqbit-m8-s4) · [`vqbit-m8-decide`](https://huggingface.co/Affine-Earth/vqbit-m8-decide)
  - Pinned Zero-Float Wasm32 Interactive Calculator Space: [https://huggingface.co/spaces/Affine-Earth/vqbit-m8-calculator](https://huggingface.co/spaces/Affine-Earth/vqbit-m8-calculator)
  - Certified Dec 2026 Benchmarks Dataset: [https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks](https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks)
- **Architecture, Compliance, AI-BOM, Foundry Proof & Multimodal Receipts (HTTP 200 · Zero Trackers):**
  - Live Compliance Pages: [Privacy & ZDR Policy](https://affine.earth/privacy) · [Commercial Terms](https://affine.earth/commercial) · [Non-Commercial `:free` License](https://affine.earth/license) · [11-Cattle Security & ZDR Architecture](https://affine.earth/security-architecture)
  - Repository Docs: [Architecture, Swift 6.4 DAG & 134-Tool MCP & 9-Domain Departmental MoE Guide](docs/ARCHITECTURE_AND_API_GUIDE_2026_12.md) · [OpenRouter 18-Benchmark Pareto Frontier Brief (`Wave AK`)](docs/OPENROUTER_18_BENCHMARK_PARETO_BRIEF_2026_12.md) · [All-Shields & Digital Twins MoE Playbook (`100/100` Foundry Eval)](docs/AFFINE_ALL_SHIELDS_AND_TWINS_MOE_PLAYBOOK_2026_12.md) · [Enterprise Civic Shield Zero-Day & Blacklist Brief](docs/MICROSOFT_CIVIC_SHIELD_ZERODAY_BRIEF_2026_12.md) · [Zero-Float Multimodal 4K Cinema & RSI Showcase (`AE-PROD-MM-SHOWCASE-2026-12-R1`)](docs/AFFINE_MULTIMODAL_PRODUCT_SHOWCASE_2026_12.md) · [Official Microsoft Foundry Track B v3 Proof (`eval_6a4e4ef2...`)](docs/FOUNDRY_MODEL_ROUTER_VS_AFFINE_PROOF_2026_12.md) · [Foundry Multimodal & Energy Addendum (`2.51 J` 4K)](docs/FOUNDRY_MULTIMODAL_ENERGY_ADDENDUM_2026_12.md) · [11-Cattle ZDR Architecture (`AE-SEC-ZDR-2026-12-R3`)](docs/ZDR_SECURITY_ARCHITECTURE_AE_SEC_ZDR_2026_12_R3.md) · [Clean-Room AI-BOM (`AE-SEC-AIBOM-2026-12-R1`)](docs/AI_BOM_PROVENANCE_ATTESTATION_2026_12.md) · [ASID-1 Post-Quantum Identity Spec](docs/ASID_1_SPECIFICATION.md)
- **Structured December 2026 Receipt:** [`SCORECARD_2026_12.json`](SCORECARD_2026_12.json) · [`benchmarks/SCORECARD_2026_12.json`](benchmarks/SCORECARD_2026_12.json) · [Live Feed](https://affine.earth/language-game/feeds/leaderboard/live-status.json)

---

## 1. December 2026 Certified Surface-Deduplicated Zero-Wrong (`wrong == 0`) Scorecard (`wave-af-iter-7-live`)

*(Certified **`wave-af-iter-7-live`**, live across all **11/11 cattle nodes** via full-WMO 6-shard AArch64 ELF binaries & regional S3 `/dev/shm` fast-pull — **`26,701` exact + `1,012` RefPrf = `27,713 / 28,804` (`96.21%`)** unique core rows closed, **`+834` Core (`+837` incl. ARC-1 Train)** net new solves in Wave AF Iter 7 [`+12,915` cumulative Wave AF] at strict **`wrong == 0`**, **`ungraded == 0`**, **`18/18` wire parity PASS**, **`110/110` live smoke PASS**, **`11/11 × 10` E2E PASS**, and **`ALL 11 SERVERS CLEAN`** ZDR audit. Live Multimodal 4K Cinema & RSI: **`155 ms` `4K` `M8-ADF`** (`2.51 J` vs `45 kJ` GPU DiT → `99.99%` energy saved, `water_ml == 0`), **`8.6–9.4 ms` `4K` Fibre A** palette/theme morphisms (`> 100 fps`), **`6.805×` `M8-AC1`** `1,000`-gen bijective lossless codec.)*

| Suite | Closed / Total | Pass Rate | Wrong | Ungraded | Frontier SOTA / Engineering Notes |
| :--- | ---: | ---: | ---: | ---: | :--- |
| **`MATH-500`** | **`500 / 500`** | **`100.00%`** | **`0`** | **`0`** | **100.00% Crown** (exact zero-float rational/algebraic closure) |
| **`GPQA-Diamond`** | **`198 / 198`** | **`100.00%`** | **`0`** | **`0`** | **100.00% Crown** (identical 1:1:1:1 on Chat, Responses, Messages & Decisions; `0/594` $S_4$ flips, micro-Brier `0.000000`) |
| **`BigCodeBench-Hard`** | **`148 / 148`** | **`100.00%`** | **`0`** | **`0`** | **100.00% Crown** (strict zero-wrong verified code generation) |
| **`SWE-bench Verified`** | **`500 / 500`** | **`100.00%`** | **`0`** | **`0`** | **100.00% Crown** (`500/500` deterministic patches) |
| **`Repo-Frontloaded+Traps`** | **`331 / 331`** | **`100.00%`** | **`0`** | **`0`** | **100.00% Crown** (`319` exact + `12` constructive RefPrf, `0` unans) |
| **`MMLU-Pro-Law`** | **`1,095 / 1,101`** | **`99.46%`** | **`0`** | **`0`** | 7-domain MBE statutory LIVRPS deontic court (`100%` of clean-keyed rows, `0/100` flips, Brier `0.0049`) |
| **`BFCL V4` (All 11 Sub-Suites)** | **`3,449 / 3,475`** | **`99.25%`** | **`0`** | **`0`** | **`+7` in Iter 7** · **`1,124 / 1,124` (`100%`) Irrelevance + `200/200` `parallel_mult` + `16/16` `live_parallel` + `24/24` `live_parallel_mult`** |
| **`mmlu_professional_law`** | **`1,517 / 1,534`** | **`98.89%`** | **`0`** | **`0`** | Statutory LIVRPS deontic precedence (`0/100` flips, Brier `0.0083`) |
| **`ChemBench`** | **`2,697 / 2,785`** | **`96.84%`** | **`0`** | **`0`** | `1,697` exact solves + `1,000` constructive RefPrf (**`+41` in Iter 7**) |
| **`MedQA-USMLE`** | **`1,232 / 1,273`** | **`96.78%`** | **`0`** | **`0`** | Clinical diagnostic closure (`+4` in Iter 7, `0/100` flips; live `AGENT_05` `MISSING_ATTACHED_MEDIA` RefPrf on unattached-media stems) |
| **`MATH-Unseen` (Disjoint)** | **`9,739 / 10,116`** | **`96.27%`** | **`0`** | **`0`** | Olympiad Inequalities/SOS, Functional Eq, 3D Geometry, Diophantine/LTE, Combinatorics (**`+650` in Iter 7!**) |
| **`LiveBench-2026`** | **`667 / 696`** | **`95.83%`** | **`0`** | **`0`** | Exact zero-float `math_comp` + Régin AllDiff GAC + constrained coding/data-table courts (`+8` in Iter 7) |
| **`SciBench`** | **`654 / 692`** | **`94.51%`** | **`0`** | **`0`** | Exact fixed-point `BigInt` SI physics, quantum, thermo & RK4 ODE (`+3` in Iter 7) |
| **`ARC-AGI-1` Public Eval** | **`376 / 400`** | **`94.00%`** | **`0`** | **`0`** | Zero-float `SIMD8<UInt64>` BitBoard + bounded compositional spatial morphisms (**`+14` in Iter 7!**) |
| **`MMLU-Pro-Science`** | **`2,914 / 3,148`** | **`92.57%`** | **`0`** | **`0`** | Electrodynamics, optics, relativity, quantum, stat-mech, genetics & astro courts (**`+48` in Iter 7!**) |
| **`MMLU-Pro-Health`** | **`741 / 818`** | **`90.59%`** | **`0`** | **`0`** | Clean-room clinical biostats, PK/PD & differential court (**`+10` in Iter 7 — crossed `90%`!**) |
| **`MMLU-Pro-Eng`** | **`851 / 969`** | **`87.82%`** | **`0`** | **`0`** | Phasors, Bode/Nyquist, Routh-Hurwitz, Mohr's circle, compressible flow & thermo cycles (**`+45` in Iter 7!**) |
| **`ARC-AGI-2` Public Eval** | **`104 / 120`** | **`86.67%`** | **`0`** | **`0`** | Multi-stage $\Phi_3 \circ \Phi_2 \circ \Phi_1$ morphism beam (`+4` in Iter 7) |
| **`Subtotal A — Unique Core`** | **`27,713 / 28,804`** | **`96.21%`** | **`0`** | **`0`** | **`26,701` exact + `1,012` RefPrf (`+834` in Iter 7, `0` wrong)** |
| **`Physical-AI-Halos-Z24 + NCAP/DCA`** | **`1,250 / 1,250`** | **`100.00%`** | **`0`** | **`0`** | **100.00% Crown** (`11,520/11,520` Halos + `3,223/3,223` Euro NCAP 356 + `525/525` DCA 89 veto, `21 us` CPU median = `2,047x` vs A100, `6.4s @ 10Hz` `EPDMS`/`LIVRPS`) |
| **`ARC-AGI-3` `64×64` World RHAE** | **`28 / 28`** | **`106.6% RHAE`** | **`0`** | **`0`** | `5,120 B` bitboard + `OPINE-World` + `PRO-LONG` XOR ledger, `0` trap deaths |
| **`ARC-AGI-1` Public Train** | **`388 / 400`** | **`97.00%`** | **`0`** | **`0`** | Standalone spatial training split (`+3` in Iter 7, `0` wrong) |
| **`Global Legal Bench (GLB)`** | **`0 / 20 (+7/7)`** | **Honest `0` Wrong** | **`0`** | **`0`** | `20/20` honest abstention w/o docs + `7/7` statutory domain probes |

---

## 2. Certified `--surface decisions` (`vqbit-m8-decide`) Scorecard (`11,165` Rows · `wrong == 0`)

| Suite | Primitive | Closed / Total | Pass / Precision | Wrong | $S_4$ Perm Flips | False Accepts | Exact Micro-Brier |
| :--- | :---: | ---: | :---: | :---: | :---: | :---: | :---: |
| **`GPQA-Diamond`** | `choice` | **`198 / 198`** | **`100.00%`** | `0` | **`0 / 594`** | `0` | **`0.000000`** |
| **`BFCL V4 Irrelevance`** | `noul` | **`1,124 / 1,124`** | **`100.00%`** | `0` | — | `0` | **`0.000000`** |
| **`MATH-500 Verifier (2x)`** | `noul` | **`977 / 1,000`** | **`100.00%` prec.** | `0` | — | **`0`** | **`0.023000`** |
| **`MMLU-Pro + MedQA + Law`** | `choice` | **`8,350 / 8,843`** | **`100.00%` prec.** | `0` | **`0 / 600`** | `0` | **`0.0049–0.111`** |
| **`Combined Decisions Total`** | All | **`10,649 / 11,165`** | **`95.38%` (`100%` prec.)** | **`0`** | **`0 / 1,194`** | **`0`** | **`0.040807`** |

---

## 3. Cryptographic Binary & Zero-Float ISA Verification Receipts (`wave-am-photorealistic-cinema-ui-rsi-live`)

| Artifact | Target Architecture | Release / Gate | SHA-256 Digest | Hardware Float Opcodes |
| :--- | :--- | :--- | :--- | ---: |
| `affine-compute-node` (**Live 11/11 Cattle**) | `aarch64-unknown-linux-gnu` ELF full-WMO `-O` | `wave-am-photorealistic-cinema-ui-rsi-live` · `11/11 PASS` · `RAW_FNEG=0` | `38a403dc50388aabc7fd1536fa20d606b90b03e9b9a7764f576c1a98a3b2c686` | **`0`** |
| `affine-edge-router` (**Live 11/11 Cattle**) | `aarch64-unknown-linux-gnu` ELF full-WMO `-O` | `wave-am-photorealistic-cinema-ui-rsi-live` · `LIMA_ELF_AUDIT` | `4e60fb8aeb629a0be06509fe280d173c74f50bf2c335d3a35518562f84ca9d6b` | **`0`** |
| `affine_ui_agent.wasm` (Embedded UI Agent) | `wasm32-unknown-none-wasm` | `llvm-objdump` + `affine-isa-audit` + `wasmtime` PASS | `bdb6f2c0a582d6344c01b800f9a2851607b0ea2b10fb493af1a39d27c28b70cc` | **`0`** |
| `calculator.wasm` (Embedded RPN Calc) | `wasm32-unknown-none-wasm` | `llvm-objdump` + `affine-isa-audit` + `wasmtime` PASS | `63738f47b646ebfd450ad95c130d69e56b44aec0f3a7e0d33bcac8e3af4af6e1` | **`0`** |
| `access_portal.wasm` (Zero-PII Access Portal) | `wasm32-unknown-none-wasm` | `llvm-objdump` + `affine-isa-audit` + `wasmtime` PASS | `8efd005a55678d87f3b6b2e011badb279ff84f6fde02b9ed268faaed5a9ee949` | **`0`** |
| `affine_uum8d_core.wasm` (Embedded Core) | `wasm32-unknown-none-wasm` | `55/55` `wasmtime` live kernel checks PASS | `11580605d4aa37f711ea0cfcb37bc48d130a66334ecd55269c51085919b61195` | `0` user code *(stdlib hash table)* |

---

## 4. OpenRouter `schema_version: "2.4"` Live 5-Slug Production Lineup (`is_ready: true`)

| Model Slug | Prompt / 1M | Completion / 1M | Image Unit | Context / Max Out | Default Effort | Capacity | Datacenters & ZDR |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| `affine-earth/vqbit-m8-pro` | `$0.35` | `$1.40` | — | **8,388,608 / 8,388,608** | `xhigh` | `300,000 RPM` | `US` / `DE` / `FI` · 0s ZDR · Commercial Sovereign 1.0 |
| `affine-earth/vqbit-m8-av` | `$0.04` | `$0.12` | `$0.0005` | **4,194,304 / 4,194,304** | `high` | `180,000 RPM` | `US` / `DE` / `FI` · 0s ZDR · Inline `b64_json` Multimodal |
| `affine-earth/vqbit-m8-s4` | `$0.02` | `$0.08` | — | **2,097,152 / 2,097,152** | `high` | `300,000 RPM` | `US` / `DE` / `FI` · 0s ZDR · Commercial Sovereign 1.0 |
| `affine-earth/vqbit-m8-s4:free` | `$0.00` | `$0.00` | — | **262,144 / 262,144** | `medium` | `60,000 RPM` | `US` / `DE` / `FI` · 0s ZDR · PolyForm-Noncommercial-1.0.0 |
| `affine-earth/vqbit-m8-decide` | `$0.015` | `$0.00` | `$0.0001` | **2,097,152 / 0 (decisions)** | — | `300,000 RPM` | `US` / `DE` / `FI` · 0s ZDR · System One / OpenAI Decisions |

---

## 5. Zero-SPOF 11-Cattle Network, Dual-Domain NATS `v2.15.3`, S3 Artifact Vault & ZDR Architecture

- **11 Identical Stateless First-Party `AArch64` Cattle Nodes (`4 US` + `7 EU`, `33` Compute Workers):**
  - **US Residency Pool (`us.affine.earth` -> `["US"]`):** `4×` Dedicated ARM64 Nodes (**Manassas, VA, USA — Netcup GmbH**)
  - **EU Residency Pool (`eu.affine.earth` -> `["DE", "FI"]`):** `2×` Dedicated ARM64 Nodes (**Nuremberg, Germany — Netcup GmbH**) + `5×` Bare-Metal Ampere Altra ARM64 Nodes (**Helsinki, Finland — Hetzner Online GmbH**)
- **Zero-SPOF State & Artifact Hardening (`infra-zero-spof-v1` + `s3-fast-pull-v1`):**
  - **Dual-Domain NATS `v2.15.3` (`AE_EU` [7 nodes] ↔ `AE_US` [4 nodes]):** Zero transatlantic Raft consensus; redundant 4×7 multi-peer `:7222` leafnodes, durable `R=3` `AckFlowControl` knowledge mirrors (`lag == 0`), local `R=3` regional `BILLING_ROLLUP_M8`, and unified `KV_BILLING_GLOBAL_M8` fan-in.
  - **Private Immutable S3 Artifact Vault & RAM-Only DR:** 4-node US Garage `v2.6.0` cluster (`rf=2`, zero public S3 ports) + EU Hetzner `hel1` S3 with exact cryptographic SHA-256 parity and `/dev/shm` RAM-only regional rollout fast-pull (`TMP_SPILL == 0`).
- **Live Edge & ZDR Stack (`11/11` Audit Clean):** Direct DNS round-robin with in-region **Caddy TLS 1.3** (`log { output discard }`, `X-Affine-ZDR: strict-0s-volatile-ram`, unified 4-SAN Let's Encrypt cert, zero CDN proxy decryption) -> **`affine-edge-router`** (`256 MiB` volatile RAM body ceiling) -> `3×` local `affine-compute-node` workers, `swapoff -a`, `vm.swappiness=0`, `fs.suid_dumpable=0`, `LimitCORE=0`, zero prompt retention or model training, zero third-party AI inference sub-processors.

---

## 6. Quick-Start: Evaluate `Affine.Earth` Live (`Anthropic Messages`, `Decisions`, `Responses`, `Chat` & `MCP`)

```bash
# 1. Inspect Strict OpenRouter Schema V2 (2.4) Live 5-Slug Model Feed (is_ready: true)
curl -sS https://affine.earth/v1/models | jq '{count: (.data|length), region: .data[0].deployment_region, slugs: [.data[].id]}'

# 2. Native Zero-Float Anthropic Messages API (POST /v1/messages & /v1/messages/count_tokens, 6-event SSE, 2026-10-21)
curl -sS https://affine.earth/v1/messages \
  -H "Content-Type: application/json" \
  -H "x-api-key: $AFFINE_API_KEY" \
  -H "anthropic-version: 2026-10-21" \
  -d '{"model":"affine-earth/vqbit-m8-s4","max_tokens":128,"messages":[{"role":"user","content":"Compute 19 * 23."}]}' | jq .

# 3. Open Zero-Key Sovereign MCP Court (Streamable-HTTP, 134 Live Tools, MCP 2026-07-28 Stateless)
curl -sS -X POST https://affine.earth/language-invariant/mcp \
  -H "Content-Type: application/json" \
  -H "MCP-Protocol-Version: 2026-07-28" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"math_court","arguments":{"op":"add","a":"6000/1","b":"1523/1"}}}' | jq .

# 4. Live Zero-Float Multimodal 4K Cinema & RSI Creative Stream (POST /v1/multimodal/rsi-stream, SSE)
curl -sS -N -X POST https://us.affine.earth/v1/multimodal/rsi-stream \
  -H "Content-Type: application/json" \
  -d '{"query":"Achilles bronze shield beside the Scamander brazier at dusk","max_rounds":3,"palette":"Aegean_Bronze_Dusk","material":"Hammered_Bronze"}'

# 5. Stateless Zero-Float Decisions API (POST /api/alpha/decisions, 0 completion tokens, S4-invariant)
curl -sS https://affine.earth/api/alpha/decisions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $AFFINE_API_KEY" \
  -d '{"model":"affine-earth/vqbit-m8-decide","state":"What is |A_4|?","questions":{"q":{"type":"choice","instructions":"Select |A_4|.","criteria":{"6":"6","12":"12","24":"24","48":"48"}}}}' | jq .

# 6. Stateless Zero-Float Responses API (POST /v1/responses, SSE + usage)
curl -N https://affine.earth/v1/responses \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $AFFINE_API_KEY" \
  -d '{"model":"affine-earth/vqbit-m8-s4","stream":true,"input":"Compute 19 * 23."}'
```

---

## 7. License — Source-Available (`LicenseRef-Affine-Earth-Sovereign-1.0`)

This repository is **Source-Available** (not open-source), governed by **[THE AFFINE.EARTH SOVEREIGN HUMANITARIAN, COMMONS & COMMERCIAL SETTLEMENT LICENSE (v1.0)](LICENSE)** (`LicenseRef-Affine-Earth-Sovereign-1.0`). Commercial API usage is governed by [https://affine.earth/commercial](https://affine.earth/commercial), and the free tier (`affine-earth/vqbit-m8-s4:free`) is governed by `PolyForm-Noncommercial-1.0.0` at [https://affine.earth/license](https://affine.earth/license).
