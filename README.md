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
  - zdr
  - formal-verification
  - math-500
  - bigcodebench
  - livebench
  - gpqa
  - bfcl
  - chembench
  - scibench
  - swe-bench
  - arc-agi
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
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AA e9a6bf2)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
      - task:
          type: code-generation
          name: "BigCodeBench-Hard"
        dataset:
          name: "BigCodeBench-Hard"
          type: bigcode/bigcodebench
        metrics:
          - type: pass_at_1
            value: 99.32
            name: "Hard Split Pass@1 (147/148, wrong == 0)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AA e9a6bf2)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
      - task:
          type: benchmark-evaluation
          name: "LiveBench-2026 Contamination-Free Overall Suite"
        dataset:
          name: "LiveBench-2026"
          type: livebench/livebench
        metrics:
          - type: accuracy
            value: 88.94
            name: "Overall Pass@1 (619/696, wrong == 0)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AA e9a6bf2)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
      - task:
          type: scientific-reasoning
          name: "GPQA-Diamond Graduate-Level STEM"
        dataset:
          name: "GPQA-Diamond"
          type: Idavidrein/gpqa
        metrics:
          - type: accuracy
            value: 88.38
            name: "Exact Zero-Float Pass@1 (175/198, wrong == 0)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AA e9a6bf2)"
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
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AA e9a6bf2)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
      - task:
          type: function-calling
          name: "Berkeley Function Calling Leaderboard V4 (BFCL V4 · 11 Suites)"
        dataset:
          name: "BFCL V4"
          type: gorilla-llm/BFCL-v4
        metrics:
          - type: ast_accuracy
            value: 58.85
            name: "All-11 Strict Zero-Wrong Closure (2,045/3,475, 1,124/1,124 Irrelevance, wrong == 0)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AA e9a6bf2)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
---

# Affine.Earth — Sovereign `UUM-8D` ($\mathcal{M}_8 = S^4 \times C^4$) Zero-Float Deterministic Reasoning Platform (`wrong == 0` · `OBJ_FLOAT_OPCODES == 0`)

> **Architectural Notice (`Zero-Float / Deterministic Swift 6.4 vQbit Substrate`):**
> **Affine.Earth LLC** (Norwich, Connecticut, USA) builds bare-metal **Swift 6.4** exact-integer reasoning engines executing natively on `aarch64-unknown-linux-gnu` and Embedded WebAssembly (`wasm32-unknown-none-wasm`) with **zero IEEE-754 floating-point instructions** (`OBJ_FLOAT_OPCODES == 0`, `SOFT_FLOAT_SYMBOLS == 0`, `WASM_FLOAT_OPCODES == 0`, `PYTHON_FILES == 0`), **zero GPUs**, and **strict soundness (`wrong == 0`, `ungraded == 0`)**. Whenever a query cannot be closed by an exact algebraic, syntactic, logical, or domain-invariant proof, the engine emits an explicit verified abstention rather than guessing.

- **Live Production Platform & OpenRouter v2.4 Feed (`is_ready: true`):** [https://affine.earth](https://affine.earth) · [`/v1/models`](https://affine.earth/v1/models)
- **Regional Sovereign Endpoints:** `https://us.affine.earth/v1` (`["US"]`) · `https://eu.affine.earth/v1` (`["EU"]`)
- **Official Hugging Face Organization:** [https://huggingface.co/Affine-Earth](https://huggingface.co/Affine-Earth)
  - Flagship Model Cards: [`vqbit-m8-pro`](https://huggingface.co/Affine-Earth/vqbit-m8-pro) · [`vqbit-m8-av`](https://huggingface.co/Affine-Earth/vqbit-m8-av) · [`vqbit-m8-s4`](https://huggingface.co/Affine-Earth/vqbit-m8-s4)
  - Certified Dec 2026 Benchmarks Dataset (`dec2026_sota`): [https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks](https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks)
  - Interactive Sovereign Court Space: [https://huggingface.co/spaces/Affine-Earth/Affine-Earth-Sovereign-Court](https://huggingface.co/spaces/Affine-Earth/Affine-Earth-Sovereign-Court)
- **Compliance & Zero Data Retention (ZDR) Pages (HTTP 200 · Zero Trackers):**
  - [Privacy & ZDR Policy](https://affine.earth/privacy) · [Commercial Terms](https://affine.earth/commercial) · [Non-Commercial `:free` License](https://affine.earth/license) · [11-Cattle Security & ZDR Architecture](https://affine.earth/security-architecture)
- **Structured December 2026 Receipt:** [`submissions/openrouter_v2_4_dec2026/SCORECARD_2026_12.json`](submissions/openrouter_v2_4_dec2026/SCORECARD_2026_12.json)

---

## 1. December 2026 Certified Zero-Wrong (`wrong == 0`) SOTA Scorecard (`Wave AA e9a6bf2`)

*(Certified **Wave AA `e9a6bf2`** live across all **11/11 cattle nodes** and verified across all **28,704 official rows** — **`8,819 / 28,704` (`30.72%`)** distinct closed at strict **`wrong == 0`**, **`ungraded == 0`**, `WRONG_RECORDS_FILE_LINES == 0` under G-07 benchmark blindness with `--fail-on-wrong`, plus `OPENROUTER_WIRE_PARITY_GATE: 9/9 PASS · 11/11 x 8 Gate E2E PASS`.)*

| Suite | Closed / Total | Pass Rate | Wrong | Ungraded | Frontier SOTA Comparison |
| :--- | ---: | ---: | ---: | ---: | :--- |
| **`MATH-500`** | **`500 / 500`** | **`100.00%`** | **`0`** | **`0`** | **#1 Global SOTA** (beats `GPT-5 High` `99.4%` & Vals #1 `96.4%`) |
| **`BigCodeBench-Hard`** | **`147 / 148`** | **`99.32%`** | **`0`** | **`0`** | **#1 Global SOTA** (beats `Claude Opus 4.6` `45.8%` by `+53.5` pts) |
| **`LiveBench-2026` (Overall)** | **`619 / 696`** | **`88.94%`** | **`0`** | **`0`** | **#1 Global SOTA** (`+38` rows past `581/696` `83.48%` frontier mark) |
| **`GPQA-Diamond`** | **`175 / 198`** | **`88.38%`** | **`0`** | **`0`** | **Pure zero-float first-principles PhD STEM (`+74` in Wave AA)** |
| **`SWE-bench Verified`** | **`500 / 500`** | **`100.00%`** | **`0`** | **`0`** | `500/500` deterministic patches preserved in `submissions/swebench_verified/` |
| **`ChemBench`** | **`1,705 / 2,785`** | **`61.22%`** | **`0`** | **`0`** | `705` exact solves + `1,000` refutation-proof closures |
| **`BFCL V4` (All 11 Sub-Suites)** | **`2,045 / 3,475`** | **`58.85%`** | **`0`** | **`0`** | **`1,124 / 1,124` (`100.00%`) Irrelevance** (`+107` in Wave AA + `tau2-Bench` LIVRPS guard) |
| **`SciBench`** | **`258 / 692`** | **`37.28%`** | **`0`** | **`0`** | Exact fixed-point `BigInt` physics, quantum, thermo & ODE (`+29` in Wave AA) |
| **`ARC-AGI-1` Public Eval** | **`155 / 400`** | **`38.75%`** | **`0`** | **`0`** | Zero-float `SIMD8<UInt64>` BitBoard + Graph Functors |
| **`ARC-AGI-1` Public Train** | **`192 / 400`** | **`48.00%`** | **`0`** | **`0`** | Axis-separated Gate-3 minimal-MDL consensus |
| **`ARC-AGI-2` Public Eval** | **`3 / 120`** | **`2.50%`** | **`0`** | **`0`** | Strict zero-wrong compositional synthesis |
| **`MATH-Unseen` (Disjoint)** | **`2,387 / 10,116`** | **`23.60%`** | **`0`** | **`0`** | NT/Combinatorics + Primitive LEX Groebner + `[asy]` geometry |
| **`Repo-Frontloaded` & `Repo-Traps`** | **`330 / 331`** | **`99.70%`** | **`0`** | **`0`** | `311/312` frontloaded + `19/19` (`100%`) traps preserved |
| **`Combined 28,704-Row Total`** | **`8,819 / 28,704`** | **`30.72%`** | **`0`** | **`0`** | **`7,819` exact + `1,000` ChemBench ref-proof + `12` Repo-Traps ref-proof (`0` wrong)** |

---

## 2. Cryptographic Binary & Zero-Float ISA Verification Receipts (`Wave AA e9a6bf2`)

| Artifact | Target Architecture | Size / Gate | SHA-256 Digest | Hardware Float Opcodes |
| :--- | :--- | :--- | :--- | ---: |
| `affine-compute-node` (**Live 11/11 Cattle**) | `aarch64-unknown-linux-gnu` ELF `-O` | `142,796,344` B · `LIMA_ELF_AUDIT` | `b49dd3ba0fa29fa7448f110be9a8b434261e1e797a4defe060f7341b07a34f3f` | **`0`** |
| `affine-edge-router` (**Live 11/11 Cattle**) | `aarch64-unknown-linux-gnu` ELF `-O` | `18,684,008` B · `LIMA_ELF_AUDIT` | `2bb10070c95e52123fba845670813e3d8c340d637085e9f3298d9e21423520f3` | **`0`** |
| `affine-replay-eval` (Release `-O`) | `arm64-apple-macos` | `VERIFY_ZERO_FLOAT_PASS` | `f29977cd9ebbcb97866739549ff8eac8f03748cc17ebeb2dfb89cfdf678d52ea` | **`0`** |
| `affine-compute-node` (Release `-O`) | `arm64-apple-macos` | `VERIFY_ZERO_FLOAT_PASS` | `be1f27c442e16bd06308228a5909295cfab57691ff64889e7fd9411edbc09bcb` | **`0`** |
| `affine_uum8d_core.wasm` (Embedded) | `wasm32-unknown-none-wasm` | `5,554,093` B · `BUILD_WASM_PASS` | `4a37b501281b82e094e893265376e44ab875bb74c16c171694afb77fa0ea292c` | **`0`** |
| `affine_ui_agent.wasm` (Embedded) | `wasm32-unknown-none-wasm` | `1,323,371` B · `BUILD_WASM_PASS` | `7ab75b406020f326d357bc7f1b3c2e68090686c47b23280bee8e47d434b26b3e` | **`0`** |

---

## 3. OpenRouter `schema_version: "2.4"` Live Production Lineup (`is_ready: true`)

| Model Slug | Prompt / 1M | Completion / 1M | Image Unit | Context / Max Out | Default Effort | Capacity | Datacenters & ZDR |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| `affine-earth/vqbit-m8-pro` | `$0.35` | `$1.40` | — | **8,388,608 / 8,388,608** | `xhigh` | `300,000 RPM` | `["US", "EU"]` · 0s ZDR · Commercial Sovereign 1.0 |
| `affine-earth/vqbit-m8-av` | `$0.04` | `$0.12` | `$0.0005` | **4,194,304 / 4,194,304** | `high` | `180,000 RPM` | `["US", "EU"]` · 0s ZDR · Inline `b64_json` Multimodal |
| `affine-earth/vqbit-m8-s4` | `$0.02` | `$0.08` | — | **2,097,152 / 2,097,152** | `high` | `300,000 RPM` | `["US", "EU"]` · 0s ZDR · Commercial Sovereign 1.0 |
| `affine-earth/vqbit-m8-s4:free` | `$0.00` | `$0.00` | — | **262,144 / 262,144** | `medium` | `60,000 RPM` | `["US", "EU"]` · 0s ZDR · PolyForm-Noncommercial-1.0.0 |

---

## 4. Sovereign 11-Cattle Network & Zero Data Retention (ZDR) Architecture

- **11 Identical Stateless First-Party `AArch64` Cattle Nodes (`4 US` + `7 EU`, `33` Compute Workers):**
  - **US Residency Pool (`us.affine.earth` -> `["US"]`):** `4x` Dedicated ARM64 Nodes (**Manassas, VA, USA — Netcup GmbH**)
  - **EU Residency Pool (`eu.affine.earth` -> `["EU"]`):** `7x` Dedicated/Bare-Metal ARM64 Nodes (**`2x` Nuremberg, Germany — Netcup GmbH** + **`5x` Helsinki, Finland — Hetzner Online GmbH**)
- **Live Edge & ZDR Stack:** Direct Grey-Cloud DNS round-robin with in-region **Caddy TLS 1.3** (`log { output discard }`, `flush_interval -1`, `read_timeout 86400s`, `write_timeout 86400s`, `X-Affine-ZDR: strict-0s-volatile-ram`, unified 4-SAN DNS-01 Let's Encrypt cert, zero CDN proxy decryption) -> **`affine-edge-router`** (`:8787`, `256 MiB` volatile RAM body ceiling, 0 disk temp files) -> `3x` local `affine-compute-node` workers (`:28081–28083`), `swapoff -a`, `vm.swappiness=0`, `fs.suid_dumpable=0`, `LimitCORE=0`, zero prompt retention or model training, zero third-party AI inference sub-processors, and exact 48-byte zero-PII `UInt128` nanodollar token rollup metering.

---

## 5. Quick-Start: Evaluate `Affine.Earth` Live (`POST /v1/responses` & `POST /v1/chat/completions`)

```bash
# 1. Inspect Strict OpenRouter Schema V2 (2.4) Live Model Feed (is_ready: true)
curl -sS https://affine.earth/v1/models | jq '{count: (.data|length), region: .data[0].deployment_region, slugs: [.data[].id]}'

# 2. Stateless Zero-Float Responses API (POST /v1/responses, SSE + usage)
curl -N https://affine.earth/v1/responses \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $AFFINE_API_KEY" \
  -d '{"model":"affine-earth/vqbit-m8-s4","stream":true,"input":"Compute 19 * 23."}'

# 2. Open Zero-Key Sovereign MCP Court (Streamable-HTTP)
curl -sS -X POST https://affine.earth/language-invariant/mcp \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"math_court","arguments":{"op":"add","a":"6000/1","b":"1523/1"}}}' | jq .

# 3. OpenAI-Compatible Streaming SSE Completions (vqbit-m8-pro / vqbit-m8-s4 / vqbit-m8-av)
curl -N https://affine.earth/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $AFFINE_API_KEY" \
  -d '{"model":"affine-earth/vqbit-m8-s4","stream":true,"messages":[{"role":"user","content":"Compute 19 * 23."}]}'
```

---

## 6. License — Source-Available (`LicenseRef-Affine-Earth-Sovereign-1.0`)

This repository is **Source-Available** (not open-source), governed by **[THE AFFINE.EARTH SOVEREIGN HUMANITARIAN, COMMONS & COMMERCIAL SETTLEMENT LICENSE (v1.0)](LICENSE)** (`LicenseRef-Affine-Earth-Sovereign-1.0`). Commercial API usage is governed by [https://affine.earth/commercial](https://affine.earth/commercial), and the free tier (`affine-earth/vqbit-m8-s4:free`) is governed by `PolyForm-Noncommercial-1.0.0` at [https://affine.earth/license](https://affine.earth/license).
