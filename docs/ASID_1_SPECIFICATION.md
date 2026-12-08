# ASID-1 Specification — Decoupled Post-Quantum Identity, Hybrid Ed25519 + FIPS 204 ML-DSA-65 NTT Dyad, & 100% Full-Balance Split-Burn Conservation

> **Status:** Production Live Specification (`v1.0`, `OBJ_FLOAT_OPCODES == 0`, `SOFT_FLOAT_SYMBOLS == 0`, `PYTHON_FILES == 0`)  
> **Reference Implementation:** `Sources/UUM8DCore/M8ASIDProtocol.swift`, `Sources/UUM8DCore/M8AffineVaultCrypto.swift`, `Sources/AffineVaultCLI/main.swift`, `Sources/AffineAdminCLI/main.swift`  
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

## 5. Offline 1-of-2 Founder Ed25519 Quorum & Fail-Closed Treasury Ring

- Governance authority over `$KV.TREASURY_RING_M8` and `/v1/admin/*` requires a **1-of-2 Founder Ed25519 Quorum** (`founder-primary-ed25519` or `founder-recovery-ed25519`) generated strictly offline (`affine-vault generate-founder-quorum --offline`).
- Compute nodes compile and verify ONLY the two 32-byte public keys (`founder_quorum_pubkeys.json`); private seeds never leave the operator's air-locked `chmod 600` `founder_quorum.m8vault`.
- Any unsigned environment override (`AFFINE_TREASURY_EVM_ADDRESS`), tampered manifest, or invalid signature triggers immediate fail-closed `HTTP 503` (`FATAL_TREASURY_TAMPER` / `FATAL_TREASURY_SIGNATURE_INVALID`) on `/access` and `/v1/billing/*`.
