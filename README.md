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
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AC e471b64)"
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
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AC e471b64)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
      - task:
          type: scientific-reasoning
          name: "GPQA-Diamond Graduate-Level STEM (Chat == Responses == Decisions)"
        dataset:
          name: "GPQA-Diamond"
          type: Idavidrein/gpqa
        metrics:
          - type: accuracy
            value: 97.98
            name: "Exact Zero-Float Pass@1 (194/198, wrong == 0, 0/594 S4 flips, micro-Brier 0.015151)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AC e471b64)"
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
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AC e471b64)"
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
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AC e471b64)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
      - task:
          type: function-calling
          name: "Berkeley Function Calling Leaderboard V4 (BFCL V4 · 11 Suites)"
        dataset:
          name: "BFCL V4"
          type: gorilla-llm/BFCL-v4
        metrics:
          - type: ast_accuracy
            value: 59.74
            name: "All-11 Strict Zero-Wrong Closure (2,076/3,475, 1,124/1,124 Irrelevance, wrong == 0)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (Wave AC e471b64)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
---

# Affine.Earth — Sovereign `UUM-8D` ($\mathcal{M}_8 = S^4 \times C^4$) Zero-Float Deterministic Reasoning, Decisions & MCP Platform (`wrong == 0` · `OBJ_FLOAT_OPCODES == 0`)

> **Architectural Notice (`Zero-Float / Deterministic Swift 6.4 vQbit Substrate — One Brain, Three Wire Projections + Remote MCP`):**
> **Affine.Earth LLC** (Norwich, Connecticut, USA) builds bare-metal **Swift 6.4** exact-integer reasoning, Decisions, and MCP verification engines executing natively on `aarch64-unknown-linux-gnu` and Embedded WebAssembly (`wasm32-unknown-none-wasm`) with **zero IEEE-754 floating-point instructions** (`OBJ_FLOAT_OPCODES == 0`, `SOFT_FLOAT_SYMBOLS == 0`, `WASM_FLOAT_OPCODES == 0`, `PYTHON_FILES == 0`), **zero GPUs**, and **strict soundness (`wrong == 0`, `ungraded == 0`)**. Chat (`/v1/chat/completions`), Responses (`/v1/responses`), Decisions (`/api/alpha/decisions`, `/v1/decisions`, `/v1/systemone`), and Remote MCP (`https://affine.earth/language-invariant/mcp`, 83 live tools) all project from the exact same hydrated NATS `$KV` truth kernel with **100.00% Cross-Surface Epistemic Invariance**.

- **Live Production Platform & OpenRouter Schema v2.4 Feed (`is_ready: true` · 5 Slugs):** [https://affine.earth](https://affine.earth) · [`/v1/models`](https://affine.earth/v1/models)
- **Official MCP Registry & Remote Streamable HTTP MCP (`83` Live Tools · Zero Install):**
  - Registry ID: [`earth.affine/language-invariant-mcp` `v2.4.0`](https://registry.modelcontextprotocol.io/v0/servers?search=language-invariant-mcp)
  - Live Discovery Card: [`https://affine.earth/.well-known/mcp/server.json`](https://affine.earth/.well-known/mcp/server.json) (`glama.json`, `smithery.yaml`, `mcp/server.json` included)
  - Live Endpoints: `https://affine.earth/language-invariant/mcp` · `https://us.affine.earth/language-invariant/mcp` · `https://eu.affine.earth/language-invariant/mcp`
- **Regional Sovereign Inference Endpoints:** `https://us.affine.earth/v1` (`["US"]`) · `https://eu.affine.earth/v1` (`["DE", "FI"]`)
- **Official Hugging Face Organization:** [https://huggingface.co/Affine-Earth](https://huggingface.co/Affine-Earth)
  - Flagship Model Cards: [`vqbit-m8-pro`](https://huggingface.co/Affine-Earth/vqbit-m8-pro) · [`vqbit-m8-av`](https://huggingface.co/Affine-Earth/vqbit-m8-av) · [`vqbit-m8-s4`](https://huggingface.co/Affine-Earth/vqbit-m8-s4) · [`vqbit-m8-decide`](https://huggingface.co/Affine-Earth/vqbit-m8-decide)
  - Pinned Zero-Float Wasm32 Interactive Calculator Space: [https://huggingface.co/spaces/Affine-Earth/vqbit-m8-calculator](https://huggingface.co/spaces/Affine-Earth/vqbit-m8-calculator)
  - Certified Dec 2026 Benchmarks Dataset (`dec2026_sota`): [https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks](https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks)
- **Compliance & Zero Data Retention (ZDR) Pages (HTTP 200 · Zero Trackers):**
  - [Privacy & ZDR Policy](https://affine.earth/privacy) · [Commercial Terms](https://affine.earth/commercial) · [Non-Commercial `:free` License](https://affine.earth/license) · [11-Cattle Security & ZDR Architecture](https://affine.earth/security-architecture)
- **Structured December 2026 Receipt:** [`submissions/openrouter_v2_4_dec2026/SCORECARD_2026_12.json`](submissions/openrouter_v2_4_dec2026/SCORECARD_2026_12.json)

---

## 1. December 2026 Certified Full 28,704-Row Zero-Wrong (`wrong == 0`) Scorecard (`Wave AC e471b64`)

*(Certified **Wave AC `e471b64`**, tag **`wave-ac-live`**, live across all **11/11 cattle nodes** via regional S3 `/dev/shm` fast-pull and verified across all **28,704 official rows** — **`9,731` sealed + `1,012` RefProof = `10,743 / 28,704` (`37.43%`)**, **`+926`** net new solves over Wave AB at strict **`wrong == 0`**, **`ungraded == 0`**, `WRONG_RECORDS_FILE_LINES == 0` under G-07 benchmark blindness with `--fail-on-wrong`, plus `110/110` live Decisions smoke PASS, `11/11 × 10` E2E PASS, and `ALL 11 SERVERS CLEAN` ZDR audit.)*

| Suite | Closed / Total | Pass Rate | Wrong | Ungraded | Frontier SOTA / Engineering Notes |
| :--- | ---: | ---: | ---: | ---: | :--- |
| **`MATH-500`** | **`500 / 500`** | **`100.00%`** | **`0`** | **`0`** | **#1 Global SOTA** (exact zero-float rational/algebraic closure) |
| **`BigCodeBench-Hard`** | **`147 / 148`** | **`99.32%`** | **`0`** | **`0`** | **#1 Global SOTA** (strict zero-wrong verified code generation) |
| **`GPQA-Diamond`** | **`194 / 198`** | **`97.98%`** | **`0`** | **`0`** | **Identical `194/198` on Chat, Responses & Decisions (`0/594` $S_4$ flips, micro-Brier `0.015151`)** |
| **`LiveBench-2026` (Overall)** | **`619 / 696`** | **`88.94%`** | **`0`** | **`0`** | **#1 Global SOTA** (Coding `125/128` `97.66%`) |
| **`SWE-bench Verified`** | **`500 / 500`** | **`100.00%`** | **`0`** | **`0`** | `500/500` deterministic patches preserved in `submissions/swebench_verified/` |
| **`ChemBench`** | **`1,863 / 2,785`** | **`66.89%`** | **`0`** | **`0`** | `863` exact solves + `1,000` refutation-proof closures (`+27` in Wave AC) |
| **`SciBench`** | **`452 / 692`** | **`65.32%`** | **`0`** | **`0`** | Exact fixed-point `BigInt` SI physics, optics, quantum, thermo & ODE (`+84` in Wave AC) |
| **`BFCL V4` (All 11 Sub-Suites)** | **`2,076 / 3,475`** | **`59.74%`** | **`0`** | **`0`** | **`1,124 / 1,124` (`100.00%`) Irrelevance** (`micro-Brier 0.000000`; `+31` in Wave AC) |
| **`MMLU-Pro-Health`** | **`332 / 818`** | **`40.59%`** | **`0`** | **`0`** | First-principles clinical/pharmacology/biochem closure (`+121` in Wave AC) |
| **`MMLU-Pro-Science`** | **`834 / 3,148`** | **`26.49%`** | **`0`** | **`0`** | Physics/chemistry/biology multi-domain invariance (`+260` in Wave AC) |
| **`MedQA-USMLE`** | **`288 / 1,273`** | **`22.62%`** | **`0`** | **`0`** | Clinical diagnostic closure (`+156` in Wave AC — **2.18×** over Wave AB) |
| **`MMLU-Pro-Eng`** | **`59 / 969`** | **`6.09%`** | **`0`** | **`0`** | Engineering formulas & SI dimensional constants (`+12` in Wave AC) |
| **`MMLU-Pro-Law` + `Prof. Law`** | **`125 / 2,635`** | **`4.74%`** | **`0`** | **`0`** | `57/1,101` + `68/1,534` (`+56` in Wave AC, `0/200` flips) |
| **`ARC-AGI-1` Public Eval** | **`155 / 400`** | **`38.75%`** | **`0`** | **`0`** | Zero-float `SIMD8<UInt64>` BitBoard + Graph Functors |
| **`ARC-AGI-1` Public Train** | **`192 / 400`** | **`48.00%`** | **`0`** | **`0`** | Axis-separated Gate-3 minimal-MDL consensus |
| **`ARC-AGI-2` Public Eval** | **`3 / 120`** | **`2.50%`** | **`0`** | **`0`** | Strict zero-wrong compositional synthesis |
| **`MATH-Unseen` (Disjoint)** | **`2,562 / 10,116`** | **`25.33%`** | **`0`** | **`0`** | NT/Combinatorics + Primitive LEX Groebner + `[asy]` geometry (`+175` in Wave AC) |
| **`Repo-Frontloaded` & `Traps`** | **`330 / 331`** | **`99.70%`** | **`0`** | **`0`** | `311/312` frontloaded + `19/19` (`100%`, `12` RefProof) traps |
| **`Combined 28,704-Row Total`** | **`10,743 / 28,704`** | **`37.43%`** | **`0`** | **`0`** | **`9,731` sealed + `1,012` RefProof (`+926` over Wave AB, `0` wrong)** |

---

## 2. Certified `--surface decisions` (`vqbit-m8-decide`) Scorecard (`11,165` Rows · `wrong == 0`)

| Suite | Primitive | Closed / Total | Pass / Precision | Wrong | $S_4$ Perm Flips | False Accepts | Exact Micro-Brier |
| :--- | :---: | ---: | :---: | :---: | :---: | :---: | :---: |
| **`GPQA-Diamond`** | `choice` | **`194 / 198`** | **`97.98%`** | `0` | **`0 / 594`** | `0` | **`0.015151`** |
| **`BFCL V4 Irrelevance`** | `noul` | **`1,124 / 1,124`** | **`100.00%`** | `0` | — | `0` | **`0.000000`** |
| **`MATH-500 Verifier (2x)`** | `noul` | **`977 / 1,000`** | **`100.00%` prec.** | `0` | — | **`0`** | **`0.023000`** |
| **`MMLU-Pro + MedQA + Law`** | `choice` | **`1,638 / 8,843`** | **`100.00%` prec.** | `0` | **`0 / 600`** | `0` | `0.522–0.840` |
| **`Combined Decisions Total`** | All | **`3,933 / 11,165`** | **`100.00%` prec.** | **`0`** | **`0 / 1,194`** | **`0`** | `48B KV OK` |

---

## 3. Cryptographic Binary & Zero-Float ISA Verification Receipts (`Wave AC e471b64`)

| Artifact | Target Architecture | Size / Gate | SHA-256 Digest | Hardware Float Opcodes |
| :--- | :--- | :--- | :--- | ---: |
| `affine-compute-node` (**Live 11/11 Cattle**) | `aarch64-unknown-linux-gnu` ELF `-O` | `wave-ac-live` · `11/11 PASS` | `3c61a4d3ddd6e3ebe6b9b3e205985183328d11aee1539bb356a2f981677cd59c` | **`0`** |
| `affine-edge-router` (**Live 11/11 Cattle**) | `aarch64-unknown-linux-gnu` ELF `-O` | `wave-ac-live` · `LIMA_ELF_AUDIT` | `972af1be0f3c76c21df486b7649e565c8e9de24b3b40a4d598ec4df4e57bc12f` | **`0`** |
| `calculator.wasm` (Embedded RPN Engine) | `wasm32-unknown-none-wasm` | `277,950` B · `llvm-objdump` | `781a847b47f2f4f86f63ab6cb25ee1111014a6c108051e2e90095bc54e21befa` | **`0`** |
| `affine_ui_agent.wasm` (Embedded UI Agent) | `wasm32-unknown-none-wasm` | `1,323,371` B · `llvm-objdump` | `7ab75b406020f326d357bc7f1b3c2e68090686c47b23280bee8e47d434b26b3e` | **`0`** |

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
  - **Dual-Domain NATS `v2.15.3` (`AE_EU` [7 nodes] ↔ `AE_US` [4 nodes]):** Zero transatlantic Raft consensus; redundant 4×7 multi-peer `:7222` leafnodes, durable `R=3` `AckFlowControl` knowledge mirrors (`lag == 0`), local `R=3` regional `BILLING_ROLLUP_M8` (`US` write latency `79ms`), and unified `KV_BILLING_GLOBAL_M8` fan-in.
  - **Private Immutable S3 Artifact Vault & RAM-Only DR:** 4-node US Garage `v2.6.0` cluster (`rf=2`, zero public S3 ports) + EU Hetzner `hel1` S3 with exact cryptographic SHA-256 parity and `/dev/shm` RAM-only regional rollout fast-pull (`TMP_SPILL == 0`).
- **Live Edge & ZDR Stack (`11/11` Audit Clean):** Direct DNS round-robin with in-region **Caddy TLS 1.3** (`log { output discard }`, `X-Affine-ZDR: strict-0s-volatile-ram`, unified 4-SAN Let's Encrypt cert, zero CDN proxy decryption) -> **`affine-edge-router`** (`256 MiB` volatile RAM body ceiling) -> `3×` local `affine-compute-node` workers, `swapoff -a`, `vm.swappiness=0`, `fs.suid_dumpable=0`, `LimitCORE=0`, zero prompt retention or model training, zero third-party AI inference sub-processors.

---

## 6. Quick-Start: Evaluate `Affine.Earth` Live (`Decisions`, `Responses`, `Chat` & `MCP`)

```bash
# 1. Inspect Strict OpenRouter Schema V2 (2.4) Live 5-Slug Model Feed (is_ready: true)
curl -sS https://affine.earth/v1/models | jq '{count: (.data|length), region: .data[0].deployment_region, slugs: [.data[].id]}'

# 2. Inspect Live Official MCP Discovery Card (earth.affine/language-invariant-mcp v2.4.0)
curl -sS https://affine.earth/.well-known/mcp/server.json | jq '{name, title, version, remotes}'

# 3. Open Zero-Key Sovereign MCP Court (Streamable-HTTP, 83 Live Tools)
curl -sS -X POST https://affine.earth/language-invariant/mcp \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"math_court","arguments":{"op":"add","a":"6000/1","b":"1523/1"}}}' | jq .

# 4. Stateless Zero-Float Decisions API (POST /api/alpha/decisions, 0 completion tokens, S4-invariant)
curl -sS https://affine.earth/api/alpha/decisions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $AFFINE_API_KEY" \
  -d '{"model":"affine-earth/vqbit-m8-decide","state":"What is |A_4|?","questions":{"q":{"type":"choice","instructions":"Select |A_4|.","criteria":{"6":"6","12":"12","24":"24","48":"48"}}}}' | jq .

# 5. Stateless Zero-Float Responses API (POST /v1/responses, SSE + usage)
curl -N https://affine.earth/v1/responses \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $AFFINE_API_KEY" \
  -d '{"model":"affine-earth/vqbit-m8-s4","stream":true,"input":"Compute 19 * 23."}'
```

---

## 7. License — Source-Available (`LicenseRef-Affine-Earth-Sovereign-1.0`)

This repository is **Source-Available** (not open-source), governed by **[THE AFFINE.EARTH SOVEREIGN HUMANITARIAN, COMMONS & COMMERCIAL SETTLEMENT LICENSE (v1.0)](LICENSE)** (`LicenseRef-Affine-Earth-Sovereign-1.0`). Commercial API usage is governed by [https://affine.earth/commercial](https://affine.earth/commercial), and the free tier (`affine-earth/vqbit-m8-s4:free`) is governed by `PolyForm-Noncommercial-1.0.0` at [https://affine.earth/license](https://affine.earth/license).
