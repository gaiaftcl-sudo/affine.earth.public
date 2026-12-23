#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror projective_ai_os_study135_verify.c -o /tmp/projective_study135
FP=0
if command -v otool >/dev/null 2>&1; then
  FP=$(otool -tv /tmp/projective_study135 | grep -cE '\b(fadd|fsub|fmul|fdiv|fcmp|fcvt|scvtf|ucvtf|fmov|fsqrt)\b' || true)
elif command -v objdump >/dev/null 2>&1; then
  FP=$(objdump -d /tmp/projective_study135 | grep -cE '\b(fadd|fsub|fmul|fdiv|addss|addsd|mulss|mulsd|xmm[0-9]+)\b' || true)
fi
echo "ARITH_FLOAT_OPCODES=$FP"
test "$FP" = "0"
/tmp/projective_study135
echo "STARTER_10_PROJECTIVE_AI_OS_STUDY135_VERIFIED: 3/3 PASS"
