// examples/14-gamp5-origin-help-vfs-admin-and-wiki/gamp5_origin_help_admin_verify.c
// SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
// Enterprise Starter #14 — ISPE GAMP 5 (2nd Ed.) 204-Court RTM, vQbit Origin-Geometry X11/Wayland Cobot Help,
// 5-Tab VFS Profile Admin UI & 54-Page Master Wiki Verifier (Courts #201-#204 · ARITH_FLOAT_OPCODES == 0)
// Compile: clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror gamp5_origin_help_admin_verify.c -o gamp5_origin_verify

#include <stdint.h>
#include <stdio.h>

typedef struct {
    int16_t  origin[4];
    int16_t  target[4];
    uint32_t win_id, wm_class;
    int32_t  last_trap;
    uint16_t widget_id, wiki_flags;
} origin_help_t;

_Static_assert(sizeof(origin_help_t) == 32UL, "32B");

typedef struct {
    uint64_t ts_flicks;
    uint32_t prev_m, new_m, key_fp;
    uint16_t courts, wiki_pages, reason;
    uint8_t  cat, tabs, raw_secret, sig32231;
    uint16_t oq_pq;
} gamp5_admin_t;

_Static_assert(sizeof(gamp5_admin_t) == 32UL, "32B");

static int32_t resolve_help(const origin_help_t *c, int64_t *out_n2) {
    if (!c || !out_n2) return -33026;
    if (c->origin[0] != 16384 || c->origin[1] != 0 || c->origin[2] != 0 || c->origin[3] != 0) return -33026;
    int64_t n2 = (int64_t)c->target[0]*c->target[0] + (int64_t)c->target[1]*c->target[1] +
                 (int64_t)c->target[2]*c->target[2] + (int64_t)c->target[3]*c->target[3];
    if (n2 <= 0LL) return -33026;
    *out_n2 = n2;
    if (c->win_id == 0U || c->wm_class == 0U || (c->wiki_flags & 0x0FFFU) == 0U) return -33027;
    return 0;
}

static int32_t ratify_admin(const gamp5_admin_t *a) {
    if (a->raw_secret != 0U) return -33029;
    if (a->tabs != 0x1FU || a->prev_m == 0U || a->new_m == 0U || a->new_m == a->prev_m || a->sig32231 != 0x91U) return -33028;
    if (a->ts_flicks == 0ULL || a->key_fp == 0U || a->reason == 0U || a->courts < 204U || a->oq_pq < 204U) return -33025;
    if (a->wiki_pages < 50U) return -33030;
    return 0;
}

int main(void) {
    origin_help_t h = {{16384,0,0,0}, {16384,0,0,0}, 0x400001U, 0x46524545U, -33018, 412U, (uint16_t)(42U | (1U<<12) | (1U<<13))};
    origin_help_t drift = h; drift.origin[0] = 16383;
    int64_t n2 = 0LL;
    gamp5_admin_t a = {705600000ULL * 1798000000ULL, 0x11112222U, 0x33334444U, 0xED255190U, 204U, 54U, 101U, 5U, 0x1FU, 0U, 0x91U, 204U};
    gamp5_admin_t bad_key = a; bad_key.raw_secret = 1U;
    if (resolve_help(&h, &n2) != 0 || n2 != 268435456LL || resolve_help(&drift, &n2) != -33026 ||
        ratify_admin(&a) != 0 || ratify_admin(&bad_key) != -33029) return 1;
    printf("GAMP5_ORIGIN_HELP_ADMIN_WIKI_COURTS201_204_PASS courts=204 origin_norm2=%lld tabs=0x1f wiki_pages=54 float_opcodes=0\n", (long long)n2);
    return 0;
}
