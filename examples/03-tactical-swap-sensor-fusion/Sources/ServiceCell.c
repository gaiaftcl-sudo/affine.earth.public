#include <stdint.h>
uint32_t affy_eval_turn(uint32_t seq, uint32_t flicks_lo, uint16_t mode, int16_t delta_u, uint32_t *out_digest) {
    (void)flicks_lo; (void)mode;
    int64_t u = (int64_t)delta_u;
    int64_t denom = 256LL + u * u;
    int64_t q0 = 256LL - u * u;
    uint32_t h = (0x811C9DC5U ^ seq ^ (uint32_t)denom ^ (uint32_t)q0) * 0x01000193U;
    if (out_digest) *out_digest = h ? h : 1U;
    return (uint32_t)denom;
}
