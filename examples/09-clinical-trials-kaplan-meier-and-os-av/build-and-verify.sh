#!/bin/sh
# Affine.Earth Enterprise Starter #09 — Courts #187-#189 (Ring-0 OS-AV & Exact Rational Clinical Trials Kaplan-Meier)
set -eu

CC="${CC:-clang}"
echo "[1/3] Compiling zero-float C11 Clinical Trials & OS-AV Engine (-mgeneral-regs-only)..."
"$CC" -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror clinical_and_av_demo.c -o clinical_av_demo

echo "[2/3] Auditing compiled machine code for IEEE-754 float opcodes..."
OBJD="objdump"
[ -x /opt/homebrew/opt/llvm/bin/llvm-objdump ] && OBJD="/opt/homebrew/opt/llvm/bin/llvm-objdump"
FP_COUNT=$("$OBJD" -d clinical_av_demo | grep -E '\b(fadd|fsub|fmul|fdiv|fcmp|fcvt|scvtf|fcvtzs|addss|addsd|mulss|mulsd)\b' | wc -l | tr -d ' ')
echo "ARITH_FLOAT_OPCODES=${FP_COUNT}"
[ "$FP_COUNT" = "0" ]

echo "[3/3] Running Exact Rational Kaplan-Meier (729/1000), DSMB (-32964), 21 CFR Part 11 (-32965), & 147:160 Flicks Resampler..."
./clinical_av_demo
echo "STARTER_09_CLINICAL_TRIALS_AND_OS_AV_VERIFIED: 3/3 PASS"
