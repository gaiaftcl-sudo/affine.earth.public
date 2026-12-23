#!/bin/sh
# Affine.Earth Enterprise Starter #07 — Apple-Transition Pattern `affy-oahd` + 16 KiB MMU Alignment Proof (Court #175)
set -eu

CC="${CC:-clang}"
echo "[1/3] Compiling zero-float C11 affy-oahd Universal Loader (-mgeneral-regs-only)..."
"$CC" -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror oahd_universal_demo.c -o oahd_demo

echo "[2/3] Auditing compiled machine code for IEEE-754 float opcodes..."
OBJD="objdump"
[ -x /opt/homebrew/opt/llvm/bin/llvm-objdump ] && OBJD="/opt/homebrew/opt/llvm/bin/llvm-objdump"
FP_COUNT=$("$OBJD" -d oahd_demo | grep -E '\b(fadd|fsub|fmul|fdiv|fcmp|fcvt|scvtf|fcvtzs|addss|addsd|mulss|mulsd)\b' | wc -l | tr -d ' ')
echo "ARITH_FLOAT_OPCODES=${FP_COUNT}"
[ "$FP_COUNT" = "0" ]

echo "[3/3] Running Universal Multi-Slice, XPC dlopen (-32925), oahd cache (-32926), 16K MMU (-32927), & FPEN=0 (-32928) proof..."
./oahd_demo
echo "STARTER_07_APPLE_OAHD_UNIVERSAL_16K_VERIFIED: 3/3 PASS"
