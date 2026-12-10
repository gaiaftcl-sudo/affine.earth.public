# Affine.Earth Sovereign Prepaid Billing, $25.00 Starter Gift & Regulated Stablecoin Rails

**Release:** `wave-ar-starter-gift-live` · **Date:** December 10, 2026 · **ZDR:** `strict-0s-volatile-ram` · **Float Opcodes:** `0`

---

## 1. Zero-PII Self-Serve Onboarding & $25.00 Automatic Starter Gift

Every new developer provisioning an API key at **`https://affine.earth/access`** receives **`$25.00` (`25,000,000` micro-USD)** in immediate promotional compute credits to evaluate all five production models (`vqbit-m8-s4:free`, `vqbit-m8-decide`, `vqbit-m8-s4`, `vqbit-m8-av`, `vqbit-m8-pro`) and all `136` Remote MCP (`2026-07-28`) tools—with **zero email signup, zero cookies, zero credit cards, and zero PII**.

### Three-Layer Zero-PII Anti-Sybil Guard
1. **Layer 1 — Embedded Swift `Wasm32` SHA-256 Proof-of-Work (`difficulty_bits: 18`):**
   - `GET /v1/billing/pow-challenge` returns a 120-second HMAC-signed challenge.
   - `Public/access_portal.wasm` (`WASM_FLOAT_OPCODES == 0`) solves `SHA256(challenge || ":" || nonce)` with `>= 18` leading zero bits in ~150 ms inside the browser.
   - Invalid, expired, or forged PoW proofs are rejected fail-closed with `HTTP 422 INVALID_POW_SOLUTION`.
2. **Layer 2 — Daily-Salted Zero-PII Subnet Cooldown (24h TTL):**
   - Client IPv4 `/24` or IPv6 `/48` prefix is hashed with an ephemeral UTC-daily in-RAM salt (`SHA256(daily_salt || subnet_prefix)`). Raw IPs are discarded immediately and never written to disk or NATS.
   - A second provision from the same subnet within 24 hours succeeds cleanly (`HTTP 200`) with a valid `aff_live_...` API key and dedicated deposit address at `$0.00` starter balance (`starter_grant_reason: "SUBNET_24H_COOLDOWN"`).
3. **Layer 3 — Cluster-Wide Daily Grant Circuit-Breaker (`$2,500.00/day`):**
   - Enforced atomically across US & EU JetStream domains (`PROMO_LEDGER_M8` + `PROMO_POLICY_M8`).

---

## 2. Dual-Bucket (`Promo` vs `Paid`) Accounting & Deterministic Waterfall

Every account maintains two orthogonal exact-integer (`Int128` pico-USD, `10^-12` USD) credit buckets:
- `promo_balance_micro_usd`: Starter grants and cryptographic `Ed25519` corporate gift vouchers (`aff_gift_v1_...`).
- `paid_balance_micro_usd`: Settled on-chain stablecoin deposits (`100%` customer-funded revenue).
- **Conservation Invariant:** `promo_balance_micro_usd + paid_balance_micro_usd == total_balance_micro_usd` at every atomic state transition.
- **Deterministic Waterfall Debit:** Paid inference consumes `promo` FIRST; when `promo` reaches `0`, the exact remainder spills cleanly into `paid` with zero rounding drift (`ONCHAIN_PAID_RECON_RESIDUAL == 0`, `PROMO_GRANT_RECON_RESIDUAL == 0`).

---

## 3. Cryptographic `Ed25519` Corporate Gift Vouchers (`aff_gift_v1_...`)

Enterprise evaluation and partner grants are minted offline on the airgapped Mac Corporate Plane (`CORP_02` / `CORP_03` / `CORP_05`) as 112-byte Base64URL-encoded tokens (`48B M8GF` binary payload + `64B RFC 8032 Ed25519` signature):
- **1-Click Web Redemption:** `https://affine.earth/access?gift=aff_gift_v1_...`
- **API Redemption:** `POST /v1/billing/gifts/redeem` (`Authorization: Bearer <aff_live_...>`, body `{"gift_code":"aff_gift_v1_..."}`)
- **Enforced Responses:** `HTTP 200` valid credit, `HTTP 403` tampered/bad signature, `HTTP 409` replay/max-uses reached, `HTTP 410` expired or revoked tombstone (`PROMO_REDEEMED_M8`).

---

## 4. Zero-Custody Watch-Only BIP-32 `xpub` Per-User Deposit Architecture

- All 11 US & EU compute nodes hold **zero private keys**. They hold only a Founder-signed watch-only BIP-32 extended public key (`m/44'/60'/0'/0`).
- Each provisioned account receives **strictly one** deterministic EIP-55 `0x...` deposit address (US allocates even HD indices `0, 2, 4, ...`; EU allocates odd HD indices `1, 3, 5, ...` for zero cross-region collisions, with automatic cross-region NATS leafnode read-through across `AE_US <-> AE_EU`).
- Browser `/access` enforces **`VISIBLE_0X_ADDRESS_COUNT == 0`** before key creation and **`== 1`** after key creation, with client-only browser persistence (`0` cookies, `0` server tracking) and instant `[Forget Key]` wipe.

### Supported Regulated Multi-Decimal (`6` & `18` Dec) Stablecoins (`GET /v1/billing/assets`)
- **Base (`eip155:8453`, `"safe"` finality):** `USDC` (`6` dec), `EURC` (`6` dec)
- **Ethereum (`eip155:1`, `"safe"` finality):** `USDC` (`6` dec), `FIDD` — Fidelity Digital Dollar (`18` dec, `UInt128 / 10^12`), `EURC` (`6` dec), `EURCV` (`18` dec), `PYUSD` (`6` dec), `RLUSD` (`18` dec)
- **Arbitrum (`eip155:42161`, `"safe"` finality):** `USDC` (`6` dec)
- **Polygon (`eip155:137`, `"finalized"` finality):** `USDC` (`6` dec)

---

## 5. Wire Endpoints Summary

| Method & Path | Auth | Purpose |
|---|---|---|
| `GET /v1/billing/assets` | None | Lists all 10 verified regulated stablecoin contracts & HD deposit status |
| `GET /v1/billing/pow-challenge` | None | Issues 120s HMAC-signed SHA-256 PoW challenge (`difficulty_bits: 18`) |
| `GET /v1/billing/promo-policy` | None | Public read-only starter gift & daily cap telemetry |
| `POST /v1/billing/accounts/provision` | None (PoW) | Provisions `aff_live_...`, single EIP-55 deposit address, & `$25.00` starter credit |
| `POST /v1/billing/gifts/redeem` | `Bearer aff_live_...` | Verifies Ed25519 `aff_gift_v1_...` voucher and credits `promo` bucket |
| `GET /v1/billing/balance` | `Bearer` | Returns exact `total`, `promo`, and `paid` micro-USD / pico-USD balances |
| `GET /v1/billing/account` | `Bearer` | Full zero-PII console: deposit address, dual-bucket balances, sub-keys, AMB-128 receipts |
| `POST /v1/billing/deposits/claim` | None | Optional immediate tx-hash lookup fallback (automatic `eth_getLogs` watcher credits in ~5s) |
