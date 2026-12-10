# Xcode 27 Custom Model Provider & `xcrun mcpbridge` Integration

Connect Xcode 27's native Coding Assistant and `xcrun mcpbridge` to Affine.Earth in under 30 seconds — with zero telemetry tracking, zero prompt retention (`strict-0s-volatile-ram` ZDR), and `$25.00` in free starter credits.

## 1. 30-Second Xcode 27 Model Provider Setup

1. **Claim a Free `$25.00` Starter API Key (Optional — `s4:free` Works Unkeyed):**
   - Open `https://affine.earth/access` (or click **Claim $25 Free** in the top-right Liquid Glass capsule on `https://affine.earth`).
   - Click **Create API Key & Claim $25.00 Free Credits** (zero email, zero credit card, zero cookies; instant `< 450 ms` browser proof-of-work).
   - Copy your `aff_live_...` key.
2. **Add Affine.Earth in Xcode 27:**
   - Open **Xcode → Settings → Intelligence → Add a Model Provider…**
   - **Provider Type:** OpenAI-Compatible / Internet Hosted
   - **URL:** `https://affine.earth` (or regional residency: `https://us.affine.earth` for US / `https://eu.affine.earth` for EU GDPR)
   - **API Key Header:** `x-api-key` (Xcode default) **or** `Authorization: Bearer <key>` — Affine.Earth accepts both interchangeably across `/v1/models`, `/v1/chat/completions`, `/v1/responses`, `/v1/messages`, and `/v1/decisions`.
   - **API Key:** Paste your `aff_live_...` key (or leave blank when invoking `affine/vqbit-m8-s4:free`).
3. **Verify Live Model Discovery:**
   - Xcode automatically probes `GET https://affine.earth/v1/models` and lists all 5 canonical models:
     - `affine/vqbit-m8-pro` (`96.21%` Core, `N_wrong = 0`)
     - `affine/vqbit-m8-s4` (`99.25%` BFCL tool calling, `136` MCP tools)
     - `affine/vqbit-m8-av` (`1280x720` zero-float PBR & OpenUSD `v26.11.1` for RealityKit/visionOS)
     - `affine/vqbit-m8-decide` (`0`-token, `0`-flip $S_4$ decisions)
     - `affine/vqbit-m8-s4:free` (`$0.00` unkeyed public-good reasoning & Civic Shield)

## 2. Install This Skill in Your Xcode 27 Project

```bash
curl -sSL https://affine.earth/xcode-skills-affine-zero-float-swift64.zip -o /tmp/affine-skill.zip
unzip -o /tmp/affine-skill.zip -d .
```

Xcode 27 automatically discovers `.xcode-skills/affine-zero-float-swift64/SKILL.md` and loads its `references/` on demand.

## 3. Pair `xcrun mcpbridge` With Affine.Earth's 136-Tool MCP Server

1. In Xcode 27, open **Xcode → Settings → Intelligence** and enable **Allow External Agents to Use Xcode Tools → While Xcode is Open**.
2. Pair Apple's local `xcrun mcpbridge` (`XcodeRead`, `XcodeListTargets`, SwiftUI Previews) with Affine.Earth's stateless remote MCP `2026-07-28` endpoint in your MCP/ACP client config:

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

Every MCP tool response returns both `structuredContent` and `content` fields alongside a deterministic `AMB-128` receipt seal and `X-Zero-Float-Opcodes: 0`.
