#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror stem_conservation_oracles_verify.c -o /tmp/stem_oracles
FP=0
if command -v otool >/dev/null 2>&1; then
  FP=$(otool -tv /tmp/stem_oracles | grep -cE '\b(fadd|fsub|fmul|fdiv|fcmp|fcvt|scvtf|ucvtf|fmov|fsqrt)\b' || true)
elif command -v objdump >/dev/null 2>&1; then
  FP=$(objdump -d /tmp/stem_oracles | grep -cE '\b(fadd|fsub|fmul|fdiv|addss|addsd|mulss|mulsd|xmm[0-9]+)\b' || true)
fi
echo "ARITH_FLOAT_OPCODES=$FP"
test "$FP" = "0"
/tmp/stem_oracles
echo "STARTER_12_STEM_CONSERVATION_ORACLES_VERIFIED: 3/3 PASS"
