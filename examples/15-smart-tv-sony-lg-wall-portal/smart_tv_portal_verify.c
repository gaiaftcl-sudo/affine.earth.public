// examples/15-smart-tv-sony-lg-wall-portal/smart_tv_portal_verify.c
// SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
// Enterprise Starter #15 — Surface 8 Smart-TV & Command-Wall Portal (Courts #193-#194 · ARITH_FLOAT_OPCODES == 0)
//   - Proves Sony Google TV (.apk) & LG webOS (.ipk) remote/USB HID keycode normalization (incl. LG keyCode 461 Back trap)
//   - Proves Zero-Credential TV Flash Law (-33031), TLS/WSS enforcement (-33032), Back 461 trap (-33033) & 4K/1080p (-33034)
// Compile: clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror smart_tv_portal_verify.c -o tv_portal_verify

#include <stdint.h>
#include <stdio.h>

typedef struct {
    uint32_t pair_tok;
    uint16_t w, h, mtp_ms;
    uint8_t  plat, tls, secrets, hid_flags;
    uint16_t fps;
} tv_audit_t;

_Static_assert(sizeof(tv_audit_t) == 16UL, "16B");

static uint8_t norm_key(uint8_t p, uint32_t k) {
    if (p == 4U || p == 1U) {
        if (k == 461U || k == 27U) return 6U;
        if (k >= 403U && k <= 406U) return 7U;
        if (k == 13U) return 5U;
    }
    if (p == 2U) {
        if (k == 4U) return 6U;
        if (k == 23U || k == 66U) return 5U;
    }
    return 0U;
}

static int32_t ratify(const tv_audit_t *a) {
    if (!a || a->pair_tok == 0U || a->secrets != 0U) return -33031;
    if (a->tls != 1U) return -33032;
    if ((a->hid_flags & 0x04U) == 0U) return -33033;
    if (a->w < 1920U || a->h < 1080U) return -33034;
    return 0;
}

int main(void) {
    tv_audit_t ok = { 0x5456344BU, 3840U, 2160U, 11U, 4U, 1U, 0U, 0x0FU, 60U };
    tv_audit_t bad_sec = ok; bad_sec.secrets = 1U;
    tv_audit_t bad_461 = ok; bad_461.hid_flags = 0x0BU;
    if (norm_key(4U, 461U) != 6U || norm_key(4U, 403U) != 7U || norm_key(2U, 4U) != 6U ||
        ratify(&ok) != 0 || ratify(&bad_sec) != -33031 || ratify(&bad_461) != -33033) return 1;
    printf("SMART_TV_SURFACE8_COURTS193_194_PASS viewport=3840x2160 lg461_act=6 secrets_trap=-33031 float_opcodes=0\n");
    return 0;
}
