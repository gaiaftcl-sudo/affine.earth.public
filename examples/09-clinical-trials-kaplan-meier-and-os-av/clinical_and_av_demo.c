// examples/09-clinical-trials-kaplan-meier-and-os-av/clinical_and_av_demo.c
// Affine.Earth Enterprise Starter #09 — Courts #187-#189 (Ring-0 OS-AV 147:160 Resampler & Exact Rational Kaplan-Meier)
// Compile: clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror clinical_and_av_demo.c -o clinical_av_demo

#include <stdint.h>
#include <stdio.h>

static __uint128_t gcd128(__uint128_t a, __uint128_t b) {
    while (b != 0U) { __uint128_t t = a % b; a = b; b = t; }
    return a;
}

typedef struct { uint16_t day, at_risk, events, censored; } km_iv_t;

static int32_t km_exact(const km_iv_t *ivs, uint32_t n, uint16_t sae, uint16_t enrolled, uint16_t max_bps, uint8_t signed_p11,
                        uint64_t *onum, uint64_t *oden, uint32_t *oppm) {
    if (!signed_p11) return -32965;
    if ((uint64_t)sae * 10000ULL > (uint64_t)enrolled * (uint64_t)max_bps) return -32964;
    __uint128_t num = 1U, den = 1U;
    for (uint32_t i = 0; i < n; ++i) {
        if (ivs[i].at_risk == 0 || ivs[i].events > ivs[i].at_risk) return -32963;
        uint32_t s = (uint32_t)(ivs[i].at_risk - ivs[i].events);
        __uint128_t g0 = gcd128(s, ivs[i].at_risk);
        __uint128_t s0 = s / g0, n0 = ivs[i].at_risk / g0;
        __uint128_t g1 = gcd128(s0, den), g2 = gcd128(num, n0);
        num = (num / g2) * (s0 / g1);
        den = (den / g1) * (n0 / g2);
    }
    *onum = (uint64_t)num; *oden = (uint64_t)den;
    *oppm = (uint32_t)(((num * 1000000ULL) + (den >> 1U)) / den);
    return 0;
}

static int32_t resample_147_to_160(const int16_t in[147], int16_t out[160]) {
    for (uint32_t m = 0; m < 160U; ++m) {
        uint32_t p = m * 147U, i0 = p / 160U, r = p % 160U, i1 = (i0 + 1U < 147U) ? (i0 + 1U) : 146U;
        int32_t acc = ((int32_t)in[i0] * (int32_t)(160U - r)) + ((int32_t)in[i1] * (int32_t)r);
        out[m] = (int16_t)((acc >= 0) ? ((acc + 80) / 160) : ((acc - 80) / 160));
    }
    return 0;
}

int main(void) {
    km_iv_t ivs[3] = { {30, 100, 10, 0}, {60, 90, 9, 1}, {90, 80, 8, 0} };
    uint64_t num = 0, den = 0; uint32_t ppm = 0;
    if (km_exact(ivs, 3, 4, 100, 500, 1, &num, &den, &ppm) != 0 || num != 729 || den != 1000 || ppm != 729000) return 1;
    if (km_exact(ivs, 3, 6, 100, 500, 1, &num, &den, &ppm) != -32964) return 2;
    if (km_exact(ivs, 3, 4, 100, 500, 0, &num, &den, &ppm) != -32965) return 3;

    int16_t in147[147], out160[160];
    for (int i = 0; i < 147; ++i) in147[i] = (int16_t)(i * 100 - 7000);
    resample_147_to_160(in147, out160);
    if (out160[0] != -7000 || out160[159] < 7000) return 4;

    printf("CLINICAL_OS_AV_COURTS187_189_PASS km_exact=%llu/%llu(%u_ppm) dsmb_trap=-32964 part11_trap=-32965 flick_resample=147->160 float_opcodes=0\n",
           (unsigned long long)num, (unsigned long long)den, ppm);
    return 0;
}
