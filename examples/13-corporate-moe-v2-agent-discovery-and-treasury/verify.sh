#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror corporate_moe_v2_verify.c -o /tmp/corp_v2_verify
FP=0
if command -v otool >/dev/null 2>&1; then
  FP=$(otool -tv /tmp/corp_v2_verify | grep -cE '\b(fadd|fsub|fmul|fdiv|fcmp|fcvt|scvtf|ucvtf|fmov|fsqrt)\b' || true)
elif command -v objdump >/dev/null 2>&1; then
  FP=$(objdump -d /tmp/corp_v2_verify | grep -cE '\b(fadd|fsub|fmul|fdiv|addss|addsd|mulss|mulsd|xmm[0-9]+)\b' || true)
fi
echo "ARITH_FLOAT_OPCODES=$FP"
test "$FP" = "0"
/tmp/corp_v2_verify
echo "STARTER_13_CORPORATE_MOE_V2_200COURTS_VERIFIED: 3/3 PASS"
