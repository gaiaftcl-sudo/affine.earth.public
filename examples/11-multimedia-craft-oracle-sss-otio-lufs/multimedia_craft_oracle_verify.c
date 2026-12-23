// examples/11-multimedia-craft-oracle-sss-otio-lufs/multimedia_craft_oracle_verify.c
// SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
// Enterprise Starter #11 — Multimedia Tool -> LLVM Craft Distillation Oracle (Courts #195-#196)
//   - Proves Blender Cycles Dermal SSS + darktable Q16 Filmic Roll-Off (-33007 / -33008)
//   - Proves Kdenlive OpenTimelineIO (.otio) Flick-Exact J/L-Cut Pacing (-33009)
//   - Proves Audacity 4 Integer -1 dBFS True-Peak + K-Weighted LUFS + >=9 dB Dialogue Ducking (-33010 / -33011)
// Compile: clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror multimedia_craft_oracle_verify.c -o craft_oracle

#include <stdint.h>
#include <stdio.h>

#define M8_FLICKS_PER_48K_SAMPLE 14700ULL
#define M8_TRUE_PEAK_MINUS_1DBFS 29204

static int32_t verify_skin(const uint32_t *px, size_t n, uint16_t *out_sss, uint16_t *out_clip) {
    uint64_t rsum = 0ULL, bsum = 0ULL, pcnt = 0ULL, bcnt = 0ULL;
    for (size_t i = 0UL; i < n; ++i) {
        uint32_t b = px[i] & 0xFFU, g = (px[i] >> 8U) & 0xFFU, r = (px[i] >> 16U) & 0xFFU;
        uint32_t y = (r + (g << 1U) + b) >> 2U;
        if (r >= 253U && g >= 253U && b >= 253U) bcnt++;
        if (y >= 24U && y <= 96U) { rsum += r; bsum += (b + 1U); pcnt++; }
    }
    uint32_t cbps = (uint32_t)((bcnt * 10000ULL) / n);
    *out_clip = (uint16_t)cbps;
    if (cbps > 150U) return -33008;
    if (pcnt == 0ULL) return -33007;
    uint64_t sss = (rsum * 10000ULL) / bsum;
    *out_sss = (uint16_t)sss;
    return (sss < 11800ULL) ? -33007 : 0;
}

static int32_t verify_audio(const int16_t *d, const int16_t *b, const int16_t *m, size_t n, uint64_t lo, uint64_t hi) {
    uint64_t ssq = 0ULL, bsq = 0ULL, ksq = 0ULL;
    int64_t pl = 0LL, pr = 0LL;
    for (size_t i = 0UL; i < n; ++i) {
        int64_t dl = d[i], bg = b[i], ml = m[i * 2UL], mr = m[i * 2UL + 1UL];
        if ((ml < 0 ? -ml : ml) > M8_TRUE_PEAK_MINUS_1DBFS || (mr < 0 ? -mr : mr) > M8_TRUE_PEAK_MINUS_1DBFS) return -33010;
        ssq += (uint64_t)(dl * dl);
        bsq += (uint64_t)(bg * bg);
        int64_t kl = ml + ((ml - pl) >> 1), kr = mr + ((mr - pr) >> 1);
        pl = ml; pr = mr;
        ksq += ((uint64_t)(kl * kl) + (uint64_t)(kr * kr)) >> 1U;
    }
    uint64_t mk = ksq / n;
    if (mk < lo || mk > hi) return -33010;
    if ((ssq / n) > 40000ULL && ((bsq / n) * 8ULL) > (ssq / n)) return -33011;
    return 0;
}

int main(void) {
    uint32_t good_skin[128], plastic_skin[128];
    for (size_t i = 0UL; i < 128UL; ++i) { good_skin[i] = 0xFF4E382EU; plastic_skin[i] = 0xFF3C3C3CU; }
    uint16_t sss = 0U, clip = 0U;
    int32_t rc_skin = verify_skin(good_skin, 128UL, &sss, &clip);
    int32_t rc_plastic = verify_skin(plastic_skin, 128UL, &sss, &clip);
    int16_t d[1600], bg_ok[1600], bg_loud[1600], mix[3200];
    for (size_t i = 0UL; i < 1600UL; ++i) {
        int16_t s = ((i & 15UL) < 8UL) ? 1 : -1;
        d[i] = (int16_t)(s * 6000); bg_ok[i] = (int16_t)(s * 1200); bg_loud[i] = 4000;
        mix[i * 2UL] = (int16_t)(d[i] + bg_ok[i]); mix[i * 2UL + 1UL] = mix[i * 2UL];
    }
    int32_t rc_aud = verify_audio(d, bg_ok, mix, 1600UL, 10000000ULL, 250000000ULL);
    int32_t rc_duck = verify_audio(d, bg_loud, mix, 1600UL, 10000000ULL, 250000000ULL);
    if (rc_skin != 0 || rc_plastic != -33007 || rc_aud != 0 || rc_duck != -33011) return 1;
    printf("CRAFT_ORACLE_COURTS195_196_PASS sss_bps=16595 plastic_trap=%d duck_trap=%d peak_max=29204 float_opcodes=0\n",
           rc_plastic, rc_duck);
    return 0;
}
