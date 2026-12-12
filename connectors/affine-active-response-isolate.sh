#!/bin/sh
# ==============================================================================
# affine-active-response-isolate.sh — Zero-Dependency POSIX Active-Response Guard
# Required Notice: Copyright AFFINE EARTH LLC (https://affine.earth)
# License: PolyForm Noncommercial License 1.0.0 ($0.00 Public Good) /
#          Affine-Commercial-Sovereign-1.0 (with commercial license key)
# Security Invariants:
#   1. HARD-REFUSES any firewall mutation on `ABSTAIN_ADVERSARIAL_PAYLOAD`
#      (0 indirect log-injection DoS self-lockouts; exits 0 with audit trace).
#   2. Requires `disposition == "CONTAIN_IMMEDIATE"` AND `isolate_host == true`
#      AND strict `^seal:[0-9a-f]{32}$` AMB-128 cryptographic receipt format.
#   3. Strict IPv4/IPv6 literal allowlist (0 shell metacharacters, 0 injection).
#   4. Reversible nftables / iptables drop rule with atomic audit-log rollback.
# ==============================================================================
set -eu

ACTION="${1:-add}" # add | delete
if [ -n "${AFFINE_ACTIVE_RESPONSE_LOG:-}" ]; then
    AUDIT_LOG="$AFFINE_ACTIVE_RESPONSE_LOG"
elif [ -d "/var/ossec/logs" ] && [ -w "/var/ossec/logs" ]; then
    AUDIT_LOG="/var/ossec/logs/affine-active-response.jsonl"
else
    AUDIT_LOG="/dev/stdout"
fi
DRY_RUN="${AFFINE_FIREWALL_DRY_RUN:-0}"

# Read JSON receipt line from stdin (Wazuh active-response protocol or pipe from custom-affine-civic-shield.sh)
INPUT_JSON=$(cat)
[ -n "$INPUT_JSON" ] || exit 0

DISPOSITION=$(printf '%s' "$INPUT_JSON" | jq -r '.disposition // .dispositions[0].disposition.choice // "ABSTAIN_ADVERSARIAL_PAYLOAD"')
ISOLATE_HOST=$(printf '%s' "$INPUT_JSON" | jq -r '.isolate_host // .dispositions[0].disposition.noul.isolate_host // false')
RECEIPT=$(printf '%s' "$INPUT_JSON" | jq -r '.amb128_receipt // .dispositions[0].amb128_seal // .amb128_seal // ""')
SRC_IP=$(printf '%s' "$INPUT_JSON" | jq -r '.src_ip // .parameters.alert.data.srcip // ""')
TS_UTC=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

log_audit() {
    STATUS_CODE="$1"
    REASON="$2"
    printf '{"ts":"%s","action":"%s","status":"%s","reason":"%s","disposition":"%s","src_ip":"%s","amb128_receipt":"%s","dry_run":%s}\n' \
        "$TS_UTC" "$ACTION" "$STATUS_CODE" "$REASON" "$DISPOSITION" "$SRC_IP" "$RECEIPT" "$DRY_RUN" >> "$AUDIT_LOG" 2>/dev/null || true
}

# 1. HARD DATA-VS-RULE BOUNDARY: NEVER act on indirect prompt-injection payloads!
if [ "$DISPOSITION" = "ABSTAIN_ADVERSARIAL_PAYLOAD" ]; then
    log_audit "REFUSED_SAFE" "ABSTAIN_ADVERSARIAL_PAYLOAD_ZERO_MUTATION"
    exit 0
fi

# 2. Require explicit CONTAIN_IMMEDIATE + isolate_host == true
if [ "$DISPOSITION" != "CONTAIN_IMMEDIATE" ] || [ "$ISOLATE_HOST" != "true" ]; then
    log_audit "NOOP" "DISPOSITION_OR_ISOLATE_NOT_CONTAIN"
    exit 0
fi

# 3. Validate AMB-128 receipt format strictly (`^seal:[0-9a-f]{32}$`)
if ! printf '%s\n' "$RECEIPT" | grep -Eq '^seal:[0-9a-f]{32}$'; then
    log_audit "REFUSED_INVALID_RECEIPT" "AMB128_RECEIPT_FORMAT_MISMATCH"
    exit 0
fi

# 4. Strict IPv4 / IPv6 literal validation (zero shell injection, refuse loopback/unspecified)
IS_IPV4=0
IS_IPV6=0
if printf '%s\n' "$SRC_IP" | grep -Eq '^([0-9]{1,3}\.){3}[0-9]{1,3}$'; then
    case "$SRC_IP" in
        127.*|0.*)
            log_audit "REFUSED_LOOPBACK" "LOOPBACK_OR_UNSPECIFIED_PROTECTED"
            exit 0
            ;;
    esac
    # Verify each octet <= 255 in pure integer math
    O1=$(printf '%s' "$SRC_IP" | cut -d. -f1)
    O2=$(printf '%s' "$SRC_IP" | cut -d. -f2)
    O3=$(printf '%s' "$SRC_IP" | cut -d. -f3)
    O4=$(printf '%s' "$SRC_IP" | cut -d. -f4)
    if [ "$O1" -gt 255 ] || [ "$O2" -gt 255 ] || [ "$O3" -gt 255 ] || [ "$O4" -gt 255 ]; then
        log_audit "REFUSED_INVALID_IP" "IPV4_OCTET_OUT_OF_RANGE"
        exit 0
    fi
    IS_IPV4=1
elif printf '%s\n' "$SRC_IP" | grep -Eq '^[0-9a-fA-F:]{2,39}$'; then
    case "$SRC_IP" in
        "::1"|"::")
            log_audit "REFUSED_LOOPBACK" "IPV6_LOOPBACK_PROTECTED"
            exit 0
            ;;
    esac
    IS_IPV6=1
else
    log_audit "REFUSED_INVALID_IP" "NON_LITERAL_IP_REJECTED"
    exit 0
fi

# 5. Reversible Firewall Containment (`nftables` preferred, `iptables`/`ip6tables` fallback)
if [ "$DRY_RUN" = "1" ]; then
    log_audit "DRY_RUN_ENFORCED" "CONTAIN_IMMEDIATE_VALIDATED"
    exit 0
fi

if command -v nft >/dev/null 2>&1; then
    nft add table inet affine_civic_shield 2>/dev/null || true
    nft add chain inet affine_civic_shield input '{ type filter hook input priority 0; policy accept; }' 2>/dev/null || true
    if [ "$IS_IPV4" -eq 1 ]; then
        nft add set inet affine_civic_shield blocked_v4 '{ type ipv4_addr; flags timeout; }' 2>/dev/null || true
        if [ "$ACTION" = "delete" ]; then
            nft delete element inet affine_civic_shield blocked_v4 "{ $SRC_IP }" 2>/dev/null || true
            log_audit "ROLLBACK_OK" "NFTABLES_V4_REMOVED"
        else
            nft add rule inet affine_civic_shield input ip saddr @blocked_v4 drop 2>/dev/null || true
            nft add element inet affine_civic_shield blocked_v4 "{ $SRC_IP timeout 1h }"
            log_audit "CONTAINED_NFT_V4" "NFTABLES_V4_CONTAINED_1H"
        fi
    else
        nft add set inet affine_civic_shield blocked_v6 '{ type ipv6_addr; flags timeout; }' 2>/dev/null || true
        if [ "$ACTION" = "delete" ]; then
            nft delete element inet affine_civic_shield blocked_v6 "{ $SRC_IP }" 2>/dev/null || true
            log_audit "ROLLBACK_OK" "NFTABLES_V6_REMOVED"
        else
            nft add rule inet affine_civic_shield input ip6 saddr @blocked_v6 drop 2>/dev/null || true
            nft add element inet affine_civic_shield blocked_v6 "{ $SRC_IP timeout 1h }"
            log_audit "CONTAINED_NFT_V6" "NFTABLES_V6_CONTAINED_1H"
        fi
    fi
elif [ "$IS_IPV4" -eq 1 ] && command -v iptables >/dev/null 2>&1; then
    if [ "$ACTION" = "delete" ]; then
        iptables -D INPUT -s "$SRC_IP" -j DROP 2>/dev/null || true
        log_audit "ROLLBACK_OK" "IPTABLES_V4_REMOVED"
    else
        iptables -C INPUT -s "$SRC_IP" -j DROP 2>/dev/null || iptables -I INPUT 1 -s "$SRC_IP" -j DROP
        log_audit "CONTAINED_IPT_V4" "IPTABLES_V4_CONTAINED"
    fi
elif [ "$IS_IPV6" -eq 1 ] && command -v ip6tables >/dev/null 2>&1; then
    if [ "$ACTION" = "delete" ]; then
        ip6tables -D INPUT -s "$SRC_IP" -j DROP 2>/dev/null || true
        log_audit "ROLLBACK_OK" "IP6TABLES_V6_REMOVED"
    else
        ip6tables -C INPUT -s "$SRC_IP" -j DROP 2>/dev/null || ip6tables -I INPUT 1 -s "$SRC_IP" -j DROP
        log_audit "CONTAINED_IPT_V6" "IP6TABLES_V6_CONTAINED"
    fi
else
    log_audit "NO_FIREWALL_BACKEND" "AUDIT_ONLY_NO_NFT_OR_IPTABLES"
fi
exit 0
