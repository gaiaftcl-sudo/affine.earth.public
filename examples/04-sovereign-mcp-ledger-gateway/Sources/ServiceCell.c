#include <stdint.h>
uint32_t affy_eval_turn(uint32_t seq, uint32_t debit_cents, uint16_t credit_dollars, int16_t tol, uint32_t *out_digest) {
    uint32_t credit_cents = (uint32_t)credit_dollars * 100U;
    uint32_t ok = (debit_cents == credit_cents && tol == 0) ? debit_cents : 0U;
    uint32_t h = (0x811C9DC5U ^ seq ^ debit_cents ^ credit_cents) * 0x01000193U;
    if (out_digest) *out_digest = h ? h : 1U;
    return ok;
}
