# ASID-1 Specification — Decoupled Post-Quantum Identity, Hybrid Ed25519 + FIPS 204 ML-DSA-65 NTT Dyad, & 100% Full-Balance Split-Burn Conservation

> **Status:** Production Live Specification (`v1.0` · Updated `2026-12-09` for `wave-af-iter-7-live` @ `2ff4647` · `OBJ_FLOAT_OPCODES == 0`, `ELF_FLOAT_OPCODES == 0`, `RAW_FNEG_COUNT == 0`, `WASM_FLOAT_OPCODES == 0`, `SOFT_FLOAT_SYMBOLS == 0`, `PYTHON_FILES == 0`, `POISON_PILL_MODEL_REFS == 0`)  
> **Reference Implementation:** `Sources/UUM8DCore/M8ASIDProtocol.swift`, `Sources/UUM8DCore/M8AffineVaultCrypto.swift`, `Sources/AffineVaultCLI/main.swift`, `Sources/AffineAdminCLI/main.swift`  
> **Companion Compliance Schedules:** [`AE-SEC-ZDR-2026-12-R3`](./ZDR_SECURITY_ARCHITECTURE_AE_SEC_ZDR_2026_12_R3.md) · [`AE-SEC-AIBOM-2026-12-R1`](./AI_BOM_PROVENANCE_ATTESTATION_2026_12.md)  
> **Maintainer:** Affine.Earth LLC (`security@affine.earth` · https://affine.earth)

---

## 1. Architectural Problem Statement

Conventional AI API billing and agentic identity systems couple three distinct trust boundaries into a single linkable credential:
1. **Long-Lived Account Identity** (historically an email address, bearer key, or reused EVM `0x` public address),
2. **Online Request Authentication** (classical elliptic-curve or bearer secrets vulnerable to harvest-now-decrypt-later and post-quantum Shor attacks), and
3. **Value Settlement / Funding Wallets** (reused EVM deposit/spending accounts whose secp256k1 public keys become permanently exposed on-chain the instant `nonce >= 1`).

**ASID-1** cleanly decouples all three planes using pure-integer Swift 6.4 cryptography (`0` IEEE-754 floating-point instructions, `0` Foundation runtime dependencies, `0` PII stored on compute or ledger nodes).

---

## 2. Plane 1 — Decoupled Immutable Identity (`asid_<32hex>`) & 64-Byte Zero-PII Ledger Record

An **ASID-1** principal identifier is a 128-bit big-endian cryptographic digest derived strictly from genesis public key material:

```text
asid = BLAKE2b_128("AFFINE_ASID1_GENESIS_V1" || Ed25519_pk_genesis (32B) || ML-DSA-65_pk_hash_genesis (32B) || optional_domain_salt)
wire_format = "asid_" + lower_hex(asid)   // 37 ASCII bytes exact
```

- **Forward Key-Rotation Invariance:** Rotating the active hybrid authentication dyad (`rotate-auth`) increments `auth_epoch: UInt32` and updates `active_auth_hash = BLAKE2b_256(Ed25519_pk (32B) || ML-DSA-65_pk_hash (32B))` without mutating `asid` or breaking ledger continuity.
- **Fixed 64-Byte Binary Storage (`$KV.ACCOUNTS_M8`):** Fleet servers store strictly a fixed 64-byte big-endian binary record (`account_id`, `account_type`, `currency`, `discount_bps_div25`, `status_flags`, `rpm_limit`, `available_pico: Int128`, exact token/request counters). Zero emails, names, IP addresses, or EVM `0x` sender addresses are ever persisted.

---

## 3. Plane 2 — Pure-Integer Hybrid Ed25519 + FIPS 204 ML-DSA-65 NTT Dyad

Every ASID-1 client request and authority mutation is authenticated using RFC 9530 (`Content-Digest: sha-256=:...:`) + RFC 9421 (`Signature-Input` / `Signature`) over a hybrid classical + post-quantum signature dyad:

| Parameter | Value | Implementation Invariant |
| --- | --- | --- |
| **Classical Component** | RFC 8032 Ed25519 (`32 B` pubkey, `64 B` sig) | Pure-integer Field $\mathbb{F}_{2^{255}-19}$ |
| **Post-Quantum Component** | NIST FIPS 204 **ML-DSA-65** (`1,952 B` pubkey, `3,309 B` sig) | Pure `Int32`/`Int64` modular arithmetic (`OBJ_FLOAT_OPCODES == 0`) |
| **NTT Ring & Modulus** | $R_q = \mathbb{Z}_q[X]/(X^{256}+1)$, **$q = 8,380,417$** | Exact integer Cooley-Tukey / Gentleman-Sande NTT (`M8MLDSA65NTT`) |
| **Module Dimensions** | $k = 6, l = 5, \eta = 4, \tau = 49, d = 13$ | Exact `Power2Round` (Alg. 35), `Decompose` (Alg. 36), `MakeHint`/`UseHint` |
| **Bounds** | $\gamma_1 = 2^{19} = 524,288$, $\gamma_2 = (q-1)/32 = 261,888$, $\beta = 196$, $\omega = 55$ | Strict constant-time equality & deterministic BLAKE2b XOF expansion |
| **Vault-at-Rest Protection** | Pure-integer Argon2id KDF + Affine Unimodular Key Wrap + AEAD (`M8AffineVaultCrypto`) | `chmod 600` local vault + immediate `M8SecureZeroize.wipeArray` after RAM use |

---

## 4. Plane 3 — 100% Full-Balance Split-Burn Conservation on Hardened Funding Slots ($W_k$)

To eliminate post-quantum secp256k1 public-key exposure on EVM funding chains (Base `eip155:8453`, Ethereum `eip155:1`), ASID-1 enforces **Single-Spend Full-Balance Split-Burn** over strictly `nonce == 0` funding slots $W_k$:

1. **Precondition:** Active funding slot $W_k$ MUST have on-chain `nonce == 0` and exact integer balance $B \in \mathbb{Z}_{>0}$ (`Int128` pico-units, `$1.00 = 10^{12}` pico-units).
2. **Atomic Split-Burn Transition** for payment $P$ ($0 < P \le B$) to fresh `nonce == 0` treasury slot $T_m$:
   - Transfer $P$ to treasury slot $T_m$,
   - Sweep exact remainder $R = B - P$ to fresh `nonce == 0` successor slot $W_{k+1}$ (if $R > 0$),
   - Immediately tombstone $W_k$ as `TOMBSTONED_K_EXPOSED` with resting balance strictly `0`.
3. **Exact Conservation Law (Zero Rounding Loss, Zero Floats):**
   $$P + R = B \quad \land \quad \text{resting\_balance}(W_k) = 0$$
   Every executed plan is sealed with `amb128 = BLAKE2b_128("AFFINE_SPLIT_BURN_V1|...")`.
4. **Parse-Boundary `0x` Sender Erasure:** Upon verifying an ERC-20 `Transfer` receipt on-chain, `M8EvmHexParser.parseReceiptJSON` immediately discards `topics[1]` (sender `0x` wallet address) at the parse boundary before crediting `amount * 1_000_000` pico-units and atomically burning the claim nullifier in `$KV.DEPOSIT_NULLIFIERS_M8`.

---

## 5. Offline 1-of-2 Founder Ed25519 Quorum, Fail-Closed Treasury Ring & `unlock-access-now.sh` Activation Ritual

- Governance authority over `$KV.TREASURY_RING_M8` and `/v1/admin/*` requires a **1-of-2 Founder Ed25519 Quorum** (`founder-primary-ed25519` or `founder-recovery-ed25519`) generated strictly offline (`affine-vault generate-founder-quorum --offline`).
- Compute nodes compile and verify ONLY the two 32-byte public keys (`/etc/affine-uum8d/founder_quorum_pubkeys.json`, `chmod 600`); private seeds never leave the operator's air-locked `chmod 600` `founder_quorum.m8vault` and are never transmitted or committed to git.
- Any unsigned environment override (`AFFINE_TREASURY_EVM_ADDRESS`), tampered manifest, unactivated ring, or invalid signature triggers immediate fail-closed `HTTP 503` (`FATAL_TREASURY_TAMPER` / `FATAL_TREASURY_SIGNATURE_INVALID`) on `/access` and `/v1/billing/*`.
- **Operational Activation Ritual (`unlock-access-now.sh`):** To activate or rotate the live rolling `nonce == 0` treasury ring across all `11/11` US/EU cattle nodes (`AE_US` 4-node ↔ `AE_EU` 7-node dual-domain NATS `v2.15.3`), the founder runs the local air-locked `~/.gaiaftcl/vault/unlock-access-now.sh` workflow:
  1. Exports hardened BIP-44 `m/44'/60'/9000'/<gen>'/<slot>` `nonce == 0` treasury addresses offline from the encrypted vault,
  2. Signs the canonical ring manifest using either `founder-primary-ed25519` or `founder-recovery-ed25519` (1-of-2 quorum),
  3. Publishes the signed manifest atomically into `$KV.TREASURY_RING_M8` via authenticated `/v1/admin/*` RFC 9421/9530 transport with immediate local RAM zeroization (`M8SecureZeroize`), transitioning `/access` and `/v1/billing/assets` from fail-closed `503` to verified `HTTP 200` (`WASM_FLOAT_OPCODES == 0` on `access_portal.wasm`, SHA-256 `8efd005a55678d87f3b6b2e011badb279ff84f6fde02b9ed268faaed5a9ee949`).

---

## 6. Certified Binary & Fleet Receipts (`wave-af-iter-7-live @ 2ff4647`)

- **Live Fleet (`11/11` Bare-Metal AArch64):** `4×` US Manassas (`us.affine.earth`, `["US"]`) + `2×` DE Nuremberg + `5×` FI Helsinki (`eu.affine.earth`, `["DE", "FI"]`); `33` workers; `16/16` zero-PII `$KV` buckets.
- **Linux `aarch64` `affine-compute-node` SHA-256:** `76dfcc26fe5463914006693bf25818094c5e0f8eff240dd6dfaf9181aa11f50b` (`ELF_FLOAT_OPCODES == 0`, `RAW_FNEG_COUNT == 0`).
- **Linux `aarch64` `affine-edge-router` SHA-256:** `ea9e9d96c374806fa7c3a4dda49311d8b1f90dd702d1afdea4725466334117f1` (`ELF_FLOAT_OPCODES == 0`, `RAW_FNEG_COUNT == 0`).
- **Embedded Wasm32 `access_portal.wasm` SHA-256:** `8efd005a55678d87f3b6b2e011badb279ff84f6fde02b9ed268faaed5a9ee949` (`WASM_FLOAT_OPCODES == 0`).
