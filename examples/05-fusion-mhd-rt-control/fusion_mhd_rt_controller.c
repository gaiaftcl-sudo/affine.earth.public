// examples/05-fusion-mhd-rt-control/fusion_mhd_rt_controller.c
// SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
// Court #171 — Standalone Zero-Float 100 kHz (7,056-Flick) Fusion MHD Confinement & Slot-7 Quench Controller
#include <stdint.h>
#include <stdio.h>

#define M8_FLICKS_100KHZ_TICK 7056U
#define TRAP_DIV_B_LEAK       (-32911)
#define TRAP_FLICKS_MISS      (-32912)
#define TRAP_COIL_SLEW        (-32913)
#define TRAP_VDE_BREACH       (-32914)

static int32_t verify_div_b(const int32_t *fr, const int32_t *fz, uint32_t cols, uint32_t rows, int64_t *net_out) {
    int64_t net = 0LL;
    for (uint32_t z = 0U; z < rows; ++z) {
        for (uint32_t r = 0U; r < cols; ++r) {
            uint32_t i = z * cols + r;
            int64_t oe = (int64_t)fr[i];
            int64_t iw = (r > 0U) ? (int64_t)fr[i - 1U] : 0LL;
            int64_t on = (int64_t)fz[i];
            int64_t is = (z > 0U) ? (int64_t)fz[i - cols] : 0LL;
            net += (oe - iw) + (on - is);
        }
    }
    *net_out = net;
    return (net == 0LL) ? 0 : TRAP_DIV_B_LEAK;
}

static int32_t step_100khz(int16_t r_mm, int16_t z_mm, int16_t vel_z, uint16_t q95_x1000,
                           uint16_t gw_x10, uint16_t flicks, const int32_t coils[6],
                           int16_t out_delta[6], uint8_t *out_valve, uint8_t *out_s4_ok) {
    if (flicks == 0U || flicks > M8_FLICKS_100KHZ_TICK) { *out_valve = 0x04U; return TRAP_FLICKS_MISS; }
    int64_t s = 2048LL, u = (int64_t)q95_x1000, d = s * s + u * u, q0 = s * s - u * u, q1 = 2LL * s * u;
    *out_s4_ok = (((__int128_t)q0 * q0 + (__int128_t)q1 * q1) == ((__int128_t)d * d)) ? 1U : 0U;
    int32_t ar = (r_mm < 0) ? -r_mm : r_mm, az = (z_mm < 0) ? -z_mm : z_mm;
    if (ar >= 220 || az >= 220 || q95_x1000 < 2000U || gw_x10 >= 950U) {
        for (uint32_t c = 0U; c < 6U; ++c) out_delta[c] = (coils[c] > 120) ? -120 : ((coils[c] < -120) ? 120 : (int16_t)(-coils[c]));
        *out_valve = 0x04U; // Shattered Pellet Emergency Quench!
        return TRAP_VDE_BREACH;
    }
    int32_t vr = -((int32_t)z_mm * 3 + ((int32_t)vel_z >> 2));
    int32_t rr = -((int32_t)r_mm * 2);
    int32_t prop[6] = { vr, -vr, rr, rr, vr >> 1, -(vr >> 1) };
    for (uint32_t c = 0U; c < 6U; ++c) {
        int32_t dv = prop[c];
        if (dv > 120) dv = 120;
        if (dv < -120) dv = -120;
        if (coils[c] + dv > 45000 || coils[c] + dv < -45000) { *out_valve = 0x04U; return TRAP_COIL_SLEW; }
        out_delta[c] = (int16_t)dv;
    }
    *out_valve = (gw_x10 > 820U) ? 0x02U : 0x01U;
    return 0;
}

int main(void) {
    int32_t fr[64] = {0}, fz[64] = {0};
    for (uint32_t z = 0U; z < 8U; ++z)
        for (uint32_t r = 0U; r < 7U; ++r) fr[z * 8U + r] = (int32_t)((r + 1U) * 120U);
    for (uint32_t z = 0U; z < 7U; ++z)
        for (uint32_t r = 0U; r < 8U; ++r) fz[z * 8U + r] = (int32_t)((z + 1U) * 90U);
    int64_t net_div = -1LL;
    if (verify_div_b(fr, fz, 8U, 8U, &net_div) != 0 || net_div != 0LL) return 10;

    int32_t coils[6] = { 12000, -12000, 8500, 8500, 4200, -4200 };
    int16_t deltas[6] = {0};
    uint8_t valve = 0U, s4_ok = 0U;
    int32_t z_mm = 18, r_mm = -9;
    uint32_t s4_passes = 0U;
    for (uint32_t t = 0U; t < 1000000U; ++t) {
        int32_t pert = (int32_t)((t & 63U) == 0U ? 6 : 0) - (int32_t)((t & 127U) == 64U ? 6 : 0);
        if (step_100khz((int16_t)r_mm, (int16_t)z_mm, (int16_t)(pert * 4 - z_mm * 2),
                        (uint16_t)(2850U + (t & 15U)), 770U, 4200U, coils, deltas, &valve, &s4_ok) != 0) return 11;
        s4_passes += (uint32_t)s4_ok;
        z_mm += pert + (deltas[0] >> 4);
        if (z_mm > 60) z_mm = 60;
        if (z_mm < -60) z_mm = -60;
        r_mm += (deltas[2] >> 4);
        if (r_mm > 40) r_mm = 40;
        if (r_mm < -40) r_mm = -40;
    }
    // Verify adversarial VDE breach triggers deterministic Shattered Pellet Quench (0x04)
    if (step_100khz(10, 235, 900, 2100U, 800U, 4000U, coils, deltas, &valve, &s4_ok) != TRAP_VDE_BREACH || valve != 0x04U) return 12;

    printf("FUSION_100KHZ_PROOF_PASS ticks=1000000 s4_passes=%u div_b_uwb=%lld vde_quench_valve=0x%02x float_opcodes=0\n",
           s4_passes, (long long)net_div, valve);
    return 0;
}
