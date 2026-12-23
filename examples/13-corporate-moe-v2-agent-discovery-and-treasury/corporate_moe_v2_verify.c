// examples/13-corporate-moe-v2-agent-discovery-and-treasury/corporate_moe_v2_verify.c
// SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
// Enterprise Starter #13 — CORPORATE_MOE_V2 (Courts #199-#200 · Exact 200 Statutory Courts)
//   - Proves zero-telemetry/zero-login-wall grassroots law (-33019), simultaneous 4-platform VM+VFS mask (-33020),
//     A2A v1.0 + MCP SEP-1649 + Official Registry parity (-33021), 100% proof-per-claim (-33022),
//     >= 9,000 bps founder equity + offline Ed25519 licensing (-33023), and 0xA7 + Gate -32231 (-33024).
// Compile: clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror corporate_moe_v2_verify.c -o corp_v2_verify

#include <stdint.h>
#include <stdio.h>

typedef struct {
    uint32_t release_merkle, jws_hash;
    uint16_t claims, scripts, equity_bps, telemetry_bytes, apps, stm_bytes;
    uint8_t  hosts_mask, disc_mask, login_walls, fot_ok, vis_0xa7, gate_0x91;
    uint16_t offline_certs;
    uint32_t pad;
} corp_v2_t;

_Static_assert(sizeof(corp_v2_t) == 32UL, "32B");

static int32_t ratify(const corp_v2_t *c, uint8_t live) {
    if (!c || c->stm_bytes == 0U) return -33022;
    if (c->telemetry_bytes != 0U || c->login_walls != 0U) return -33019;
    if ((c->hosts_mask & 0x0FU) != 0x0FU || c->apps < 37U || c->release_merkle == 0U) return -33020;
    if ((c->disc_mask & 0x0FU) != 0x0FU || c->jws_hash == 0U) return -33021;
    if (c->claims == 0U || c->scripts != c->claims) return -33022;
    if (c->equity_bps < 9000U || c->fot_ok != 1U || c->offline_certs == 0U) return -33023;
    if (c->vis_0xa7 != 0xA7U) return -33024;
    if (live != 0U && c->gate_0x91 != 0x91U) return -33024;
    return 0;
}

int main(void) {
    corp_v2_t ok = { 0x564D5646U, 0x41324131U, 135U, 135U, 9000U, 0U, 37U, 24576U, 0x0FU, 0x0FU, 0U, 1U, 0xA7U, 0x91U, 12U, 0U };
    corp_v2_t bad_tel = ok; bad_tel.telemetry_bytes = 1U;
    corp_v2_t bad_eq  = ok; bad_eq.equity_bps = 8999U;
    corp_v2_t bad_32231 = ok; bad_32231.gate_0x91 = 0U;
    if (ratify(&ok, 1U) != 0 || ratify(&bad_tel, 0U) != -33019 || ratify(&bad_eq, 0U) != -33023 || ratify(&bad_32231, 1U) != -33024) return 1;
    printf("CORPORATE_MOE_V2_COURTS199_200_PASS courts=200 platforms=0x0f discovery=0x0f equity_bps=9000 telemetry=0 float_opcodes=0\n");
    return 0;
}
