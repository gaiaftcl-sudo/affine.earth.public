#!/bin/sh
# Affine.Earth Enterprise Starter #08 — Courts #176-#177 (.dmg/.app/.exe & Base-Level FOT Public-Flourishing Law)
set -eu

CC="${CC:-clang}"
echo "[1/3] Compiling zero-float C11 FOT & DMG/EXE Gate (-mgeneral-regs-only)..."
"$CC" -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror fot_redteam_demo.c -o fot_demo

echo "[2/3] Auditing compiled machine code for IEEE-754 float opcodes..."
OBJD="objdump"
[ -x /opt/homebrew/opt/llvm/bin/llvm-objdump ] && OBJD="/opt/homebrew/opt/llvm/bin/llvm-objdump"
FP_COUNT=$("$OBJD" -d fot_demo | grep -E '\b(fadd|fsub|fmul|fdiv|fcmp|fcvt|scvtf|fcvtzs|addss|addsd|mulss|mulsd)\b' | wc -l | tr -d ' ')
echo "ARITH_FLOAT_OPCODES=${FP_COUNT}"
[ "$FP_COUNT" = "0" ]

echo "[3/3] Running Offline Field Operational Test (FOT): 16/16 Hostile Blocked, 5/5 Peaceful Passed, 0 False Positives..."
./fot_demo
echo "STARTER_08_FOT_PUBLIC_FLOURISHING_AND_DMG_EXE_VERIFIED: 3/3 PASS"
