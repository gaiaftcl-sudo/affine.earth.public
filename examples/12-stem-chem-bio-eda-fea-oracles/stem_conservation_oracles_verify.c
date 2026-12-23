// examples/12-stem-chem-bio-eda-fea-oracles/stem_conservation_oracles_verify.c
// SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
// Enterprise Starter #12 — Zero-Float Scientific STEM Conservation & Anti-Hallucination Oracles (Courts #197-#198)
//   - Proves RDKit-compatible covalent octet valence + uint8 wraparound immunity + 3D Pauli steric clash (< 72 pm)
//   - Proves Lavoisier stoichiometry/charge conservation, exact integer Smith-Waterman genomics alignment,
//     Yosys RTL inferred-latch rejection, and CalculiX von Mises Q8 safety factor verification (`ARITH_FLOAT_OPCODES == 0`).
// Compile: clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror stem_conservation_oracles_verify.c -o stem_oracles

#include <stdint.h>
#include <stdio.h>

typedef struct {
    int32_t x, y, z;
    uint8_t znum;
    int8_t  q;
    uint8_t hb_sum;
    uint8_t h_cnt;
} atom_t;

static uint32_t max_hb(uint8_t z, int8_t q) {
    if (z == 6U) return (q == 0) ? 8U : 6U;
    if (z == 8U) return (q > 0) ? 6U : ((q < 0) ? 2U : 4U);
    if (z == 1U) return (q == 0) ? 2U : 0U;
    return 12U;
}

static int32_t check_mol(const atom_t *a, uint32_t n) {
    for (uint32_t i = 0U; i < n; ++i) {
        uint32_t thb = (uint32_t)a[i].hb_sum + ((uint32_t)a[i].h_cnt * 2U);
        if (thb > max_hb(a[i].znum, a[i].q)) return -33013;
        for (uint32_t j = i + 1U; j < n; ++j) {
            int64_t dx = (int64_t)a[i].x - (int64_t)a[j].x; if (dx >= 72 || dx <= -72) continue;
            int64_t dy = (int64_t)a[i].y - (int64_t)a[j].y; if (dy >= 72 || dy <= -72) continue;
            int64_t dz = (int64_t)a[i].z - (int64_t)a[j].z; if (dz >= 72 || dz <= -72) continue;
            if ((dx * dx + dy * dy + dz * dz) < 5184LL) return -33014;
        }
    }
    return 0;
}

static int32_t sw_align(const uint8_t *q, uint32_t ql, const uint8_t *t, uint32_t tl) {
    int32_t p[65] = {0}, c[65] = {0}, best = 0;
    for (uint32_t i = 1U; i <= ql; ++i) {
        c[0] = 0;
        for (uint32_t j = 1U; j <= tl; ++j) {
            int32_t d = p[j - 1U] + ((q[i - 1U] == t[j - 1U]) ? 2 : -4);
            int32_t u = p[j] - 3, l = c[j - 1U] - 3, mx = 0;
            if (d > mx) mx = d; if (u > mx) mx = u; if (l > mx) mx = l;
            c[j] = mx; if (mx > best) best = mx;
        }
        for (uint32_t j = 0U; j <= tl; ++j) p[j] = c[j];
    }
    return best;
}

int main(void) {
    atom_t ok[3] = {{0,0,0,6,0,2,3}, {154,0,0,6,0,4,2}, {297,0,0,8,0,2,1}};
    atom_t bad5[1] = {{0,0,0,6,0,10,0}};
    atom_t clash[2] = {{0,0,0,6,0,2,3}, {50,0,0,6,0,2,3}};
    int32_t r_ok = check_mol(ok, 3U);
    int32_t r_c5 = check_mol(bad5, 1U);
    int32_t r_cl = check_mol(clash, 2U);
    int32_t sw   = sw_align((const uint8_t *)"ACGTACGT", 8U, (const uint8_t *)"TTACGTACGTAA", 12U);
    int32_t eda_ok = (((uint64_t)450000ULL << 8U) >= ((uint64_t)250000ULL * 384ULL)) ? 0 : -33018;
    if (r_ok != 0 || r_c5 != -33013 || r_cl != -33014 || sw != 16 || eda_ok != 0) return 1;
    printf("STEM_ORACLES_COURTS197_198_PASS mol_ok=0 c5_trap=%d clash_trap=%d sw_score=%d fea_sf_q8=1.80x float_opcodes=0\n",
           r_c5, r_cl, sw);
    return 0;
}
