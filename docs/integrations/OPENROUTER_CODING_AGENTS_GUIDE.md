# Using Affine.Earth With OpenRouter & Coding Agents (`Zed`, `Claude Code`, `Kilo / Cline`, `Ori CLI`)

Affine.Earth operates a first-party, zero-float deterministic reasoning, software engineering, and verification substrate (`OBJ/ELF/WASM FLOAT_OPCODES == 0`) behind strict Zero Data Retention (`strict-0s-volatile-ram`) across dedicated US (`https://us.affine.earth/v1`) and EU GDPR (`https://eu.affine.earth/v1`) endpoints as well as OpenRouter (`https://openrouter.ai/api/v1`).

## Canonical Models

| Model Slug | Purpose | Zero-Float & ZDR | Prompt Prefix Caching |
| --- | --- | --- | --- |
| `affine/vqbit-m8-s4:free` | `$0.00` unkeyed / free-tier deterministic reasoning, exact math, & tool calls | Strict `0s` volatile RAM | Rolling 64-token volatile-RAM prefix cache |
| `affine/vqbit-m8-pro` | 8-Seat SWE, far-horizon engineering, formal proof & structured tool-call execution | Strict `0s` volatile RAM | Rolling 64-token volatile-RAM prefix cache |
| `affine/vqbit-m8-decide` | Zero-output-token deterministic classification (`/v1/decisions`) | Strict `0s` volatile RAM | N/A |

## OpenRouter Canonical Attribution Headers

To ensure your agent sessions report cleanly on OpenRouter `Programming` and `Tool Calls` leaderboards:

- `HTTP-Referer: https://affine.earth`
- `X-Title: Affine.Earth`
- `X-OpenRouter-Title: Affine.Earth`
- `X-OpenRouter-Categories: cli-agent,programming-app`

## Ready-to-Use Configuration Kits

- **Zed Editor:** [`configs/openrouter/zed-settings.json`](../../configs/openrouter/zed-settings.json)
- **Claude Code (Anthropic Messages Bridge):** [`configs/openrouter/claude-code.env.example`](../../configs/openrouter/claude-code.env.example)
- **Kilo / Cline:** [`configs/openrouter/kilo-cline.json`](../../configs/openrouter/kilo-cline.json)
- **Ori CLI:** [`configs/openrouter/ori-config.toml`](../../configs/openrouter/ori-config.toml)
- **Interactive 1-Click Installer & Token Wallet:** <https://affine.earth/install> and <https://affine.earth/access>

## Wire Verification (`curl`)

```bash
# Discover models, ZDR metadata, regional endpoints, and cache pricing
curl -sS https://affine.earth/v1/models

# Run an immediate $0.00 verification call with streaming usage + cached_tokens reporting
curl -sS https://affine.earth/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "HTTP-Referer: https://affine.earth" \
  -H "X-Title: Affine.Earth" \
  -H "X-OpenRouter-Title: Affine.Earth" \
  -H "X-OpenRouter-Categories: cli-agent,programming-app" \
  -d '{
    "model": "affine/vqbit-m8-s4:free",
    "stream": true,
    "stream_options": { "include_usage": true },
    "messages": [{ "role": "user", "content": "Compute the exact rational value of 7/12 + 5/18." }]
  }'
```
