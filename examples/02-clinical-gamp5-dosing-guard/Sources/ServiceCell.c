#include <stdint.h>
uint32_t affy_eval_turn(uint32_t seq, uint32_t base_dose_mcg, uint16_t flags, int16_t egfr, uint32_t *out_digest) {
    (void)flags;
    if (egfr < 15) {
        uint32_t h = (0x811C9DC5U ^ seq ^ 0xDEAD0015U) * 0x01000193U;
        if (out_digest) *out_digest = h ? h : 1U;
        return 0U;
    }
    uint64_t pct = (egfr >= 60) ? 100ULL : (uint64_t)((egfr * 100) / 60);
    uint32_t adj = (uint32_t)(((uint64_t)base_dose_mcg * pct) / 100ULL);
    uint32_t h = (0x811C9DC5U ^ seq ^ adj ^ (uint32_t)pct) * 0x01000193U;
    if (out_digest) *out_digest = h ? h : 1U;
    return adj;
}
