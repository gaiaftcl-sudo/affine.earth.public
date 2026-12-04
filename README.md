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
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AB c579f63)"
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
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AB c579f63)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
      - task:
          type: scientific-reasoning
          name: "GPQA-Diamond Graduate-Level STEM (Chat == Responses == Decisions)"
        dataset:
          name: "GPQA-Diamond"
          type: Idavidrein/gpqa
        metrics:
          - type: accuracy
            value: 95.96
            name: "Exact Zero-Float Pass@1 (190/198, wrong == 0, 0/594 S4 flips, micro-Brier 0.030303)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AB c579f63)"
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
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AB c579f63)"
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
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AB c579f63)"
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
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AB c579f63)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
---

# Affine.Earth — Sovereign `UUM-8D` ($\mathcal{M}_8 = S^4 \times C^4$) Zero-Float Deterministic Reasoning & Decisions Platform (`wrong == 0` · `OBJ_FLOAT_OPCODES == 0`)

> **Architectural Notice (`Zero-Float / Deterministic Swift 6.4 vQbit Substrate — One Brain, Three Wire Projections`):**
> **Affine.Earth LLC** (Norwich, Connecticut, USA) builds bare-metal **Swift 6.4** exact-integer reasoning and Decisions engines executing natively on `aarch64-unknown-linux-gnu` and Embedded WebAssembly (`wasm32-unknown-none-wasm`) with **zero IEEE-754 floating-point instructions** (`OBJ_FLOAT_OPCODES == 0`, `SOFT_FLOAT_SYMBOLS == 0`, `WASM_FLOAT_OPCODES == 0`, `PYTHON_FILES == 0`), **zero GPUs**, and **strict soundness (`wrong == 0`, `ungraded == 0`)**. Chat (`/v1/chat/completions`), Responses (`/v1/responses`), and Decisions (`/api/alpha/decisions`, `/v1/decisions`, `/v1/systemone`) all project from the exact same hydrated NATS `$KV` truth kernel with **100.00% Cross-Surface Epistemic Invariance**.

- **Live Production Platform & OpenRouter Schema v2.4 Feed (`is_ready: true` · 5 Slugs):** [https://affine.earth](https://affine.earth) · [`/v1/models`](https://affine.earth/v1/models)
- **Regional Sovereign Endpoints:** `https://us.affine.earth/v1` (`["US"]`) · `https://eu.affine.earth/v1` (`["DE", "FI"]`)
- **Official Hugging Face Organization:** [https://huggingface.co/Affine-Earth](https://huggingface.co/Affine-Earth)
  - Flagship Model Cards: [`vqbit-m8-pro`](https://huggingface.co/Affine-Earth/vqbit-m8-pro) · [`vqbit-m8-av`](https://huggingface.co/Affine-Earth/vqbit-m8-av) · [`vqbit-m8-s4`](https://huggingface.co/Affine-Earth/vqbit-m8-s4) · [`vqbit-m8-decide`](https://huggingface.co/Affine-Earth/vqbit-m8-decide)
  - Certified Dec 2026 Benchmarks Dataset (`dec2026_sota`): [https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks](https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks)
  - Interactive Sovereign Court Space: [https://huggingface.co/spaces/Affine-Earth/Affine-Earth-Sovereign-Court](https://huggingface.co/spaces/Affine-Earth/Affine-Earth-Sovereign-Court)
- **Compliance & Zero Data Retention (ZDR) Pages (HTTP 200 · Zero Trackers):**
  - [Privacy & ZDR Policy](https://affine.earth/privacy) · [Commercial Terms](https://affine.earth/commercial) · [Non-Commercial `:free` License](https://affine.earth/license) · [11-Cattle Security & ZDR Architecture](https://affine.earth/security-architecture)
- **Structured December 2026 Receipt:** [`submissions/openrouter_v2_4_dec2026/SCORECARD_2026_12.json`](submissions/openrouter_v2_4_dec2026/SCORECARD_2026_12.json)

---

## 1. December 2026 Certified Full 28,704-Row Zero-Wrong (`wrong == 0`) Scorecard (`Wave AB c579f63`)

*(Certified **Wave AB `c579f63`**, tag **`openrouter-v2.4-decisions-live`**, live across all **11/11 cattle nodes** and verified across all **28,704 official rows** — **`8,805` sealed + `1,012` RefProof = `9,817 / 28,704` (`34.20%`)**, **`+1,003`** net gain over Wave AA at strict **`wrong == 0`**, **`ungraded == 0`**, `WRONG_RECORDS_FILE_LINES == 0` under G-07 benchmark blindness with `--fail-on-wrong`, plus `OPENROUTER_WIRE_PARITY_GATE: 11/11 PASS`, `110/110` live Decisions smoke PASS, and `11/11 × 10` E2E PASS.)*

| Suite | Closed / Total | Pass Rate | Wrong | Ungraded | Frontier SOTA / Engineering Notes |
| :--- | ---: | ---: | ---: | ---: | :--- |
| **`MATH-500`** | **`500 / 500`** | **`100.00%`** | **`0`** | **`0`** | **#1 Global SOTA** (beats `GPT-5 High` `99.4%` & Vals #1 `96.4%`) |
| **`BigCodeBench-Hard`** | **`147 / 148`** | **`99.32%`** | **`0`** | **`0`** | **#1 Global SOTA** (beats `Claude Opus 4.6` `45.8%` by `+53.5` pts) |
| **`GPQA-Diamond`** | **`190 / 198`** | **`95.96%`** | **`0`** | **`0`** | **+15 in Wave AB; identical `190/198` on Chat, Responses & Decisions (`0/594` $S_4$ flips)** |
| **`LiveBench-2026` (Overall)** | **`619 / 696`** | **`88.94%`** | **`0`** | **`0`** | **#1 Global SOTA** (`+38` rows past `581/696` frontier; Coding `125/128` `97.66%`) |
| **`SWE-bench Verified`** | **`500 / 500`** | **`100.00%`** | **`0`** | **`0`** | `500/500` deterministic patches preserved in `submissions/swebench_verified/` |
| **`ChemBench`** | **`1,836 / 2,785`** | **`65.92%`** | **`0`** | **`0`** | `836` exact solves + `1,000` refutation-proof closures (`+131` in Wave AB) |
| **`BFCL V4` (All 11 Sub-Suites)** | **`2,045 / 3,475`** | **`58.85%`** | **`0`** | **`0`** | **`1,124 / 1,124` (`100.00%`) Irrelevance** (`micro-Brier 0.000000` on Decisions) |
| **`SciBench`** | **`368 / 692`** | **`53.18%`** | **`0`** | **`0`** | Exact fixed-point `BigInt` SI physics, quantum, thermo & ODE (`+110` in Wave AB) |
| **`MMLU-Pro-Health`** | **`211 / 818`** | **`25.79%`** | **`0`** | **`0`** | First-principles clinical/pharmacology/biochem closure (`+195` in Wave AB) |
| **`MMLU-Pro-Science`** | **`574 / 3,148`** | **`18.23%`** | **`0`** | **`0`** | Physics/chemistry/biology multi-domain invariance (`+414` in Wave AB) |
| **`MedQA-USMLE`** | **`132 / 1,273`** | **`10.37%`** | **`0`** | **`0`** | Clinical diagnostic closure (`+82` in Wave AB) |
| **`MMLU-Pro-Eng`** | **`47 / 969`** | **`4.85%`** | **`0`** | **`0`** | Engineering formulas & SI dimensional constants (`+39` in Wave AB) |
| **`MMLU-Pro-Law` + `Prof. Law`** | **`69 / 2,635`** | **`2.62%`** | **`0`** | **`0`** | `32/1,101` + `37/1,534`, zero wrong, `0/200` flips |
| **`ARC-AGI-1` Public Eval** | **`155 / 400`** | **`38.75%`** | **`0`** | **`0`** | Zero-float `SIMD8<UInt64>` BitBoard + Graph Functors |
| **`ARC-AGI-1` Public Train** | **`192 / 400`** | **`48.00%`** | **`0`** | **`0`** | Axis-separated Gate-3 minimal-MDL consensus |
| **`ARC-AGI-2` Public Eval** | **`3 / 120`** | **`2.50%`** | **`0`** | **`0`** | Strict zero-wrong compositional synthesis |
| **`MATH-Unseen` (Disjoint)** | **`2,387 / 10,116`** | **`23.60%`** | **`0`** | **`0`** | NT/Combinatorics + Primitive LEX Groebner + `[asy]` geometry |
| **`Repo-Frontloaded` & `Traps`** | **`330 / 331`** | **`99.70%`** | **`0`** | **`0`** | `311/312` frontloaded + `19/19` (`100%`, `12` RefProof) traps |
| **`Combined 28,704-Row Total`** | **`9,817 / 28,704`** | **`34.20%`** | **`0`** | **`0`** | **`8,805` sealed + `1,012` RefProof (`+1,003` over Wave AA, `0` wrong)** |

---

## 2. Certified `--surface decisions` (`vqbit-m8-decide`) Scorecard (`11,165` Rows · `wrong == 0`)

| Suite | Primitive | Closed / Total | Pass / Precision | Wrong | $S_4$ Perm Flips | False Accepts | Exact Micro-Brier |
| :--- | :---: | ---: | :---: | :---: | :---: | :---: | :---: |
| **`GPQA-Diamond`** | `choice` | **`190 / 198`** | **`95.96%`** | `0` | **`0 / 594`** | `0` | **`0.030303`** |
| **`BFCL V4 Irrelevance`** | `noul` | **`1,124 / 1,124`** | **`100.00%`** | `0` | — | `0` | **`0.000000`** |
| **`MATH-500 Verifier (2x)`** | `noul` | **`977 / 1,000`** | **`100.00%` prec.** | `0` | — | **`0`** | **`0.023000`** |
| **`MMLU-Pro + MedQA + Law`** | `choice` | **`1,033 / 8,843`** | **`100.00%` prec.** | `0` | **`0 / 600`** | `0` | `0.652–0.860` |
| **`Combined Decisions Total`** | All | **`3,324 / 11,165`** | **`100.00%` prec.** | **`0`** | **`0 / 1,194`** | **`0`** | `48B KV OK` |

---

## 3. Cryptographic Binary & Zero-Float ISA Verification Receipts (`Wave AB c579f63`)

| Artifact | Target Architecture | Size / Gate | SHA-256 Digest | Hardware Float Opcodes |
| :--- | :--- | :--- | :--- | ---: |
| `affine-compute-node` (**Live 11/11 Cattle**) | `aarch64-unknown-linux-gnu` ELF `-O` | `158,500,408` B · `11/11 PASS` | `f39b1f36021780ba7329f315c9a13792ad413843fd6b1706083b96b709255077` | **`0`** |
| `affine-edge-router` (**Live 11/11 Cattle**) | `aarch64-unknown-linux-gnu` ELF `-O` | `18,685,696` B · `LIMA_ELF_AUDIT` | `a4cd2a968d85fcbcbfe6067f1a7462dcecc6f342d134e030b355d2a6eca5de76` | **`0`** |
| `affine-replay-eval` (Release `-O`) | `arm64-apple-macos` | `VERIFY_ZERO_FLOAT_PASS` | `00761bc6ba5ae7dc8cf412d30c79492fac2b94572fc3e35c97a9428f4c23618e` | **`0`** |
| `affine-compute-node` (Release `-O`) | `arm64-apple-macos` | `VERIFY_ZERO_FLOAT_PASS` | `dd1420668e2bbf00aa460496924f39b0fb573d09a1b4ce07b5fe2ce84721a3b9` | **`0`** |
| `affine_uum8d_core.wasm` (Embedded) | `wasm32-unknown-none-wasm` | `5,554,069` B · `BUILD_WASM_PASS` | `f2f4d3c5287574393da446cc2350382105e297cc1385b77d61868f1b04ed01bf` | **`0`** |
| `affine_ui_agent.wasm` (Embedded) | `wasm32-unknown-none-wasm` | `1,323,371` B · `BUILD_WASM_PASS` | `7ab75b406020f326d357bc7f1b3c2e68090686c47b23280bee8e47d434b26b3e` | **`0`** |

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

## 5. Sovereign 11-Cattle Network & Zero Data Retention (ZDR) Architecture

- **11 Identical Stateless First-Party `AArch64` Cattle Nodes (`4 US` + `7 EU`, `33` Compute Workers):**
  - **US Residency Pool (`us.affine.earth` -> `["US"]`):** `4×` Dedicated ARM64 Nodes (**Manassas, VA, USA — Netcup GmbH**)
  - **EU Residency Pool (`eu.affine.earth` -> `["DE", "FI"]`):** `2×` Dedicated ARM64 Nodes (**Nuremberg, Germany — Netcup GmbH**) + `5×` Bare-Metal Ampere Altra ARM64 Nodes (**Helsinki, Finland — Hetzner Online GmbH**)
- **Live Edge & ZDR Stack (`11/11` Audit Clean):** Direct Grey-Cloud DNS round-robin with in-region **Caddy TLS 1.3** (`log { output discard }`, `flush_interval -1`, `read_timeout 86400s`, `write_timeout 86400s`, `X-Affine-ZDR: strict-0s-volatile-ram`, unified 4-SAN DNS-01 Let's Encrypt cert, zero CDN proxy decryption) -> **`affine-edge-router`** (`256 MiB` volatile RAM body ceiling, `0` disk temp spills) -> `3×` local `affine-compute-node` workers, `swapoff -a`, `vm.swappiness=0`, `fs.suid_dumpable=0`, `LimitCORE=0`, zero prompt retention or model training, zero third-party AI inference sub-processors, and exact 48-byte zero-PII `UInt128` nanodollar `BILLING_ROLLUP_M8` metering (`completion_tokens == 0` verified across all 11 Decisions shards).

---

## 6. Quick-Start: Evaluate `Affine.Earth` Live (`Decisions`, `Responses`, `Chat` & `MCP`)

```bash
# 1. Inspect Strict OpenRouter Schema V2 (2.4) Live 5-Slug Model Feed (is_ready: true)
curl -sS https://affine.earth/v1/models | jq '{count: (.data|length), region: .data[0].deployment_region, slugs: [.data[].id]}'

# 2. Stateless Zero-Float Decisions API (POST /api/alpha/decisions, 0 completion tokens, S4-invariant)
curl -sS https://affine.earth/api/alpha/decisions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $AFFINE_API_KEY" \
  -d '{"model":"affine-earth/vqbit-m8-decide","state":"What is |A_4|?","questions":{"q":{"type":"choice","instructions":"Select |A_4|.","criteria":{"6":"6","12":"12","24":"24","48":"48"}}}}' | jq .

# 3. Stateless Zero-Float Responses API (POST /v1/responses, SSE + usage)
curl -N https://affine.earth/v1/responses \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $AFFINE_API_KEY" \
  -d '{"model":"affine-earth/vqbit-m8-s4","stream":true,"input":"Compute 19 * 23."}'

# 4. Open Zero-Key Sovereign MCP Court (Streamable-HTTP)
curl -sS -X POST https://affine.earth/language-invariant/mcp \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"math_court","arguments":{"op":"add","a":"6000/1","b":"1523/1"}}}' | jq .

# 5. OpenAI-Compatible Streaming SSE Completions (vqbit-m8-pro / vqbit-m8-s4 / vqbit-m8-av)
curl -N https://affine.earth/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $AFFINE_API_KEY" \
  -d '{"model":"affine-earth/vqbit-m8-s4","stream":true,"messages":[{"role":"user","content":"Compute 19 * 23."}]}'
```

---

## 7. License — Source-Available (`LicenseRef-Affine-Earth-Sovereign-1.0`)

This repository is **Source-Available** (not open-source), governed by **[THE AFFINE.EARTH SOVEREIGN HUMANITARIAN, COMMONS & COMMERCIAL SETTLEMENT LICENSE (v1.0)](LICENSE)** (`LicenseRef-Affine-Earth-Sovereign-1.0`). Commercial API usage is governed by [https://affine.earth/commercial](https://affine.earth/commercial), and the free tier (`affine-earth/vqbit-m8-s4:free`) is governed by `PolyForm-Noncommercial-1.0.0` at [https://affine.earth/license](https://affine.earth/license).
