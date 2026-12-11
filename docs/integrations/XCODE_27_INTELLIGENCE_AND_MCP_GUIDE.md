# Xcode 27 Intelligence Provider, `.xcode-skills/` & `xcrun mcpbridge` Guide

**Runtime:** 100% Pure Swift 6.4 (`0` IEEE-754 Float Opcodes · `strict-0s-volatile-ram` ZDR · `138` Remote MCP `2026-07-28` Tools)

Affine.Earth runs end-to-end in pure Swift 6.4 (dedicated US and EU regional bare-metal ARM64 endpoints + `< 32 KiB` Embedded Swift `Wasm32` browser modules) and integrates natively with **Xcode 27 Intelligence**, folder-based **Xcode 27 Agent Skills** (`.xcode-skills/`), **Agent Client Protocol (ACP)**, and **`xcrun mcpbridge`**.

---

## 1. Quickstart: Verify Live Wire Parity (`HTTP 200` / `402` / `422`)

```bash
# 1. Discover all 5 canonical models via Xcode's default x-api-key header (or Authorization: Bearer)
curl -sS https://us.affine.earth/v1/models -H "x-api-key: $AFFINE_API_KEY"

# 2. Stream verified zero-float reasoning with usage telemetry (unkeyed $0.00 sandbox model)
curl -sS -i -N https://us.affine.earth/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "affine/vqbit-m8-s4:free",
    "stream": true,
    "stream_options": { "include_usage": true },
    "messages": [{ "role": "user", "content": "Compute 17 * 19 and prove the exact integer product." }]
  }'

# 3. Verify live cryptographic environment attestation (1-byte tamper rejected with HTTP 422)
curl -sS https://us.affine.earth/v1/attestation/environment
```

Every inference and MCP response stamps `X-Affine-ZDR: strict-0s-volatile-ram`, `X-Affine-Council-Signoff`, `X-Affine-Env-Honesty: ZDR-0FLOAT-VERIFIED`, and `X-Affine-Guild-Game: <domain_guild_slug>:<acceptability_permille>`.

---

## 2. Add Affine.Earth in Xcode 27 Settings (30 Seconds)

1. Claim `$25.00` in zero-PII starter credits at `https://affine.earth/access` (no email, no credit card, no cookies — or use `affine/vqbit-m8-s4:free` unkeyed at `$0.00`).
2. Open **Xcode 27 → Settings → Intelligence → Add a Model Provider… → Internet Hosted**.
3. Configure:
   - **URL:** `https://us.affine.earth` *(EU GDPR residency: `https://eu.affine.earth` · Global: `https://affine.earth`)*
   - **API Key Header:** `x-api-key` *(Xcode 27 default)* or `Authorization: Bearer <key>` — both headers are accepted identically across every `/v1/*` endpoint.
   - **API Key:** Your `aff_live_...` key.
4. Click **Add** — Xcode probes `GET /v1/models` and populates all 5 canonical zero-float models (`pro`, `av`, `s4`, `s4:free`, `decide`).

---

## 3. Install the Official `.xcode-skills/` Bundle

```bash
curl -sSL https://affine.earth/xcode-skills-affine-zero-float-swift64.zip -o /tmp/affine-skill.zip
unzip -o /tmp/affine-skill.zip -d .
```

Bundle contents:
- `.xcode-skills/affine-zero-float-swift64/SKILL.md`
- `.xcode-skills/affine-zero-float-swift64/references/zero-float-swift64-invariants.md`
- `.xcode-skills/affine-zero-float-swift64/references/xcode27-provider-and-mcpbridge.md`

---

## 4. Pair `xcrun mcpbridge` With Affine.Earth's 138-Tool MCP Server

Enable **Xcode → Settings → Intelligence → Allow External Agents to Use Xcode Tools → While Xcode is Open**, then pair local `xcrun mcpbridge` with Affine.Earth's stateless `MCP-Protocol-Version: 2026-07-28` server (`138` tools, including `18` permanent `$0.00` public-good security & attestation tools):

```json
{
  "mcpServers": {
    "xcode-local": {
      "command": "xcrun",
      "args": ["mcpbridge"]
    },
    "affine-earth": {
      "type": "http",
      "url": "https://affine.earth/language-invariant/mcp",
      "headers": {
        "MCP-Protocol-Version": "2026-07-28",
        "x-api-key": "${AFFINE_API_KEY}"
      }
    }
  }
}
```

---

## 5. Apple Private Cloud Compute (PCC) Architectural Alignment

| Architectural Principle | Apple PCC Standard | Affine.Earth Shipped Runtime (Dedicated US & EU Bare-Metal ARM64) |
|---|---|---|
| **Volatile-Only Execution** | Stateless RAM-only processing; no persistent prompt storage | `strict-0s-volatile-ram` ZDR: zero disk swap, zero temporary disk spills, zero prompt/auth logging |
| **Pure Swift Language Stack** | Swift 6 on Apple Silicon / ARM64 | 100% pure Swift 6.4 (`aarch64` Linux + `< 32 KiB` Embedded Swift `Wasm32`), zero Python, zero JS runtime |
| **Deterministic Verification** | Cryptographically verifiable attestation | `0` IEEE-754 float opcodes, `N_wrong = 0` (`27,713/28,804`), `0/1,194` option-order flips, live Ed25519 receipts |
| **Spatial & visionOS Pipeline** | OpenUSD / RealityKit exact geometry | Native OpenUSD `v26.11.1` & `1280x720` deterministic PBR synthesis (`affine/vqbit-m8-av`) |
