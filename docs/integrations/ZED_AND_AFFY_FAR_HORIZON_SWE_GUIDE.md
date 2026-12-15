# Zed IDE, Affy Studio & AffyiOS Far-Horizon SWE Integration Guide

**Document ID:** `AE-DOC-ZED-AFFY-SWE-2026-12-R1`  
**Audience:** Software Engineers, Systems Architects & Platform Teams  
**Wire Standards:** OpenAI `/v1/chat/completions`, OpenAI `/v1/responses`, Anthropic `/v1/messages`, Zero-Token `/v1/decisions`, Stateless Remote MCP `2026-07-28` (`150` Tools; `22` `$0.00` Public-Good)  
**Copyright & License:** © 2026 Affine.Earth LLC (Norwich, CT) · Affy™ & Affine.Earth™ · `https://affine.earth/LICENSE.txt`  
**Privacy & Binary Invariants:** `strict-0s-volatile-ram` Zero Data Retention (ZDR), Zero Floating-Point Opcodes (`OBJ_FLOAT_OPCODES == 0`), Regional Bare-Metal US & EU Endpoints

---

## 1. Why Deterministic Far-Horizon SWE Matters in Zed

Probabilistic coding assistants degrade across 50 to 200+ file-editing steps because floating-point attention drifts across extended context windows and single-persona loops validate their own regressions.

Affine.Earth executes long-horizon engineering over exact fixed-width integers (`Int64`, `Int128`, `UInt128`) and rational algebra with zero floating-point instructions across native Linux `aarch64`, macOS `arm64`, `arm64-apple-ios`, and `< 32 KiB` Embedded WebAssembly:

1. **Flagship Professional Default (`affine/vqbit-m8-pro`):** Pin `affine/vqbit-m8-pro` as Zed's default agent model (`96.27%` Core verified accuracy, `N_wrong == 0`, `0/24` option-order flips), with instant switching across all 6 production surfaces (`vqbit-m8-pro`, `affy-m8-studio`, `vqbit-m8-s4`, `vqbit-m8-av`, `vqbit-m8-decide`, and `$0.00` `vqbit-m8-s4:free`).
2. **8-Seat Coordinated Roundtable Deliberation:** Long-horizon refactors convene an 8-principal practitioner roundtable (`Architect`, `Workflow Orchestrator`, `OpenUSD & Study 51 Lead`, `Systems Architect`, `Spatial Engineer`, `Wasm32 UI Lead`, `Runtime & Security Lead`, `Verification Marshal`) interlocked with full cryptographic sign-off before advancing a checkpointed Milestone DAG.
3. **150 Stateless Remote MCP `2026-07-28` Tools:** Connect `https://affine.earth/language-invariant/mcp` directly inside Zed to plan and verify checkpointed far-horizon DAGs (`affine_swe_far_horizon_dag_plan_and_verify`), run deterministic multi-expert patch reviews (`affine_swe_moe_council_code_review_and_audit`), synthesize watertight `OpenUSD v26.11.1` stages (`affy_synthesize_openusd_spatial_stage`), render zero-drift integer-clock QuickTime `.mov` + 15-viseme `UsdSkel` moves (`affy_av_render_synced_mov_and_openusd_moves`), project zero-GPS Embedded Swift `Wasm32` Robotic VIO `UsdPhysics` Digital Twins (`affy_twin_wasm_vio_localize_and_project_usd`), bind 25-language morphological world rules (`affy_bind_study51_multilingual_world_rules`), and run `$0.00` public-good safety audits (`affy_audit_world_scene_or_code_safety`, `civic_shield_ios_callkit_and_voicemail_sieve`, `affy_voice_evaluate_turn_and_guardrail`, `affy_twin_verify_human_drone_fsd_cohabitation`).

---

## 2. 60-Second Zed Setup (`~/.config/zed/settings.json`)

Store your Affine.Earth API key exclusively in your OS Keychain or the `AFFINE_EARTH_API_KEY` environment variable—never commit raw credentials into JSON files.

```json
{
  "agent": {
    "default_model": {
      "provider": "affine_earth",
      "model": "affine/vqbit-m8-pro"
    }
  },
  "language_models": {
    "openai_compatible": {
      "affine_earth": {
        "api_url": "https://affine.earth/v1",
        "available_models": [
          { "name": "affine/vqbit-m8-pro", "display_name": "Affine Pro · Far-Horizon SWE", "max_tokens": 131072 },
          { "name": "affine/affy-m8-studio", "display_name": "Affy · Studio, OpenUSD & Study 51", "max_tokens": 131072 },
          { "name": "affine/vqbit-m8-s4", "display_name": "Affine S4 · 150-Tool MCP", "max_tokens": 131072 },
          { "name": "affine/vqbit-m8-av", "display_name": "Affine AV · PBR Cinema & OpenUSD", "max_tokens": 131072 },
          { "name": "affine/vqbit-m8-decide", "display_name": "Affine Decide · 0-Token Safety Gate", "max_tokens": 65536 },
          { "name": "affine/vqbit-m8-s4:free", "display_name": "Affine Free · $0.00 Public Good", "max_tokens": 65536 }
        ]
      }
    }
  },
  "context_servers": {
    "affine-earth-cloud-mcp": {
      "url": "https://affine.earth/language-invariant/mcp",
      "headers": {
        "MCP-Protocol-Version": "2026-07-28"
      }
    }
  }
}
```

### Live Verification Probes

Verify your connection and zero-PII budget telemetry from any terminal:

```bash
# 1. Verify OpenAI-compatible model catalog
curl -sS https://affine.earth/v1/models | jq '.data[].id'

# 2. Run a $0.00 public-good Affy 4-gate safety & OpenUSD audit
curl -sS -X POST https://affine.earth/v1/affy/audit-artifact \
  -H 'Content-Type: application/json' \
  -d '{"artifact":"#usda 1.4\n","artifact_kind":"usda","min_clearance_mm":250}' | jq '.affy_audit_receipt.verdict'

# 3. Inspect authenticated all-6-model usage & configurable daily/monthly spend caps
curl -sS https://affine.earth/v1/billing/budget-and-usage \
  -H "Authorization: Bearer ${AFFINE_EARTH_API_KEY}" | jq '{tier: .account_tier, balance_micro_usd, models: .usage.tracked_models_count}'
```

---

## 3. Affy Studio (`/affy`), Real-Time Zero-Float Voice & Native iPhone (`AffyiOS`)

- **Interactive Web Studio (`https://affine.earth/` & `https://affine.earth/affy`):** Switch across all 6 production models directly in the composer toolbar, inspect live 8-seat roundtables and downloadable `OpenUSD v26.11.1` (`USDA 1.4`) `UsdSkel` 15-viseme stages + `705,600,000 Hz` (`0x2A0E9A00`) zero-drift QuickTime `.mov` deliverables (`GET /v1/affy/av/synced-preview.mov`, `GET /v1/affy/av/synced-preview.usda`), and fund prepaid API credits inside the `Wallet & Budget` drawer across 11 regulated stablecoins (`Base`, `Ink` chain `57073`, `Arbitrum`, `Polygon`, `Ethereum`).
- **Real-Time Zero-Float Conversational Voice (`POST /v1/affy/voice/stream` & `X-Affine-Voice-Mode: realtime-clause`):** Full-duplex 8-seat spoken collaboration anchored to `705,600,000 Hz` Flicks (`8/16/24/44.1/48 kHz` zero-remainder integer strides negotiated via `X-Affine-Audio-Rate-Hz`), dedicated `< 2 KiB` client Wasm32 DSP (`/affy_voice_dsp.wasm`, `0` float opcodes), `< 40 ms` epoch-fenced barge-in with 64-sample integer de-click fade-out, deontic negation-trap verification (`0/24` option-order flips), and `strict-0s-volatile-ram` ZDR (`0` recordings or voiceprints retained). External WebRTC/SIP voice agents can point their OpenAI-compatible `/v1` brain straight at `https://us.affine.earth/v1` or `https://eu.affine.earth/v1` with `X-Affine-Voice-Mode: realtime-clause` for low-latency clause-flushed speech replies.
- **Native iPhone Companion (`AffyiOS`):** Built atop a zero-float `arm64-apple-ios` core library (`IOS_CORE_FLOAT_OPCODES == 0`) with Secure Enclave Keychain credential storage, hands-free full-duplex hardware-AEC voice mode + Action Button shortcut, offline cryptographic receipt verification, remote SWE Milestone DAG supervision, and 3 native Civic Shield spam-defense extensions (`CallKit` strictly ascending `Int64` E.164 directory synced from `GET /v1/civic-shield/ios-callkit-feed`, zero-PII `IdentityLookup` Keyword PIR at `POST /v1/civic-shield/pir-lookup`, and on-device `AppIntents` Live Voicemail + `ILMessageFilter` SMS phishing screening).
- **Cryptographic Environment Attestation:** Independently verify live zero-float binaries, zero swap/disk spill, and Ed25519 + Post-Quantum commitments at `https://affine.earth/v1/attestation/environment`.
