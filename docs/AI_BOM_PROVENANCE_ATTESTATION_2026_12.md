# Affine.Earth Clean-Room AI-BOM & Provenance Attestation

- **Document ID:** `AE-SEC-AIBOM-2026-12-R1`
- **Effective Date:** `2026-12-09` (Updated for certified release `wave-af-iter-7-live` @ `2ff4647`)
- **Scope:** Production `affine-compute-node` (SHA-256 `76dfcc26fe5463914006693bf25818094c5e0f8eff240dd6dfaf9181aa11f50b`), `affine-edge-router` (SHA-256 `ea9e9d96c374806fa7c3a4dda49311d8b1f90dd702d1afdea4725466334117f1`), `affine-admin`, `affine-vault`, `ClientWasm`, `M8AccessPortalWasm` (SHA-256 `8efd005a55678d87f3b6b2e011badb279ff84f6fde02b9ed268faaed5a9ee949`), and all 11 US/EU bare-metal fleet servers (`us.affine.earth`, `eu.affine.earth`, `affine.earth`)
- **Governance Contact:** `security@affine.earth` / `legal@affine.earth`

---

## 1. Architectural Sovereignty & Zero-Neural-Weight Runtime Attestation

Affine.Earth hereby attests that its production runtime and client artifacts are **100% first-party, pure zero-float Swift 6.4 discrete integer engines** (`UUM-8D` / `M8 = S4 × C4` / `vQbit` symbolic, algebraic, statutory, clinical, kinematic, and multimodal lattice courts):

1. **Zero Neural Transformer Weights at Runtime:** `0` neural network weight files (`.safetensors`, `.gguf`, `.onnx`, `.pt`, `.bin`), `0` floating-point matrix multiplications, and `0` third-party transformer inference runtimes are loaded, bundled, transmitted, or executed anywhere on the 11-server US/EU production fleet or inside any Wasm32 client artifact.
2. **Binary Zero-Float ISA Verification:** Every production Mach-O (`arm64`), Linux ELF (`aarch64` glibc full-WMO `-O`), and WebAssembly (`wasm32`) output is continuously audited by `affine-isa-audit` (`scripts/ci/verify-zero-float.sh`) enforcing:
   - `OBJ_FLOAT_OPCODES == 0`
   - `ELF_FLOAT_OPCODES == 0`
   - `RAW_FNEG_COUNT == 0`
   - `WASM_FLOAT_OPCODES == 0`
   - `SOFT_FLOAT_SYMBOLS == 0`
   - `MUSL_REFS == 0`
   - `PYTHON_FILES == 0`, `PACKAGE_JSON_FILES == 0`, `NODE_MODULES_DIRS == 0`, `NODE_NPM_NPX_REFS == 0`
   - `Study 52.5` offline clean-room distillation hard-gated by `M8AIBOMLicenseGate` (`Apache-2.0`/`MIT`/`BSD-3-Clause` + `64`-hex SHA-256 pin + zero MaaS/ARR/MAU caps)
3. **Zero Data Retention (`strict-0s-volatile-ram`):** All requests and streaming multimodal sessions execute strictly inside bounded volatile RAM (`SWAP == 0`, `TMP_SPILL == 0`, `CADDY_LOG == 0`, `CORE == 0`) with deterministic zeroization upon response completion.

---

## 2. Clean IP Chain of Title & Restricted-License Exclusion Policy

Affine.Earth enforces a strict, zero-exception intellectual property chain of title across all production code, offline research tooling, documentation, and partner artifacts:

1. **Prohibited License Classes (`0` Permitted Exceptions):** Affine.Earth does **not** ingest, derive from, bundle, fine-tune, distill, or depend upon any open-weight checkpoint or model artifact governed by:
   - **Model-as-a-Service (MaaS) restrictions** or hosted-API commercial prohibitions,
   - **Revenue-cap or gross-receipts royalty triggers** (at any annual recurring revenue tier),
   - **Monthly Active User (MAU) ceilings** or custom commercial license agreements,
   - **Non-commercial (`CC-BY-NC`), field-of-use, territory, or healthcare/defense exclusion clauses**,
   - **Proprietary database-right encumbrances** or custom "ecosystem" / "community" weight licenses.
2. **Strict Permissive Allowlist for Offline Clean-Room Tooling (`M8AIBOMLicenseGate`):**
   - Any offline structural inspection utility (`Sources/M8SafetensorsToVQbitTransducer/M8AIBOMLicenseGate.swift` and `scripts/bench/`) is compiled with a hard startup manifest gate that unconditionally aborts (`exit 1`) unless the manifest satisfies all five invariants:
     * `license IN {"Apache-2.0", "MIT", "BSD-3-Clause"}`
     * `maas_restriction == false`
     * `revenue_cap == false`
     * `field_of_use_restriction == false`
     * Valid 64-character SHA-256 cryptographic revision pin + zero match against the cryptographic SHA-256 restricted-donor blocklist.
3. **Permanent CI Enforcement (`POISON_PILL_MODEL_REFS == 0`):**
   - Every commit, pull request, release tag, and cattle-fleet rollout executes `scripts/ci/verify-zero-float.sh` and `scripts/ci/wave-af-self-validate.sh`, which enforce `POISON_PILL_MODEL_REFS == 0` across `Sources/`, `Tests/`, `scripts/`, `configs/`, `Web/`, and `Docs/`.

---

## 3. Enterprise & Government Commercial Warranty Summary

| Compliance Axis | Verified Production State |
|---|---|
| **Runtime Model Weights Shipped / Executed** | **`0` bytes** (100% first-party discrete Swift 6.4 symbolic & lattice engines) |
| **Third-Party Royalty Cliffs / ARR Caps** | **None (`$0` / uncapped at any ARR scale)** |
| **Third-Party MaaS / API Redistribution Restrictions** | **None (100% unrestricted commercial, cloud, marketplace, & sovereign deployment)** |
| **Mandatory Third-Party Attribution Badges** | **None** |
| **Continuous Binary ISA & AI-BOM CI Gates** | **`OBJ_FLOAT_OPCODES == 0`, `ELF_FLOAT_OPCODES == 0`, `WASM_FLOAT_OPCODES == 0`, `POISON_PILL_MODEL_REFS == 0`** |
| **Live Comparative Evaluation Baselines** | Strictly confined to customer-deployed live API endpoints (e.g., Azure Foundry `gpt-4.1-mini` and Apache-2.0 `gpt-oss-120b` in `FOUNDRY_MODEL_ROUTER_VS_AFFINE_PROOF_2026_12`) — never ingested into Affine runtimes. |
