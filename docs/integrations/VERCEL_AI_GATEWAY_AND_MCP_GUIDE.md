# Vercel AI Gateway & Marketplace Remote MCP Integration Guide

**Runtime:** Pure Swift 6.4 (`0` Float Opcodes · Dedicated US & EU Regional Bare-Metal Endpoints · `138` Stateless MCP Tools (`18` `$0.00` Public-Good) · `strict-0s-volatile-ram` Zero Data Retention)

Affine.Earth operates a sovereign, pure Swift 6.4 deterministic verification, reasoning, media, and zero-flip decision platform across dedicated US and EU regional bare-metal endpoints (`us.affine.earth`, `eu.affine.earth`) for low-latency, GDPR-compliant routing. Because every `/v1/*` route implements **18/18 OpenAI wire parity**, returns live **Ed25519 cryptographic attestation headers**, and exposes a **stateless Streamable HTTP MCP `2026-07-28`** server with zero third-party middleware, Vercel teams integrate Affine.Earth via pure HTTPS REST and standard web `fetch()` with zero extra wrapper libraries.

---

## 1. Configure Affine.Earth in Vercel AI Gateway (Custom OpenAI-Compatible Provider)

1. Claim `$25.00` in instant zero-PII starter credits at `https://affine.earth/access` (no email, no credit card, no cookies — or verify immediately unauthenticated on `affine/vqbit-m8-s4:free` at `$0.00`).
2. In your **Vercel Dashboard → AI Gateway → Providers → Add Custom OpenAI-Compatible Provider**, configure:
   - **Global Base URL:** `https://affine.earth/v1`
   - **US Residency Pinning:** `https://us.affine.earth/v1` *(Dedicated US bare-metal routing)*
   - **EU GDPR Residency Pinning:** `https://eu.affine.earth/v1` *(Dedicated EU bare-metal GDPR routing)*
   - **Authentication Header:** `Authorization: Bearer $AFFINE_API_KEY` *(or `x-api-key: $AFFINE_API_KEY` — 100% parity across all `/v1/*` routes)*
   - **Zero Data Retention Policy:** `X-Affine-ZDR: strict-0s-volatile-ram`

### Canonical Catalog Model Slugs (`GET /v1/models`)

| Model Slug | Primary Capability | Certified Guarantees |
|---|---|---|
| `affine/vqbit-m8-pro` | Deep symbolic reasoning, CAS, engineering, code & proof synthesis | `27,713 / 28,804` (`96.21%`) Unique Core closure, `0` wrong answers, `8x` `100.00%` crowns |
| `affine/vqbit-m8-av` | Deterministic `1280x720` PBR media & OpenUSD `v26.11.1` spatial twins | Exact integer timecode intervals, `18/18` continuity checks, `0` float opcodes |
| `affine/vqbit-m8-s4` | Deterministic structured tool-calling (`99.25%` BFCL v4) & `138`-tool MCP orchestration | Multi-domain exact algebraic verification with fail-closed abstention |
| `affine/vqbit-m8-decide` | System One safety, compliance & binary/multi-choice adjudication | `95.38%` Decisions, `0 / 1,194` option-order permutation flips, `0` output tokens |
| `affine/vqbit-m8-s4:free` | Permanent `$0.00` unkeyed public-good reasoning & security screening | `18` `$0.00` public-good security & attestation tools (incl. real-time SIP/RTP voice-scam screening) |

---

## 2. Zero-Dependency HTTPS / Standard Web `fetch()` Verification

### A. Shell Wire Probe (`curl`)

```bash
# 1. Verify all 5 canonical models (works unkeyed or with Bearer / x-api-key)
curl -sS https://affine.earth/v1/models

# 2. Verify live cryptographic binary/Wasm/ZDR environment attestation ($0.00 unkeyed)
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

# 4. Run a zero-token, zero-flip safety adjudication (/v1/decisions)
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
    },
  });
}
```

---

## 3. Connect Vercel Marketplace & Agents to the `138`-Tool Remote MCP Server

Affine.Earth ships a stateless Streamable HTTP MCP server implementing `MCP-Protocol-Version: 2026-07-28` (`138` tools total, `18` permanent `$0.00` public-good security and cryptographic attestation tools), hardened with `Mcp-Method` / `Mcp-Name` header synchronization and dual `structuredContent` + `content` responses:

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

### Direct JSON-RPC `tools/list` Verification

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
| **Zero Data Retention** | `strict-0s-volatile-ram`: payloads execute strictly in volatile memory with zero disk swap, zero temporary disk spills, and zero request logging |
| **Zero-Float ISA Proof** | Zero floating-point opcodes across Apple Silicon, Linux ARM64, and Embedded Swift Wasm32 (`0` GPU water consumption) |
| **Cryptographic Attestation** | Every response returns `X-Affine-Council-Signoff` + `X-Affine-Env-Honesty: ZDR-0FLOAT-VERIFIED` + `X-Affine-Guild-Game` + `Ed25519` receipts (`GET /v1/attestation/environment`, `POST /v1/attestation/verify` with 1-byte tamper `HTTP 422` rejection) |
| **Fail-Closed Determinism** | `0` hallucinated wrong answers across `28,804` benchmark tasks and `0 / 1,194` option-order permutation flips |
| **Self-Serve & Partner Billing** | `$25.00` instant developer starter grant at `https://affine.earth/access`, 10 regulated mainnet stablecoins (`USDC`, `EURC`, `FIDD`, `EURCV`, `PYUSD`, `RLUSD` across Base, Ethereum, Arbitrum & Polygon), and enterprise contract metering |
| **Partner & Security Contacts** | `rick_gillespie@affine.earth` · `security@affine.earth` · `https://affine.earth/security-architecture` |
