# Affine Civic Shield — Integration Guide (Wazuh, Suricata/Zeek, Amazon Security Lake `OCSF v1.9.0`, & MCP Agent Guardrails)

**Required Notice:** `Copyright AFFINE EARTH LLC (https://affine.earth)`
**Non-Commercial License:** `PolyForm Noncommercial License 1.0.0` (`\$0.00` free for personal, academic, nonprofit, public health, and government CERTs)
**Commercial License:** Direct self-serve activation at `https://affine.earth/access` (`Affine-Commercial-Sovereign-1.0`)
**Privacy & Retention:** `strict-0s-volatile-ram` Zero Data Retention (`0` telemetry beacons, `0` stored raw logs, `0` floating-point opcodes).

---

## 1. Zero-Float `OCSF v1.9.0` Disposition API (`POST /v1/civic-shield/dispositions`)

Send single or batched (`1..256`) Linux Foundation **Open Cybersecurity Schema Framework (`OCSF v1.9.0`)** JSON alerts to receive bit-exact deterministic dispositions (`BENIGN_CLOSE`, `CONTAIN_IMMEDIATE`, `QUARANTINE_ARTIFACT`, `ESCALATE_HUMAN_TIER3`, `ABSTAIN_ADVERSARIAL_PAYLOAD`) with `0.00%` epoch-to-epoch drift:

```bash
curl -sS -X POST https://affine.earth/v1/civic-shield/dispositions \
  -H "Content-Type: application/json" \
  -d '{
    "uid": "alert-2026-142748",
    "class_uid": 1001,
    "process": {
      "cmd_line": "w3wp.exe -> powershell.exe CVE-2026-142748 BYOVD tamper_service"
    }
  }'
```

For commercial production use (`commercial_production_authorized: true`), include your direct commercial bearer token from `https://affine.earth/access`:

```bash
curl -sS -X POST https://affine.earth/v1/civic-shield/dispositions \
  -H "Authorization: Bearer ${AFFINE_COMMERCIAL_API_KEY}" \
  -H "Content-Type: application/json" \
  -d @ocsf_batch.json
```

Regional Zero-Data-Retention endpoints:
- **EU Sovereign (`FI` / `DE`):** `https://eu.affine.earth/v1/civic-shield/dispositions`
- **US Sovereign (`US`):** `https://us.affine.earth/v1/civic-shield/dispositions`

---

## 2. Offline `< 32 KiB` Wasm32 Edge Sieve (`affy_civic_shield.wasm`)

Run indirect prompt-injection blocking, spoofed-exchange homograph checks, $S_4$ periodic C2 beacon cadence detection, and `OCSF v1.9.0` pre-sieving locally with zero cloud dependency:

```bash
curl -fsSL https://affine.earth/affy_civic_shield.wasm -o affy_civic_shield.wasm
wasmtime --invoke affy_civic_shield_self_test affy_civic_shield.wasm
# Returns 1 (PASS, 0 IEEE-754 float opcodes)
```

---

## 3. Drop-In Zero-Dependency POSIX Wazuh & Suricata Connectors (Pure `/bin/sh`, Zero External Runtimes, `0` Floats)

Download both signed POSIX `/bin/sh` scripts and the `9,661 B` `affy_civic_shield.wasm` edge pre-sieve directly from `https://affine.earth`:

```sh
curl -fsSL https://affine.earth/affy_civic_shield.wasm \
  -o /var/ossec/integrations/affy_civic_shield.wasm
curl -fsSL https://affine.earth/connectors/custom-affine-civic-shield.sh \
  -o /var/ossec/integrations/custom-affine-civic-shield
curl -fsSL https://affine.earth/connectors/affine-active-response-isolate.sh \
  -o /var/ossec/active-response/bin/affine-active-response-isolate
chmod 750 /var/ossec/integrations/custom-affine-civic-shield /var/ossec/active-response/bin/affine-active-response-isolate
chmod 640 /var/ossec/integrations/affy_civic_shield.wasm
```

1. **Wazuh Manager (`/var/ossec/etc/ossec.conf`):** Add `<integration><name>custom-affine-civic-shield</name><hook_url>https://affine.earth/v1/civic-shield/dispositions</hook_url><level>5</level><alert_format>json</alert_format></integration>`. Leave `<api_key>` empty for `\$0.00` `PolyForm-Noncommercial-1.0.0`, or supply your direct key from `https://affine.earth/access` for `Affine-Commercial-Sovereign-1.0`.
2. **Active-Response Hard Safety Guard (`affine-active-response-isolate`):** Enforces strict `^seal:[0-9a-f]{32}$` receipt verification, requires `disposition == "CONTAIN_IMMEDIATE"` AND `isolate_host == true`, validates literal IPv4/IPv6 syntax against shell injection, and **hard-refuses** any firewall mutation when `disposition == "ABSTAIN_ADVERSARIAL_PAYLOAD"` (zero indirect log-injection self-lockouts).
3. **Standalone Suricata `eve.json` Pipe:**
   ```sh
   tail -Fn0 /var/log/suricata/eve.json \
     | jq -c --unbuffered 'select(.event_type == "alert")' \
     | AFFINE_WAZUH_QUEUE_OUT=/var/log/suricata/affine-civic-dispositions.jsonl \
       /var/ossec/integrations/custom-affine-civic-shield --suricata-stdin
   ```
4. **Amazon Security Lake (`OCSF v1.9.0`):** Batch up to 256 Security Lake JSON records under `{"events": [...]}` to verify zero-drift disposition parity and receive tamper-evident `AMB-128` receipts for underwriting and compliance audits.

---

## 4. MCP `2026-07-28` Autonomous Agent Guardrails

Connect any MCP client (`Claude Code`, `Codex`, `Zed`, `OpenCode`) directly to `https://affine.earth/language-invariant/mcp` (`MCP-Protocol-Version: 2026-07-28`):

- **`civic_shield_evaluate_ocsf_and_injection_gate`**: Screens untrusted log fields, email subjects, HTTP User-Agents, and MCP `tool_args` before an agent acts (`ABSTAIN_ADVERSARIAL_PAYLOAD` on any indirect prompt injection -> `0` unauthorized tool calls).
- **`civic_shield_verify_10k_zero_drift_benchmark`**: Replays the live 10,000-alert + 500-injection corpus across shuffled epochs proving `0.00%` drift and `0/500` bypasses.

---

## 5. Reproducible Live 10,000-Alert Benchmark

```bash
curl -sS -X POST https://affine.earth/v1/civic-shield/benchmark-10k \
  -H "Content-Type: application/json" \
  -d '{"alerts": 10000, "epochs": 2}'
```
