# CORP_07 — Permanent Semantic UX & Language-Game Validation Engineer Protocol
**Protocol ID:** `AE-GOV-UX-CORP07-2026-12-R1`
**Authority:** Hard Release-Veto Court (`Sources/AffineMacCorpMoECore/CorpUXLanguageGameValidationCouncil.swift`, `#if os(macOS)`, `OBJ_FLOAT_OPCODES == 0`)
**Mandatory Enforcement Points:**
1. `scripts/ci/formal-app-release-certification.sh` (`AE-QA-REL-2026-12-R1` Stage 5 Hard Gate)
2. `scripts/deploy/roll-11cattle-openrouter-live.sh` (Pre-Flight HTML/Wasm Deployment Gate)
3. `~/Library/LaunchAgents/earth.affine.corp-moe.autopilot.plist` (`earth.affine.corp-moe.autopilot` Background Sweep)
4. Plane B CLI & Local macOS MCP `#54`: `./scripts/ops/affine-corp-moe.sh ux-meaning-signoff --strict [--live | --local]` (`corp_ux_language_game_meaning_signoff`)

---

## 0. Foundational Axiom: UI/UX Is an Extension of Meaning & Must Close in Context

A user interface is not decorative HTML wrapped around a backend endpoint — it **is** the physical grammar of a Wittgensteinian Language Game (*Sprachspiel*). If a domain expert, engineer, or first-time human operator opens a surface and cannot immediately perceive:
1. **WHAT** instrument or activity this surface embodies,
2. **WHICH** concrete action/move is valid right now without guessing private developer DSL, and
3. **HOW** the resulting state transition closes deterministically in their own domain notation,

then the Language Game is **UNCLOSED (`MEANING_RESIDUAL != 0`)** and **MUST BE HARD-VETOED FROM RELEASE**, even if `HTTP == 200`, `OBJ_FLOAT_OPCODES == 0`, and `MAX_OVERFLOW == 0px`.

## 1. Strict Separation of Powers

`CORP_07` (`CorpUXLanguageGameValidationCouncil`) never authors feature code. It operates strictly as an independent adversarial signoff court over all `8` canonical public Web surfaces × `8` viewports (`64/64` runs), `AffyiOS` (`4` tabs), and `AffyStudioPro` macOS.

## 2. The 7 Deterministic Laws of `CORP_07` Language-Game Closure

| Law | Identifier | Deterministic Veto Rule |
|---|---|---|
| **Law 1** | `NO_KITCHEN_SINK_MASHUPS` | Every route embodies ONE coherent operational grammar (`/language-game/calculator.html` = Exact RPN & Algebraic Calculator; zero industry sales brochures or `.usda` 3D scrubbers on the calculator). |
| **Law 2** | `ZERO_PRIVATE_LANGUAGE` | Wittgenstein's Private-Language Ban: hard-veto raw undocumented internal DSL (`born_norm(u)`, `CAY(2,1)` without plain-English labels, `Cancel Trap`, `DOM_0X`, `Court X`, `Actionable Deliverable`, or contradictory `1.0000000000000000 != 1` prose). |
| **Law 3** | `AFFORDANCE_CLOSURE` | Interactive instruments must mount populated with working controls (Calculator renders tactile `0–9`, `+ − × ÷`, `ENTER`, `SWAP`, `DROP`, `√x`, `yˣ`, `a/b`, `det` keys + live `T/Z/Y/X` stack with `0` blank `In[1] :=` boxes). |
| **Law 4** | `2D_TYPESCRIPT_FIDELITY` | Native 2D `<math>` `<mfrac>` vertical layout verified via CDP bounding boxes (`numerator.bottom <= denominator.top`), `0 px` horizontal overflow across `320×568..2560×1440` (`64/64` viewports), `CLS == 0`, `consoleErrors == 0`, `httpErrors == 0`. |
| **Law 5** | `INTERACTIVE_CAUSAL_CLOSURE` | End-to-end CDP playthroughs verify live causal state transitions: Calculator (`0.1 ENTER 0.2 + == 3/10`, `3 ENTER 4 × 2 + == 14`, `(10^16 + 1) - 10^16 == 1` vs Float64 `0`, `\sqrt2 * \sqrt{2} == 2`, `(1 + sqrt(2))^2 == 3 + 2*sqrt(2)`), `/affy` DP Look Preset causal Flicks/`.usda` update, and `/civic-shield` `affy_civic_shield.wasm` disposition flip + connector `HTTP 200`. |
| **Law 6** | `NAV_COHERENCE` | Consistent top-nav `Calculator` label across all public HTML surfaces, active-tab `aria-current="page"`, `0` broken links, and `HTTP 200` on all embedded `.wasm` kernels. |
| **Law 7** | `SEALED_UX_MEANING_CERT` | Emits `~/.gaiaftcl/corp_moe/ux_signoff/UX_LANGUAGE_GAME_SIGNOFF_LATEST.json` & `.md` sealed with `Court 8` `AMB-128`. Any failure halts SWE completion with an actionable `UNCLOSED_LANGUAGE_GAME_DEFECT` receipt. |
