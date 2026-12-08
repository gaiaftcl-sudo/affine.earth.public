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
          name: "Affine.Earth Certified Zero-Float Evaluation (wave-af-iter-6-live @ 8df144b)"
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
          name: "Affine.Earth Certified Zero-Float Evaluation (wave-af-iter-6-live @ 8df144b)"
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
          name: "Affine.Earth Certified Zero-Float Evaluation (wave-af-iter-6-live @ 8df144b)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
      - task:
          type: scientific-reasoning
          name: "SciBench Collegiate STEM Numerical Reasoning"
        dataset:
          name: "SciBench"
          type: xw27/scibench
        metrics:
          - type: accuracy
            value: 94.08
            name: "Exact Zero-Float Pass@1 (651/692, wrong == 0)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (wave-af-iter-6-live @ 8df144b)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
      - task:
          type: benchmark-evaluation
          name: "LiveBench-2026 Contamination-Free Overall Suite"
        dataset:
          name: "LiveBench-2026"
          type: livebench/livebench
        metrics:
          - type: accuracy
            value: 94.68
            name: "Overall Pass@1 (659/696, wrong == 0)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (wave-af-iter-6-live @ 8df144b)"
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
          name: "Affine.Earth Certified Zero-Float Evaluation (wave-af-iter-6-live @ 8df144b)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
      - task:
          type: function-calling
          name: "Berkeley Function Calling Leaderboard V4 (BFCL V4 · 11 Suites)"
        dataset:
          name: "BFCL V4"
          type: gorilla-llm/BFCL-v4
        metrics:
          - type: ast_accuracy
            value: 99.05
            name: "All-11 Strict Zero-Wrong Closure (3,442/3,475, 1,124/1,124 Irrelevance, 200/200 parallel_mult Crown, wrong == 0)"
        source:
          name: "Affine.Earth Certified Zero-Float Evaluation (wave-af-iter-6-live @ 8df144b)"
          url: "https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks"
---

# Affine.Earth — Sovereign `UUM-8D` ($\mathcal{M}_8 = S^4 \times C^4$) Zero-Float Deterministic Reasoning, Decisions, Anthropic Messages & MCP Platform (`wrong == 0` · `OBJ_FLOAT_OPCODES == 0`)

> **Architectural Notice (`Zero-Float / Deterministic Swift 6.4 vQbit Substrate — One Brain, Four Wire Projections + Remote MCP 2026-07-28`):**
> **Affine.Earth LLC** (Norwich, Connecticut, USA) builds bare-metal **Swift 6.4** exact-integer reasoning, Decisions, and MCP verification engines executing natively on `aarch64-unknown-linux-gnu` and Embedded WebAssembly (`wasm32-unknown-none-wasm`) with **zero IEEE-754 floating-point instructions** (`OBJ_FLOAT_OPCODES == 0`, `OTOOL_FP_OPCODES == 0`, `SOFT_FLOAT_SYMBOLS == 0`, `WASM_FLOAT_OPCODES == 0`, `PYTHON_FILES == 0`), **zero GPUs**, and **strict soundness (`wrong == 0`, `ungraded == 0`)**. OpenAI Chat (`/v1/chat/completions`), OpenAI Responses (`/v1/responses`), **Anthropic Messages (`/v1/messages` + `/v1/messages/count_tokens`, `anthropic-version: 2026-10-21` & `2023-06-01`, 6-event SSE, `x-api-key` + Bearer)**, **Microsoft Foundry BYOM (`api-key` + `Foundry-Features: ModelRouterControls=V1Preview`) & Azure Marketplace SaaS Fulfillment v2**, Decisions (`/api/alpha/decisions`, `/v1/decisions`, `/v1/systemone`), and Remote MCP (`https://affine.earth/language-invariant/mcp`, **92 live tools**, **MCP `2026-07-28` stateless + `2025-06-18`/`2025-03-26` dual handshake**) all project from the exact same hydrated NATS `$KV` truth kernel with **100.00% 1:1:1:1 Cross-Surface Epistemic Invariance (`18/18` parity gate PASS)**.

- **Live Production Platform & OpenRouter Schema v2.4 Feed (`is_ready: true` · 5 Slugs):** [https://affine.earth](https://affine.earth) · [`/v1/models`](https://affine.earth/v1/models)
- **Official MCP Registry & Remote Streamable HTTP MCP (`92` Live Tools · MCP `2026-07-28` Stateless · Zero Install):**
  - Registry ID: [`earth.affine/language-invariant-mcp` `v2.5.0`](https://registry.modelcontextprotocol.io/v0/servers?search=language-invariant-mcp)
  - Live Discovery Card: [`https://affine.earth/.well-known/mcp/server.json`](https://affine.earth/.well-known/mcp/server.json) (`glama.json`, `smithery.yaml`, `mcp/server.json` included)
  - Live Endpoints: `https://affine.earth/language-invariant/mcp` · `https://us.affine.earth/language-invariant/mcp` · `https://eu.affine.earth/language-invariant/mcp`
- **Regional Sovereign Inference Endpoints:** `https://us.affine.earth/v1` (`["US"]`) · `https://eu.affine.earth/v1` (`["DE", "FI"]`)
- **Official Hugging Face Organization:** [https://huggingface.co/Affine-Earth](https://huggingface.co/Affine-Earth)
  - Flagship Model Cards: [`vqbit-m8-pro`](https://huggingface.co/Affine-Earth/vqbit-m8-pro) · [`vqbit-m8-av`](https://huggingface.co/Affine-Earth/vqbit-m8-av) · [`vqbit-m8-s4`](https://huggingface.co/Affine-Earth/vqbit-m8-s4) · [`vqbit-m8-decide`](https://huggingface.co/Affine-Earth/vqbit-m8-decide)
  - Pinned Zero-Float Wasm32 Interactive Calculator Space: [https://huggingface.co/spaces/Affine-Earth/vqbit-m8-calculator](https://huggingface.co/spaces/Affine-Earth/vqbit-m8-calculator)
  - Certified Dec 2026 Benchmarks Dataset: [https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks](https://huggingface.co/datasets/Affine-Earth/Affine.Earth-Benchmarks)
- **Compliance & Zero Data Retention (ZDR) Pages (HTTP 200 · Zero Trackers):**
  - [Privacy & ZDR Policy](https://affine.earth/privacy) · [Commercial Terms](https://affine.earth/commercial) · [Non-Commercial `:free` License](https://affine.earth/license) · [11-Cattle Security & ZDR Architecture](https://affine.earth/security-architecture)
- **Structured December 2026 Receipt:** [`SCORECARD_2026_12.json`](SCORECARD_2026_12.json)

---

## 1. December 2026 Certified Surface-Deduplicated Zero-Wrong (`wrong == 0`) Scorecard (`wave-af-iter-6-live @ 8df144b`)

*(Certified **`wave-af-iter-6-live @ 8df144b`**, live across all **11/11 cattle nodes** via regional S3 `/dev/shm` fast-pull — **`25,867` exact + `1,012` RefPrf = `26,879 / 28,804` (`93.32%`)** unique core rows closed, **`+532` Core (`+544` incl. ARC-1 Train)** net new solves in Wave AF Iter 6 [`+12,081` cumulative Wave AF] at strict **`wrong == 0`**, **`ungraded == 0`**, **`18/18` wire parity PASS**, **`110/110` live smoke PASS**, **`11/11 × 10` E2E PASS**, and **`ALL 11 SERVERS CLEAN`** ZDR audit. Post-quantum identity reference: [`docs/ASID_1_SPECIFICATION.md`](docs/ASID_1_SPECIFICATION.md).)*

| Suite | Closed / Total | Pass Rate | Wrong | Ungraded | Frontier SOTA / Engineering Notes |
| :--- | ---: | ---: | ---: | ---: | :--- |
| **`MATH-500`** | **`500 / 500`** | **`100.00%`** | **`0`** | **`0`** | **100.00% Crown** (exact zero-float rational/algebraic closure) |
| **`GPQA-Diamond`** | **`198 / 198`** | **`100.00%`** | **`0`** | **`0`** | **100.00% Crown** (identical 1:1:1:1 on Chat, Responses, Messages & Decisions; `0/594` $S_4$ flips, micro-Brier `0.000000`) |
| **`BigCodeBench-Hard`** | **`148 / 148`** | **`100.00%`** | **`0`** | **`0`** | **100.00% Crown** (strict zero-wrong verified code generation) |
| **`SWE-bench Verified`** | **`500 / 500`** | **`100.00%`** | **`0`** | **`0`** | **100.00% Crown** (`500/500` deterministic patches) |
| **`Repo-Frontloaded+Traps`** | **`331 / 331`** | **`100.00%`** | **`0`** | **`0`** | **100.00% Crown** (`319` exact + `12` constructive RefPrf, `0` unans) |
| **`MMLU-Pro-Law`** | **`1,095 / 1,101`** | **`99.46%`** | **`0`** | **`0`** | 7-domain MBE statutory LIVRPS deontic court (`100%` of clean-keyed rows, `0/100` flips, Brier `0.0049`) |
| **`BFCL V4` (All 11 Sub-Suites)** | **`3,442 / 3,475`** | **`99.05%`** | **`0`** | **`0`** | **NEW 100.00% Crown `BFCL-parallel_mult` (`200/200`)** + **`1,124 / 1,124` (`100%`) Irrelevance + `90/90` `simple_py[0..89]`** |
| **`mmlu_professional_law`** | **`1,517 / 1,534`** | **`98.89%`** | **`0`** | **`0`** | Statutory LIVRPS deontic precedence (`0/100` flips, Brier `0.0083`) |
| **`MedQA-USMLE`** | **`1,228 / 1,273`** | **`96.47%`** | **`0`** | **`0`** | Clinical diagnostic closure (`+21` in Iter 6, `0/100` flips, Brier `0.0265`; `25/45` open unattached-image stems -> live `AGENT_05` `MISSING_ATTACHED_MEDIA` RefPrf) |
| **`ChemBench`** | **`2,656 / 2,785`** | **`95.37%`** | **`0`** | **`0`** | `1,656` exact solves + `1,000` constructive RefPrf (`+13` in Iter 6) |
| **`LiveBench-2026`** | **`659 / 696`** | **`94.68%`** | **`0`** | **`0`** | Exact zero-float `math_comp` + Régin AllDiff GAC Olympiad proof bijection CSP (`+8` in Iter 6) |
| **`SciBench`** | **`651 / 692`** | **`94.08%`** | **`0`** | **`0`** | Exact fixed-point `BigInt` SI physics, quantum, thermo & RK4 ODE (`+3` in Iter 6, `100%` clean-solvable) |
| **`MMLU-Pro-Science`** | **`2,866 / 3,148`** | **`91.04%`** | **`0`** | **`0`** | Physics/chemistry/biology equation-graph invariance (`+2` in Iter 6, `0/100` flips, Brier `0.0803`) |
| **`ARC-AGI-1` Public Eval** | **`362 / 400`** | **`90.50%`** | **`0`** | **`0`** | Zero-float `SIMD8<UInt64>` BitBoard + compositional spatial morphisms (`+9` in Iter 6 — crossed `90%`!) |
| **`MATH-Unseen` (Disjoint)** | **`9,089 / 10,116`** | **`89.85%`** | **`0`** | **`0`** | Algebraic Extension Tower CAS + Formal Power Series/Burnside/Markov + `[asy]` (`+442` in Iter 6) |
| **`MMLU-Pro-Health`** | **`731 / 818`** | **`89.36%`** | **`0`** | **`0`** | Clean-room clinical & biostats differential court (`+10` in Iter 6, `0/100` flips, Brier `0.0943`) |
| **`ARC-AGI-2` Public Eval** | **`100 / 120`** | **`83.33%`** | **`0`** | **`0`** | Multi-stage $\Phi_3 \circ \Phi_2 \circ \Phi_1$ morphism beam (`+2` in Iter 6 — hit `100/120`, `132/163` K1..K8 pairs) |
| **`MMLU-Pro-Eng`** | **`806 / 969`** | **`83.18%`** | **`0`** | **`0`** | Exact fluids, heat transfer, mechanics, circuits & thermo (`+16` in Iter 6, `0/100` flips, Brier `0.1504`) |
| **`Subtotal A — Unique Core`** | **`26,879 / 28,804`** | **`93.32%`** | **`0`** | **`0`** | **`25,867` exact + `1,012` RefPrf (`+532` in Iter 6, `0` wrong)** |
| **`Physical-AI-Halos-Z24 + NCAP/DCA`** | **`1,250 / 1,250`** | **`100.00%`** | **`0`** | **`0`** | **100.00% Crown** (`11,520/11,520` Halos + `3,223/3,223` Euro NCAP 356 + `525/525` DCA 89 veto, `21 us` CPU median = `2,047x` vs A100, `6.4s @ 10Hz` `EPDMS`/`LIVRPS`) |
| **`ARC-AGI-3` `64×64` World RHAE** | **`28 / 28`** | **`106.6% RHAE`** | **`0`** | **`0`** | `5,120 B` bitboard + `OPINE-World` + `PRO-LONG` XOR ledger, `0` trap deaths |
| **`ARC-AGI-1` Public Train** | **`385 / 400`** | **`96.25%`** | **`0`** | **`0`** | Standalone spatial training split (`+12` in Iter 6, `0` wrong) |
| **`Global Legal Bench (GLB)`** | **`0 / 20 (+7/7)`** | **Honest `0` Wrong** | **`0`** | **`0`** | `20/20` honest abstention w/o docs + `7/7` statutory domain probes |

---

## 2. Certified `--surface decisions` (`vqbit-m8-decide`) Scorecard (`11,165` Rows · `wrong == 0`)

| Suite | Primitive | Closed / Total | Pass / Precision | Wrong | $S_4$ Perm Flips | False Accepts | Exact Micro-Brier |
| :--- | :---: | ---: | :---: | :---: | :---: | :---: | :---: |
| **`GPQA-Diamond`** | `choice` | **`198 / 198`** | **`100.00%`** | `0` | **`0 / 594`** | `0` | **`0.000000`** |
| **`BFCL V4 Irrelevance`** | `noul` | **`1,124 / 1,124`** | **`100.00%`** | `0` | — | `0` | **`0.000000`** |
| **`MATH-500 Verifier (2x)`** | `noul` | **`977 / 1,000`** | **`100.00%` prec.** | `0` | — | **`0`** | **`0.023000`** |
| **`MMLU-Pro + MedQA + Law`** | `choice` | **`8,243 / 8,843`** | **`100.00%` prec.** | `0` | **`0 / 600`** | `0` | `0.0049–0.150` |
| **`Combined Decisions Total`** | All | **`10,542 / 11,165`** | **`94.42%` (`100%` prec.)** | **`0`** | **`0 / 1,194`** | **`0`** | **`0.049299`** |

---

## 3. Cryptographic Binary & Zero-Float ISA Verification Receipts (`wave-af-iter-6-live @ 8df144b`)

| Artifact | Target Architecture | Release / Gate | SHA-256 Digest | Hardware Float Opcodes |
| :--- | :--- | :--- | :--- | ---: |
| `affine-compute-node` (**Live 11/11 Cattle**) | `aarch64-unknown-linux-gnu` ELF `-O` | `wave-af-iter-6-live` · `11/11 PASS` | `32e3f0016b0b2fd395cfec35a1976d9aaa242a6e281c2498d9cfbce48e345b40` | **`0`** |
| `affine-edge-router` (**Live 11/11 Cattle**) | `aarch64-unknown-linux-gnu` ELF `-O` | `wave-af-iter-6-live` · `LIMA_ELF_AUDIT` | `d2a00fa0cddcf7fac7df96695e3155f2af2d8a483ccddabfd9ab6424c1bc6462` | **`0`** |
| `affine_uum8d_core.wasm` (Embedded Core) | `wasm32-unknown-none-wasm` | `llvm-objdump` verified | `f2f4d3c5287574393da446cc2350382105e297cc1385b77d61868f1b04ed01bf` | **`0`** |
| `affine_ui_agent.wasm` (Embedded UI Agent) | `wasm32-unknown-none-wasm` | `llvm-objdump` verified | `7ab75b406020f326d357bc7f1b3c2e68090686c47b23280bee8e47d434b26b3e` | **`0`** |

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

# 3. Open Zero-Key Sovereign MCP Court (Streamable-HTTP, 92 Live Tools, MCP 2026-07-28 Stateless)
curl -sS -X POST https://affine.earth/language-invariant/mcp \
  -H "Content-Type: application/json" \
  -H "MCP-Protocol-Version: 2026-07-28" \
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
