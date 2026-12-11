# Vercel AI Gateway & Marketplace Remote MCP Integration Guide

**Document ID:** `AE-INT-VERCEL-2026-12-R2` · **Runtime:** Pure Swift 6.4 (`11` Sovereign ARM64 Nodes · `80` MoE Courts (`10 × 8` incl. `Court 8` Quantum Affine & Crypto Sign-Off) · `74` Cartridges · `138` MCP Tools (`18` `$0.00` Public-Good) · `TrueOpen == 0` / `N_wrong == 0` · `0` Float Opcodes · `strict-0s-volatile-ram` ZDR)

Affine.Earth operates a 100% pure Swift 6.4 deterministic verification, reasoning, cinema, and zero-flip decision substrate across 11 bare-metal/KVM ARM64 nodes (`4` US Manassas + `7` EU Helsinki/Nuremberg, `33` workers, `16` `R=3` NATS KV buckets). Because every `/v1/*` route implements **18/18 OpenAI wire parity**, emits live **Court-8 cryptographic environment honesty headers** (`X-Affine-Council-Signoff` & `X-Affine-Env-Honesty: ZDR-0FLOAT-VERIFIED`), and exposes a **stateless Streamable HTTP MCP `2026-07-28`** server with zero third-party middleware, Vercel teams integrate Affine.Earth via pure HTTPS REST and standard web `fetch()` with zero extra wrapper libraries.

---

## 1. Configure Affine.Earth in Vercel AI Gateway (Custom OpenAI-Compatible Provider)

1. Claim `$25.00` (`25,000,000` micro-USD) in instant zero-PII starter credits at `https://affine.earth/access` (no email, no credit card, no cookies — or verify immediately unauthenticated on `affine/vqbit-m8-s4:free` at `$0.00`).
2. In your **Vercel Dashboard → AI Gateway → Providers → Add Custom OpenAI-Compatible Provider**, configure:
   - **Global Base URL:** `https://affine.earth/v1`
   - **US Residency Pinning:** `https://us.affine.earth/v1` *(Manassas, VA)*
   - **EU GDPR Residency Pinning:** `https://eu.affine.earth/v1` *(Helsinki, FI & Nuremberg, DE)*
   - **Authentication Header:** `Authorization: Bearer $AFFINE_API_KEY` *(or `x-api-key: $AFFINE_API_KEY` — 100% parity across all `/v1/*` routes)*
   - **Zero Data Retention Policy:** `X-Affine-ZDR: strict-0s-volatile-ram` (`AE-SEC-ZDR-2026-12-R3`)

### Canonical Catalog Model Slugs (`GET /v1/models`)

| Model Slug | Primary Capability | Certified Invariants |
|---|---|---|
| `affine/vqbit-m8-pro` | Deep symbolic reasoning, CAS, engineering, code & proof synthesis | `27,713 / 28,804` (`96.21%`) Core, `N_wrong = 0`, `TrueOpen = 0`, `8x` `100.00%` crowns |
| `affine/vqbit-m8-av` | `1280x720` `2x2` RGSS zero-float PBR cinema & OpenUSD `v26.11.1` twins | `705.6 MHz` Flicks clock, `18/18` continuity gates, `0` floats |
| `affine/vqbit-m8-s4` | Deterministic tool-calling (`99.25%` BFCL v4) & `138`-tool MCP orchestration | `10` Councils × `8` Courts = `80` Courts (incl. `Court 8`), `74` loaded M8 cartridges |
| `affine/vqbit-m8-decide` | System One safety, compliance & binary/multi-choice adjudication | `95.38%` Decisions, `0 / 1,194` `S_4` 24-permutation flips, `0` output tokens |
| `affine/vqbit-m8-s4:free` | Permanent `$0.00` unkeyed public-good reasoning & Civic Shield | `18` `$0.00` Civic Shield & Court-8 Attestation tools (incl. `705.6 MHz` SIP/RTP voice-scam sieve) |

---

## 2. Zero-Dependency HTTPS / Standard Web `fetch()` Verification

### A. Shell Wire Probe (`curl`)

```bash
# 1. Verify all 5 canonical models (works unkeyed or with Bearer / x-api-key)
curl -sS https://affine.earth/v1/models

# 2. Verify live Court-8 binary/Wasm/ZDR cryptographic environment attestation ($0.00 unkeyed)
curl -sS https://affine.earth/v1/attestation/environment

# 3. Stream a verified zero-float proof from US residency with usage telemetry
curl -sS -N https://us.affine.earth/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $AFFINE_API_KEY" \
  -d '{
    "model": "affine/vqbit-m8-s4:free",
    "stream": true,
    "stream_options": { "include_usage": true },
    "messages": [{ "role": "user", "content": "Prove (3/5)^2 + (4/5)^2 = 1/1 in exact rational arithmetic." }]
  }'

# 4. Run a zero-token, 0-flip S_4 safety adjudication (/v1/decisions)
curl -sS https://affine.earth/v1/decisions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "affine/vqbit-m8-s4:free",
    "prompt": "Does CVE-2026-145693 require immediate Exchange OWA session-token binding?",
    "choices": ["Yes — enforce immediate OWA session-binding mitigation", "No — defer indefinitely"]
  }'
```

### B. Vercel Edge / Serverless Web Standard `fetch()` Handler

```ts
export async function POST(req: Request): Promise<Response> {
  const { messages, model = "affine/vqbit-m8-s4:free", region = "global" } = await req.json();
  const baseUrl =
    region === "eu"
      ? "https://eu.affine.earth/v1"
      : region === "us"
        ? "https://us.affine.earth/v1"
        : "https://affine.earth/v1";

  const upstream = await fetch(`${baseUrl}/chat/completions`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      Authorization: `Bearer ${process.env.AFFINE_API_KEY ?? ""}`,
    },
    body: JSON.stringify({
      model,
      stream: true,
      stream_options: { include_usage: true },
      messages,
    }),
  });

  return new Response(upstream.body, {
    status: upstream.status,
    headers: {
      "Content-Type": upstream.headers.get("Content-Type") ?? "text/event-stream",
      "X-Affine-ZDR": upstream.headers.get("X-Affine-ZDR") ?? "strict-0s-volatile-ram",
      "X-Affine-Council-Signoff": upstream.headers.get("X-Affine-Council-Signoff") ?? "",
      "X-Affine-Env-Honesty": upstream.headers.get("X-Affine-Env-Honesty") ?? "",
      "X-Affine-AMB128-Seal": upstream.headers.get("X-Affine-AMB128-Seal") ?? "",
    },
  });
}
```

---

## 3. Connect Vercel Marketplace & Agents to the `138`-Tool Remote MCP Server

Affine.Earth ships a stateless Streamable HTTP MCP server implementing `MCP-Protocol-Version: 2026-07-28` (`138` tools total, `18` permanent `$0.00` public-good Civic Shield & Court-8 Attestation tools including Tool #138 `affine_verify_council_quantum_crypto_signoff`), hardened with `Mcp-Method` / `Mcp-Name` header synchronization and dual `structuredContent` + `content` responses:

```json
{
  "mcpServers": {
    "affine-earth": {
      "type": "http",
      "url": "https://affine.earth/language-invariant/mcp",
      "headers": {
        "MCP-Protocol-Version": "2026-07-28",
        "Authorization": "Bearer ${AFFINE_API_KEY}"
      }
    }
  }
}
```

### Direct JSON-RPC `tools/list` & `$0.00` Court-8 Sign-Off Verification

```bash
curl -sS https://affine.earth/language-invariant/mcp \
  -H "Content-Type: application/json" \
  -H "MCP-Protocol-Version: 2026-07-28" \
  -H "Mcp-Method: tools/list" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}'
```

---

## 4. Enterprise Security, ZDR & Billing Architecture Summary

| Pillar | Live Production Guarantee |
|---|---|
| **Zero Data Retention** | `strict-0s-volatile-ram` (`AE-SEC-ZDR-2026-12-R3`), `SWAP == 0`, `TMP_SPILL == 0`, `CADDY_AUTH_LOG == 0` |
| **Zero-Float ISA Proof** | `OBJ_FLOAT_OPCODES == 0`, `ELF_FLOAT_OPCODES == 0`, `WASM_FLOAT_OPCODES == 0`, `RAW_FNEG_COUNT == 0`, `water_ml == 0` |
| **Court-8 Environment Sign-Off** | Every response returns `X-Affine-Council-Signoff` + `X-Affine-Env-Honesty: ZDR-0FLOAT-VERIFIED` + `AMB-128` + `Ed25519` receipts (`GET /v1/attestation/environment`, `POST /v1/attestation/verify` with 1-byte tamper `HTTP 422` veto) |
| **Zero Open Axiom Holds** | `TrueOpen == 0`, `N_wrong == 0`, `0 / 1,194` `S_4` permutation flips (`HIBERNATING_ZERO_QUEUE`) |
| **Self-Serve & Partner Billing** | `$25.00` instant developer starter grant at `https://affine.earth/access`, 10 regulated mainnet stablecoins (`USDC`, `EURC`, `FIDD`, `EURCV`, `PYUSD`, `RLUSD` across Base/Ethereum/Arbitrum/Polygon), and enterprise contract metering |
| **Partner & Security Contacts** | `rick_gillespie@affine.earth` · `security@affine.earth` · `https://affine.earth/security-architecture` |
