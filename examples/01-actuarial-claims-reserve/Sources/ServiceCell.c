#include <stdint.h>
uint32_t affy_eval_turn(uint32_t seq, uint32_t exposure_cents, uint16_t hazard_bps, int16_t surge_cm, uint32_t *out_digest) {
    uint64_t clamped = (hazard_bps > 10000U) ? 10000ULL : (uint64_t)hazard_bps;
    uint64_t boost = (surge_cm > 0) ? ((uint64_t)surge_cm * 12ULL) : 0ULL;
    uint64_t eff = clamped + boost;
    if (eff > 10000ULL) eff = 10000ULL;
    uint64_t res = ((uint64_t)exposure_cents * eff + 5000ULL) / 10000ULL;
    uint32_t out = (res > 0xFFFFFFFFULL) ? 0xFFFFFFFFU : (uint32_t)res;
    uint32_t h = (0x811C9DC5U ^ seq ^ 0x4E414943U ^ out ^ (uint32_t)eff) * 0x01000193U;
    if (out_digest) *out_digest = h ? h : 1U;
    return out;
}
