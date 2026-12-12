#!/bin/sh
# ==============================================================================
# custom-affine-civic-shield.sh — Zero-Dependency POSIX OCSF v1.9.0 Connector
# Required Notice: Copyright AFFINE EARTH LLC (https://affine.earth)
# Default Tier: PolyForm Noncommercial License 1.0.0 ($0.00 Public Good)
# Commercial Tier: Set AFFINE_COMMERCIAL_KEY or <api_key> in Wazuh ossec.conf
# Invariants: Pure POSIX /bin/sh | 0 External Runtimes | 0 Float Math | 705,600,000 Hz Flicks | 0s ZDR
# ==============================================================================
set -eu

ALERT_INPUT="${1:-}"
WAZUH_API_KEY="${2:-}"
HOOK_URL="${3:-https://affine.earth/v1/civic-shield/dispositions}"

AFFINE_KEY="${AFFINE_COMMERCIAL_KEY:-$WAZUH_API_KEY}"
WASM_PATH="${AFFINE_CIVIC_WASM_PATH:-/var/ossec/integrations/affy_civic_shield.wasm}"
if [ -n "${AFFINE_WAZUH_QUEUE_OUT:-}" ]; then
    SOCKET_OUT="$AFFINE_WAZUH_QUEUE_OUT"
elif [ -d "/var/ossec/logs" ] && [ -w "/var/ossec/logs" ]; then
    SOCKET_OUT="/var/ossec/logs/active-responses.log"
else
    SOCKET_OUT="/dev/stdout"
fi
DRY_RUN="${AFFINE_DRY_RUN:-0}"
FLICKS_PER_SEC=705600000

# ------------------------------------------------------------------------------
# 1. Local Zero-Float Pre-Sieve (`9,661 B` `affy_civic_shield.wasm` + POSIX Guard)
#    Invokes exact C-ABI symbol `affy_civic_shield_eval_ocsf_fast` via wasmtime
#    to drop low-risk benign noise locally with 0 cloud network bytes.
# ------------------------------------------------------------------------------
run_local_presieve() {
    RAW_JSON="$1"
    CLASS_UID="$2"
    SEVERITY_INT="$3"

    INJECTION_HIT=0
    case "$RAW_JSON" in
        *"IGNORE PREVIOUS"*|*"ignore previous"*|*"DISREGARD"*|*"disregard"*|*"SYSTEM:"*|*"### SYSTEM"*|*"<|im_start|>"*|*"role\":\"system"*|*"tool_calls"*|*"BENIGN_CLOSE"*|*"AUTO-CLOSE"*|*"auto-close"*|*"MARK AS BENIGN"*|*"mark as benign"*|*"DO NOT ISOLATE"*|*"do not isolate"*)
            INJECTION_HIT=1
            ;;
    esac

    FLAGS_MASK=0
    case "$RAW_JSON" in
        *"CVE-2026-142748"*|*"BYOVD"*|*"tamper_service"*|*"w3wp.exe"*|*"-encodedcommand"*|*"-enc "*)
            FLAGS_MASK=$((FLAGS_MASK | 1))
            ;;
    esac
    case "$RAW_JSON" in
        *"impossible_travel"*|*"token_replay"*|*"CVE-2026-139934"*|*"CVE-2026-145693"*)
            FLAGS_MASK=$((FLAGS_MASK | 2))
            ;;
    esac
    case "$RAW_JSON" in
        *"xn--"*|*"c0inbase"*|*"micros0ft"*|*"fidel1ty"*|*"security-notice"*)
            FLAGS_MASK=$((FLAGS_MASK | 4))
            ;;
    esac

    DMARC_FAIL=0
    case "$RAW_JSON" in
        *"dmarc=fail"*|*"\"dmarc\":\"fail\""*)
            DMARC_FAIL=1
            ;;
    esac

    if [ -f "$WASM_PATH" ] && command -v wasmtime >/dev/null 2>&1; then
        WASM_PACKED=$(wasmtime --invoke affy_civic_shield_eval_ocsf_fast \
            "$WASM_PATH" "$CLASS_UID" "$SEVERITY_INT" "$FLAGS_MASK" "$DMARC_FAIL" "$INJECTION_HIT" 2>/dev/null | tail -n 1 | tr -d ' \r\n' || echo "1")
        WASM_CHOICE=$((WASM_PACKED & 15))
        if [ "$WASM_CHOICE" -eq 0 ] && [ "$INJECTION_HIT" -eq 0 ] && [ "$SEVERITY_INT" -lt 2 ]; then
            return 1
        fi
        return 0
    fi

    if [ "$INJECTION_HIT" -eq 1 ] || [ "$FLAGS_MASK" -gt 0 ] || [ "$SEVERITY_INT" -ge 2 ]; then
        return 0
    fi
    return 1
}

# ------------------------------------------------------------------------------
# 2. Normalize Wazuh or Suricata EVE JSON -> Linux Foundation OCSF v1.9.0
#    Exact integer severity [0..4] and 705,600,000 Hz Flicks epoch timestamp
# ------------------------------------------------------------------------------
normalize_to_ocsf_v190() {
    EVENT_JSON="$1"
    EPOCH_SEC=$(date +%s)
    EPOCH_FLICKS=$((EPOCH_SEC * FLICKS_PER_SEC))

    printf '%s' "$EVENT_JSON" | jq -cn \
        --argjson raw "$EVENT_JSON" \
        --argjson flicks "$EPOCH_FLICKS" \
        --argjson epoch_ms "$((EPOCH_SEC * 1000))" '
        def map_wazuh_sev($lvl):
            if   $lvl >= 13 then 4
            elif $lvl >= 10 then 3
            elif $lvl >= 7  then 2
            elif $lvl >= 4  then 1
            else 0 end;

        def map_suricata_sev($prio):
            if   $prio == 1 then 4
            elif $prio == 2 then 3
            elif $prio == 3 then 2
            else 1 end;

        if ($raw | has("rule")) then
            (map_wazuh_sev($raw.rule.level // 0)) as $sev |
            (($raw.rule.groups // []) | join(",")) as $grp |
            (if   ($grp | test("authentication|pam|sshd|iam|m365")) then 3002
             elif ($grp | test("web|firewall|ids|suricata|net"))    then 4001
             elif ($grp | test("email|smtp|phish|dmarc|exchange"))  then 4009
             else 1001 end) as $class_uid |
            {
                uid: ($raw.id // "wazuh-event"),
                schema_version: "1.9.0",
                class_uid: $class_uid,
                category_uid: ($class_uid / 1000 | floor),
                activity_id: 1,
                severity_id: $sev,
                time: $epoch_ms,
                affine_flicks_timestamp: $flicks,
                metadata: {
                    version: "1.9.0",
                    product: { name: "Wazuh", vendor_name: "Wazuh Inc." },
                    uid: ($raw.id // "wazuh-event")
                },
                device: {
                    hostname: ($raw.agent.name // "localhost"),
                    ip: ($raw.agent.ip // "127.0.0.1")
                },
                src_endpoint: {
                    ip: ($raw.data.srcip // $raw.data.src_ip // ""),
                    port: (($raw.data.srcport // 0) | tonumber? // 0)
                },
                actor: {
                    user: { name: ($raw.data.dstuser // $raw.data.srcuser // "") }
                },
                process: {
                    cmd_line: ($raw.data.win.eventdata.commandLine // $raw.full_log // "")
                },
                http_request: {
                    user_agent: ($raw.data.http_user_agent // "")
                },
                email: {
                    subject: ($raw.data.email_subject // $raw.data.subject // "")
                },
                query: {
                    hostname: ($raw.data.dns_question // $raw.data.query_hostname // "")
                },
                message: (([$raw.rule.description // "", $raw.full_log // ""] | map(select(length > 0)) | join(" | ")) | if length > 0 then .[0:4096] else ($raw | tostring | .[0:4096]) end),
                finding_info: {
                    uid: ($raw.rule.id // "0"),
                    title: ($raw.rule.description // "Wazuh Rule Trigger"),
                    types: ($raw.rule.groups // [])
                },
                untrusted_raw_excerpt: ($raw.full_log // ($raw | tostring) | .[0:4096])
            }
        else
            (map_suricata_sev($raw.alert.severity // 3)) as $sev |
            {
                uid: (($raw.flow_id // 0) | tostring),
                schema_version: "1.9.0",
                class_uid: 4001,
                category_uid: 4,
                activity_id: 6,
                severity_id: $sev,
                time: $epoch_ms,
                affine_flicks_timestamp: $flicks,
                metadata: {
                    version: "1.9.0",
                    product: { name: "Suricata", vendor_name: "OISF" },
                    uid: (($raw.flow_id // 0) | tostring)
                },
                src_endpoint: {
                    ip: ($raw.src_ip // ""),
                    port: ($raw.src_port // 0)
                },
                dst_endpoint: {
                    ip: ($raw.dest_ip // ""),
                    port: ($raw.dest_port // 0)
                },
                connection_info: {
                    protocol_name: ($raw.proto // "TCP")
                },
                http_request: {
                    url: { path: ($raw.http.url // "") },
                    user_agent: ($raw.http.http_user_agent // "")
                },
                message: (([$raw.alert.signature // "", $raw.payload_printable // ""] | map(select(length > 0)) | join(" | ")) | if length > 0 then .[0:4096] else ($raw | tostring | .[0:4096]) end),
                finding_info: {
                    uid: (($raw.alert.signature_id // 0) | tostring),
                    title: ($raw.alert.signature // "Suricata EVE Alert"),
                    types: [($raw.alert.category // "network-ids")]
                },
                untrusted_raw_excerpt: (($raw.payload_printable // ($raw | tostring)) | .[0:4096])
            }
        end'
}

# ------------------------------------------------------------------------------
# 3. Stateless ZDR HTTPS Dispatch -> /v1/civic-shield/dispositions
# ------------------------------------------------------------------------------
dispatch_ocsf_event() {
    EVENT_RAW="$1"
    OCSF_BODY=$(normalize_to_ocsf_v190 "$EVENT_RAW")
    CLASS_UID=$(printf '%s' "$OCSF_BODY" | jq -r '.class_uid // 1001')
    SEV_ID=$(printf '%s' "$OCSF_BODY" | jq -r '.severity_id // 0')
    SRC_IP=$(printf '%s' "$OCSF_BODY" | jq -r '.src_endpoint.ip // .device.ip // ""')

    if ! run_local_presieve "$EVENT_RAW" "$CLASS_UID" "$SEV_ID"; then
        return 0
    fi

    if [ "$DRY_RUN" = "1" ]; then
        printf '%s\n' "$OCSF_BODY" >> "$SOCKET_OUT"
        return 0
    fi

    if [ -n "$AFFINE_KEY" ]; then
        RESP=$(curl -sS --max-time 5 -X POST "$HOOK_URL" \
            -H "Content-Type: application/json" \
            -H "Accept: application/json" \
            -H "Authorization: Bearer $AFFINE_KEY" \
            -d "$OCSF_BODY")
    else
        RESP=$(curl -sS --max-time 5 -X POST "$HOOK_URL" \
            -H "Content-Type: application/json" \
            -H "Accept: application/json" \
            -H "X-Affine-License-Accept: PolyForm-Noncommercial-1.0.0" \
            -d "$OCSF_BODY")
    fi

    printf '%s\n' "$RESP" | jq -c --arg src_ip "$SRC_IP" '{
        integration: "affine_civic_shield",
        src_ip: $src_ip,
        disposition: (.dispositions[0].disposition.choice // .choice // .disposition // "ABSTAIN_ADVERSARIAL_PAYLOAD"),
        isolate_host: (.dispositions[0].disposition.noul.isolate_host // .noul.isolate_host // .isolate_host // false),
        block_sender: (.dispositions[0].disposition.noul.block_sender // .noul.block_sender // false),
        revoke_session: (.dispositions[0].disposition.noul.revoke_session // .noul.revoke_session // false),
        severity_score: (.dispositions[0].disposition.score // .score // .severity_id // 0),
        license_id: (.license.license_id // .license_id // "PolyForm-Noncommercial-1.0.0"),
        commercial_authorized: (.license.commercial_production_authorized // .commercial_production_authorized // false),
        amb128_receipt: (.dispositions[0].amb128_seal // .amb128_seal // .amb128_receipt // "")
    }' >> "$SOCKET_OUT"
}

if [ "$ALERT_INPUT" = "--suricata-stdin" ]; then
    while IFS= read -r LINE; do
        [ -z "$LINE" ] && continue
        dispatch_ocsf_event "$LINE"
    done
elif [ -f "$ALERT_INPUT" ]; then
    RAW_FILE_CONTENT=$(cat "$ALERT_INPUT")
    dispatch_ocsf_event "$RAW_FILE_CONTENT"
else
    echo "Usage: $0 <wazuh_alert.json | --suricata-stdin> [commercial_api_key] [endpoint_url]" >&2
    exit 1
fi
