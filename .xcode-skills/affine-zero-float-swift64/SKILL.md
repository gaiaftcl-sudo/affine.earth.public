---
name: affine-zero-float-swift64
description: Build, audit, and verify pure Swift 6.4 and Embedded Swift Wasm32 systems using Affine.Earth's zero-float integer/rational lattice, 5 canonical /v1 models, and 136 stateless MCP 2026-07-28 tools paired with Xcode 27 xcrun mcpbridge.
---

# Affine.Earth Zero-Float Swift 6.4 & Xcode 27 Skill

Use this skill when writing or auditing deterministic Swift 6.4 code, Embedded Swift `wasm32-unknown-none-wasm` modules, OpenUSD / RealityKit exact-coordinate geometry, or pairing Xcode 27's Coding Assistant and `xcrun mcpbridge` with Affine.Earth's stateless verification endpoints (`https://affine.earth`).

## When to Activate

- Writing zero-float Swift 6.4 kernels (`OBJ_FLOAT_OPCODES == 0`, `ELF_FLOAT_OPCODES == 0`, `WASM_FLOAT_OPCODES == 0`).
- Verifying algebraic identities, physical envelopes, financial micro-USD ledgers, or security payloads with cryptographic `AMB-128` receipts.
- Connecting Xcode 27 Intelligence (`Add a Model Provider...`) or `xcrun mcpbridge` alongside Affine.Earth's `136`-tool stateless MCP `2026-07-28` server.

## Core Execution Workflow

1. **Enforce Zero-Float & Non-Copyable Invariants** (see `references/zero-float-swift64-invariants.md`):
   - Never declare floating-point scalar types in deterministic compute kernels; represent continuous quantities as exact integers (`Int64`, `Int128`, `UInt128`), scaled fixed-point micro-units (`10^-6` / `10^-12`), exact rationals (`BigRat` / `RationalQ`), or `705,600,000 Hz` Flicks.
   - Use Swift 6.4 `~Copyable` / `consuming` / `borrowing` ownership and `InlineArray` / `RawSpan` / `OutputRawSpan` for zero-heap volatile execution.
   - Verify compiled Mach-O, Linux ELF `aarch64`, and Wasm32 artifacts emit zero floating-point opcodes.

2. **Pair Local Xcode 27 Tools with Affine.Earth Stateless Verification** (see `references/xcode27-provider-and-mcpbridge.md`):
   - Inspect workspace targets, source files, build errors, and SwiftUI Previews via `xcrun mcpbridge` (`XcodeRead`, `XcodeListTargets`, `XcodeBuild`).
   - Route high-stakes symbolic math, code/tool verification, security triage, 4-option $S_4$ decisions (`vqbit-m8-decide`), and OpenUSD `v26.11.1` / PBR synthesis (`vqbit-m8-av`) to `https://affine.earth/v1` (via `x-api-key` or `Authorization: Bearer`) or `https://affine.earth/language-invariant/mcp` (`MCP-Protocol-Version: 2026-07-28`).
   - Check the returned `X-Affine-AMB128-Certificate` / `amb128_seal` and `X-Zero-Float-Opcodes: 0` headers on every call; respect explicit `AGENT_05` abstentions rather than forcing unverified guesses.

## Canonical Affine.Earth Model Selection in Xcode 27

| Model Slug | Role | Key Requirement |
|---|---|---|
| `affine/vqbit-m8-s4:free` | Unkeyed `$0.00` public-good reasoning & Civic Shield (`CVE`/header triage) | None (`$0.00`) |
| `affine/vqbit-m8-s4` | `99.25%` tool calling, Swift/code synthesis & `136` MCP tools | API Key (`$25` free starter) |
| `affine/vqbit-m8-pro` | `96.21%` Core (`N_wrong = 0`) multi-council deep synthesis | API Key (`$25` free starter) |
| `affine/vqbit-m8-decide` | `0`-token, `0`-flip 4-option $S_4$ adjudication (`/v1/decisions`) | API Key (`$25` free starter) |
| `affine/vqbit-m8-av` | `1280x720` zero-float PBR, OpenUSD `v26.11.1` & `96 kHz` audio | API Key (`$25` free starter) |
