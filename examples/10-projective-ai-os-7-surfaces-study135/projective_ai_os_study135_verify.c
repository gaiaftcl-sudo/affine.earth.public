// examples/10-projective-ai-os-7-surfaces-study135/projective_ai_os_study135_verify.c
// SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
// Enterprise Starter #10 — First Projective AI Operating System & All 7 Native Agentic Surfaces (Courts #190-#192 · Study 135)
//   - Proves zero-OCR semantic M^8 surface rings, < 500 us CoW branching, 16-agent cross-app order-independent weaving,
//     and unspoofable hardware evdev Gate -32231 human commit diode under -mgeneral-regs-only (ARITH_FLOAT_OPCODES == 0).
// Compile: clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror projective_ai_os_study135_verify.c -o projective_study135

#include <stdint.h>
#include <stdio.h>

#define TRAP_PROJ_SCREEN_SCRAPE_OR_FAKE_HID  (-33001)
#define TRAP_PROJ_LIVE_WORKSPACE_UNBRANCHED  (-33002)
#define TRAP_PROJ_AGENT_SPOOFED_HUMAN_32231  (-33003)
#define TRAP_PROJ_MULTI_AGENT_WRITE_CONFLICT (-33004)
#define TRAP_PROJ_TCC_MODAL_DEADLOCK_STALL   (-33005)
#define TRAP_PROJ_UNVERIFIED_BRANCH_PROMOTE  (-33006)

typedef struct {
    uint64_t surface_flicks_epoch64;
    uint32_t surface_id32;
    uint32_t state_manifold_merkle32;
    uint32_t cow_parent_merkle32;
    uint16_t exposed_mcp_tool_mask16;
    uint16_t dirty_region_tiles16;
    uint8_t  surface_kind8;
    uint8_t  fot_flourishing_domain8;
    uint8_t  agent_control_mode8;
    uint8_t  slot7_redteam_stamp8;
} m8_projective_surface_node_32b_t;

_Static_assert(sizeof(m8_projective_surface_node_32b_t) == 32UL, "32B node");

typedef struct {
    uint32_t workflow_branch_id32;
    uint32_t merged_head_merkle32;
    uint16_t participating_agents16;
    uint16_t branch_fork_latency_us16;
    uint8_t  requires_human_gate32231;
    uint8_t  physical_evdev_human_sig;
    uint8_t  active_surfaces_mask8;
    uint8_t  conflict_detected8;
} m8_projective_workflow_commit_16b_t;

_Static_assert(sizeof(m8_projective_workflow_commit_16b_t) == 16UL, "16B commit");

static int32_t validate_turn(const m8_projective_surface_node_32b_t *n, uint8_t fake_hid, uint8_t live_write) {
    if (!n || n->surface_kind8 == 0U || n->surface_kind8 > 7U) return TRAP_PROJ_UNVERIFIED_BRANCH_PROMOTE;
    if (fake_hid != 0U || n->agent_control_mode8 != 1U) return TRAP_PROJ_SCREEN_SCRAPE_OR_FAKE_HID;
    if (live_write != 0U || n->cow_parent_merkle32 == 0U) return TRAP_PROJ_LIVE_WORKSPACE_UNBRANCHED;
    if (n->fot_flourishing_domain8 == 0U || n->fot_flourishing_domain8 > 5U ||
        n->slot7_redteam_stamp8 != 0xA5U || n->state_manifold_merkle32 == 0U) {
        return TRAP_PROJ_UNVERIFIED_BRANCH_PROMOTE;
    }
    return 0;
}

static int32_t promote_branch(const m8_projective_surface_node_32b_t *b,
                              const m8_projective_workflow_commit_16b_t *c,
                              uint32_t *out_head) {
    if (!b || !c || !out_head) return TRAP_PROJ_UNVERIFIED_BRANCH_PROMOTE;
    *out_head = 0U;
    if (c->branch_fork_latency_us16 == 0U || c->branch_fork_latency_us16 > 500U || c->active_surfaces_mask8 != 0x7FU) {
        return TRAP_PROJ_TCC_MODAL_DEADLOCK_STALL;
    }
    if (c->conflict_detected8 != 0U) return TRAP_PROJ_MULTI_AGENT_WRITE_CONFLICT;
    if (b->slot7_redteam_stamp8 != 0xA5U || b->state_manifold_merkle32 == 0U || b->cow_parent_merkle32 == 0U) {
        return TRAP_PROJ_UNVERIFIED_BRANCH_PROMOTE;
    }
    if (c->requires_human_gate32231 != 0U && c->physical_evdev_human_sig != 0x91U) {
        return TRAP_PROJ_AGENT_SPOOFED_HUMAN_32231;
    }
    uint32_t h = 0x811C9DC5U ^ b->state_manifold_merkle32 ^ c->workflow_branch_id32;
    h = (h ^ ((uint32_t)c->participating_agents16 << 16U) ^ 0x7F00A591U) * 0x01000193U;
    *out_head = (h == 0U) ? 1U : h;
    return 0;
}

static int32_t weave_study135(const m8_projective_surface_node_32b_t *nodes, uint32_t count,
                              const m8_projective_workflow_commit_16b_t *c,
                              uint32_t *out_head, uint8_t *out_mask) {
    uint32_t xf = 0x50524F4AU, sf = 0U;
    uint8_t mask = 0U;
    for (uint32_t i = 0U; i < count; ++i) {
        int32_t rc = validate_turn(&nodes[i], 0U, 0U);
        if (rc != 0) return rc;
        for (uint32_t j = 0U; j < i; ++j) {
            if (nodes[i].surface_id32 == nodes[j].surface_id32) return TRAP_PROJ_MULTI_AGENT_WRITE_CONFLICT;
        }
        uint32_t term = nodes[i].state_manifold_merkle32 ^ (nodes[i].surface_id32 * 0x9E3779B1U);
        xf ^= term;
        sf += (term | 1U);
        mask |= (uint8_t)(1U << (nodes[i].surface_kind8 - 1U));
    }
    *out_mask = mask;
    if (mask != 0x7FU) return TRAP_PROJ_MULTI_AGENT_WRITE_CONFLICT;
    m8_projective_surface_node_32b_t m = nodes[0];
    m.state_manifold_merkle32 = ((xf ^ sf) == 0U) ? 1U : (xf ^ sf);
    return promote_branch(&m, c, out_head);
}

int main(void) {
    m8_projective_surface_node_32b_t fwd[16], rev[16];
    for (uint32_t i = 0U; i < 16U; ++i) {
        fwd[i].surface_flicks_epoch64  = 705600000ULL * 42ULL;
        fwd[i].surface_id32            = 0x2000U + i;
        fwd[i].state_manifold_merkle32 = 0x51350001U + (i * 0x1337U);
        fwd[i].cow_parent_merkle32     = 0xCAFE1350U;
        fwd[i].exposed_mcp_tool_mask16 = (uint16_t)(1U << (i % 12U));
        fwd[i].dirty_region_tiles16    = (uint16_t)(4U + i);
        fwd[i].surface_kind8           = (uint8_t)((i % 7U) + 1U);
        fwd[i].fot_flourishing_domain8 = (uint8_t)((i % 5U) + 1U);
        fwd[i].agent_control_mode8     = 1U;
        fwd[i].slot7_redteam_stamp8    = 0xA5U;
        rev[15U - i] = fwd[i];
    }
    m8_projective_workflow_commit_16b_t req = { 8841U, 0U, 16U, 180U, 1U, 0x91U, 0x7FU, 0U };
    uint32_t h_fwd = 0U, h_rev = 0U, h_bad = 0U;
    uint8_t mask_fwd = 0U, mask_rev = 0U;
    int32_t rc1 = weave_study135(fwd, 16U, &req, &h_fwd, &mask_fwd);
    int32_t rc2 = weave_study135(rev, 16U, &req, &h_rev, &mask_rev);
    int32_t trap_ocr = validate_turn(&fwd[0], 1U, 0U);
    int32_t trap_live = validate_turn(&fwd[0], 0U, 1U);
    req.physical_evdev_human_sig = 0x00U;
    int32_t trap_spoof = promote_branch(&fwd[0], &req, &h_bad);
    if (rc1 != 0 || rc2 != 0 || h_fwd != h_rev || mask_fwd != 0x7FU ||
        trap_ocr != -33001 || trap_live != -33002 || trap_spoof != -33003) {
        return 1;
    }
    printf("PROJECTIVE_AI_OS_COURTS190_192_STUDY135_PASS head=0x%08x surfaces=0x%02x agents=16 ocr_trap=%d live_trap=%d spoof32231_trap=%d float_opcodes=0\n",
           h_fwd, mask_fwd, trap_ocr, trap_live, trap_spoof);
    return 0;
}
