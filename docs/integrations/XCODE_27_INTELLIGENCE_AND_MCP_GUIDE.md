# Xcode 27 Intelligence Provider, `.xcode-skills/` & `xcrun mcpbridge` Guide

**Document ID:** `AE-INT-XCODE27-2026-12-R1` · **Runtime:** Pure Swift 6.4 (`0` Float Opcodes · `strict-0s-volatile-ram` ZDR)

Affine.Earth is built 100% in Swift 6.4 (Linux `aarch64` bare metal + `< 32 KiB` Embedded Swift `Wasm32` browser modules) and integrates natively with **Xcode 27 Intelligence**, folder-based **Xcode 27 Agent Skills** (`.xcode-skills/`), **Agent Client Protocol (ACP)**, and **`xcrun mcpbridge`**.

---

## 1. Add Affine.Earth as an Xcode 27 Custom Model Provider (30 Seconds)

1. Claim `$25.00` in zero-PII starter credits at `https://affine.earth/access` (no email, no credit card, no cookies — or use `affine/vqbit-m8-s4:free` unkeyed at `$0.00`).
2. Open **Xcode 27 → Settings → Intelligence → Add a Model Provider…**
3. Enter:
   - **URL:** `https://affine.earth` *(US residency: `https://us.affine.earth` · EU GDPR residency: `https://eu.affine.earth`)*
   - **API Key Header:** `x-api-key` *(default in Xcode 27)* or `Authorization: Bearer <key>` — both headers are accepted interchangeably across every `/v1/*` endpoint.
   - **API Key:** Your `aff_live_...` key.
4. Click **Add** — Xcode probes `GET /v1/models` and immediately populates all 5 canonical zero-float models (`pro`, `s4`, `av`, `decide`, `s4:free`), supporting streaming SSE (`stream_options.include_usage`), function/tool-call deltas, and deterministic `AMB-128` execution receipts.

### Direct Wire Verification (`x-api-key` Parity & Streaming SSE)

```bash
# 1. Discover models via Xcode's default x-api-key header
curl -sS https://affine.earth/v1/models -H "x-api-key: $AFFINE_API_KEY"

# 2. Stream verified Swift/math synthesis with usage telemetry
curl -sS -N https://affine.earth/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "x-api-key: $AFFINE_API_KEY" \
  -d '{
    "model": "affine/vqbit-m8-s4:free",
    "stream": true,
    "stream_options": { "include_usage": true },
    "messages": [{ "role": "user", "content": "Compute 17 * 19 and prove the integer product." }]
  }'
```

---

## 2. Install the Official `.xcode-skills/` Bundle

Drop the clean-room `affine-zero-float-swift64` skill directly into your Xcode 27 workspace:

```bash
curl -sSL https://affine.earth/xcode-skills-affine-zero-float-swift64.zip -o /tmp/affine-skill.zip
unzip -o /tmp/affine-skill.zip -d .
```

Bundle contents:
- `.xcode-skills/affine-zero-float-swift64/SKILL.md`
- `.xcode-skills/affine-zero-float-swift64/references/zero-float-swift64-invariants.md`
- `.xcode-skills/affine-zero-float-swift64/references/xcode27-provider-and-mcpbridge.md`

---

## 3. Pair `xcrun mcpbridge` With Affine.Earth's 136-Tool MCP Server

Enable **Xcode → Settings → Intelligence → Allow External Agents to Use Xcode Tools → While Xcode is Open**, then pair local `xcrun mcpbridge` (`XcodeRead`, `XcodeListTargets`, SwiftUI Previews) with Affine.Earth's stateless `MCP-Protocol-Version: 2026-07-28` server (`https://affine.earth/language-invariant/mcp`):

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

## 4. Apple Private Cloud Compute (PCC) Architectural Alignment

| Architectural Principle | Apple PCC Standard | Affine.Earth Shipped Runtime (`11/11` Bare-Metal ARM64) |
|---|---|---|
| **Volatile-Only Execution** | Stateless RAM-only processing; no persistent prompt storage | `strict-0s-volatile-ram` ZDR (`swapoff -a`, `SWAP == 0`, `TMP_SPILL == 0`, `CADDY_AUTH_LOG == 0`) |
| **Pure Swift Language Stack** | Swift 6 on Apple Silicon / ARM64 | 100% pure Swift 6.4 (`aarch64` Linux + `< 32 KiB` Embedded Swift `Wasm32`), `0` Python, `0` Node |
| **Deterministic Verification** | Verifiable cryptographic attestation | `0` float opcodes (`OBJ`/`ELF`/`WASM == 0`), `N_wrong = 0` (`27,713/28,804`), `0/1,194` $S_4$ flips, `AMB-128` + `Ed25519` seals |
| **Spatial & visionOS Pipeline** | OpenUSD / RealityKit exact geometry | Native OpenUSD `v26.11.1` & `1280x720` zero-float PBR (`affine/vqbit-m8-av`) |
