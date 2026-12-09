# Affine.Earth — Stateless 11-Cattle Network & Zero Data Retention (ZDR) Architecture (`AE-SEC-ZDR-2026-12-R3`)

- **Document ID:** `AE-SEC-ZDR-2026-12-R3`
- **Effective Date:** `2026-12-09` · **Release:** `wave-af-iter-7-live` (`2ff4647`) · **OpenRouter Schema:** `v2.4`
- **Live HTML Compliance Endpoints (HTTP 200 · Zero Trackers):**
  - `https://affine.earth/security-architecture`
  - `https://affine.earth/privacy`
  - `https://affine.earth/commercial`
  - `https://affine.earth/license`
- **Attested By:** Richard P. Gillespie, Founder & Chairman, Affine.Earth LLC (Norwich, Connecticut, USA · `security@affine.earth`)

---

## 1. Binding Security & Zero-Data-Retention Attestation

All **five** live production slugs (`affine-earth/vqbit-m8-pro`, `affine-earth/vqbit-m8-av`, `affine-earth/vqbit-m8-s4`, `affine-earth/vqbit-m8-s4:free`, and `affine-earth/vqbit-m8-decide`), all four wire surfaces (`/v1/chat/completions`, `/v1/responses`, `/v1/messages`, `/v1/decisions`), the chunked **`8 GiB` volatile multimodal arena** (`/v1/multimodal/sessions`), the live RSI creative stream (`POST /v1/multimodal/rsi-stream`), and the **`108`-tool MCP `2026-07-28` server** execute natively on **11 identical stateless first-party `AArch64` bare-metal compute nodes (`4 US` + `7 EU`, `33` compute workers)** with:

- **0-byte payload logging** (`log { output discard }`, `CADDY_LOG == 0`),
- **0-second volatile-RAM retention** (`X-Affine-ZDR: strict-0s-volatile-ram`),
- **0 disk swap & 0 core dumps** (`swapoff -a`, `/etc/fstab` swap stripped, `vm.swappiness = 0`, `fs.suid_dumpable = 0`, `LimitCORE=0`),
- **0 `/tmp` disk spills** (`TMP_SPILL == 0` across both inference/8 GiB multimodal sessions and regional S3 `/dev/shm` binary deployments),
- **Direct in-region NIC TLS 1.3 termination** via 4-SAN DNS-01 Let's Encrypt certificate (zero third-party CDN/WAF proxy decryption),
- **Zero prompt training** and **zero third-party AI inference sub-processors** (`0` external neural weights at runtime; `AE-SEC-AIBOM-2026-12-R1`, `POISON_PILL_MODEL_REFS == 0`).

---

## 2. Kernel, TLS, Volatile Arena & Post-Quantum Controls (`11/11` Audit Clean)

| Control Layer | Enforced 11-Cattle Configuration & Auditable Invariant |
| :--- | :--- |
| **Direct In-Region TLS 1.3** | Grey-cloud DNS-only routing; TLS 1.3 terminates directly on node NICs via a unified 4-SAN DNS-01 Let's Encrypt cert (`affine.earth`, `us.affine.earth`, `eu.affine.earth`, `www.affine.earth`) with zero CDN proxy decryption. |
| **Zero HTTP / Disk Spill** | Stateless TLS 1.3 edge (`Caddy` + zero-float Swift `affine-edge-router`) enforces `log { output discard }`, unbuffered SSE (`flush_interval -1`, `X-Accel-Buffering: no`), `256 MiB` RAM-only request bodies, and `86,400s` continuous SSE timeouts. |
| **Zero Swap & Core Dumps** | `swapoff -a`, `/etc/fstab` stripped, `vm.swappiness = 0`, `fs.suid_dumpable = 0`, and `systemd` `LimitCORE=0` prevent volatile RAM from ever spilling to NVMe. |
| **`8 GiB` Volatile Multimodal Arena** | `vqbit-m8-pro` (`8 GiB`), `vqbit-m8-av` (`1 GiB`), `vqbit-m8-decide` (`256 MiB`), and `vqbit-m8-s4` (`64 MiB`) execute inline base64 and chunked `/v1/multimodal/sessions` streams strictly inside bounded `/dev/shm` RAM rings (`disk_spill_bytes == 0`) zeroized deterministically on `DELETE` or completion. |
| **Host-Pinned Residency Metadata** | `GET /v1/models` dynamically binds jurisdictional locality from the HTTP `Host` header: `us.affine.earth` -> `["US"]`, `eu.affine.earth` -> `["DE", "FI"]`, global `affine.earth` -> `["US", "DE", "FI"]`. Zero US ↔ EU prompt transit. |
| **Dual-Domain Zero-SPOF NATS `v2.15.3`** | `AE_EU` (7 nodes) ↔ `AE_US` (4 nodes) via redundant multi-peer leafnodes with zero transatlantic Raft consensus, `R=3` one-way read-only cartridge mirrors, and **`16/16` zero-PII `$KV` buckets** (`48 B` `$KV.BILLING_ROLLUP_M8` + `KV_BILLING_GLOBAL_M8` fan-in; `64 B` `$KV.ACCOUNTS_M8` & `$KV.AZURE_SAAS_SUBS_M8` — zero IPs, emails, prompts, or `0x` sender wallets). |
| **Private Immutable S3 Artifact Vault** | 4-node US Garage `v2.6.0` cluster (`rf=2`, private-only) + EU Helsinki S3 mirror; rolling deployments pull certified ELF64 binaries strictly into `/dev/shm` RAM with cryptographic workstation-anchored SHA-256 verification (`TMP_SPILL == 0`). |
| **ASID-1 Post-Quantum Identity & Founder Quorum** | Hybrid Ed25519 + NIST FIPS 204 **ML-DSA-65** NTT dyads (`RFC 9421`/`9530`), parse-boundary `0x` sender erasure, 100% single-spend Split-Burn conservation, and offline 1-of-2 Founder Ed25519 Quorum (`founder_quorum_pubkeys.json`, fail-closed `HTTP 503` on tamper). |
| **Zero-Float ISA & Clean-Room AI-BOM** | `OBJ_FLOAT_OPCODES == 0`, `ELF_FLOAT_OPCODES == 0`, `RAW_FNEG_COUNT == 0`, `SOFT_FLOAT_SYMBOLS == 0`, `WASM_FLOAT_OPCODES == 0`, `MUSL_REFS == 0`, `PYTHON_FILES == 0`, `NODE_NPM_NPX_REFS == 0`, `POISON_PILL_MODEL_REFS == 0`. |

---

## 3. 11-Cattle Fleet & Subprocessor Register

| Slots / Hostname | Geographic Residency | Infrastructure Specification | Subprocessor Scope |
| :--- | :--- | :--- | :--- |
| **Slots 1–4 (`US`)** · `us.affine.earth` | United States (`["US"]`) — Manassas, VA | `4×` Dedicated ARM64 Nodes (`12` compute workers) | **Netcup GmbH** — Physical hosting & L3 transit only |
| **Slots 5–6 (`EU`)** · `eu.affine.earth` | Germany (`["DE"]`) — Nuremberg, DE | `2×` Dedicated ARM64 Nodes (`6` compute workers) | **Netcup GmbH** — Physical hosting & L3 transit only |
| **Slots 7–11 (`EU`)** · `eu.affine.earth` | Finland (`["FI"]`) — Helsinki, FI | `5×` Bare-Metal Ampere Altra ARM64 Nodes (`15` compute workers) | **Hetzner Online GmbH** — Bare-metal colocation & L3 transit only |

---

## 4. Certified Production Binary Digests (`wave-af-iter-7-live`)

- **`affine-compute-node`** (`aarch64-unknown-linux-gnu`, full-WMO `-O`, `ELF_FLOAT_OPCODES == 0`, `RAW_FNEG_COUNT == 0`):
  `76dfcc26fe5463914006693bf25818094c5e0f8eff240dd6dfaf9181aa11f50b`
- **`affine-edge-router`** (`aarch64-unknown-linux-gnu`, full-WMO `-O`, `ELF_FLOAT_OPCODES == 0`, `RAW_FNEG_COUNT == 0`):
  `ea9e9d96c374806fa7c3a4dda49311d8b1f90dd702d1afdea4725466334117f1`
- **`access_portal.wasm`** (`wasm32-unknown-none-wasm`, `WASM_FLOAT_OPCODES == 0`):
  `8efd005a55678d87f3b6b2e011badb279ff84f6fde02b9ed268faaed5a9ee949`
