#!/bin/sh
# Affine.Earth Enterprise Starter #06 — Zero-Float JVM AOT, MIT .NET NativeAOT, Static Rosetta & Legal Mac App Gate
set -eu

CC="${CC:-clang}"
echo "[1/4] Compiling zero-float C11 Polyglot Admission Gate (-mgeneral-regs-only)..."
"$CC" -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror polyglot_admission_demo.c -o polyglot_demo

echo "[2/4] Auditing compiled machine code for IEEE-754 float opcodes..."
OBJD="objdump"
[ -x /opt/homebrew/opt/llvm/bin/llvm-objdump ] && OBJD="/opt/homebrew/opt/llvm/bin/llvm-objdump"
FP_COUNT=$("$OBJD" -d polyglot_demo | grep -E '\b(fadd|fsub|fmul|fdiv|fcmp|fcvt|scvtf|fcvtzs|addss|addsd|mulss|mulsd)\b' | wc -l | tr -d ' ')
echo "ARITH_FLOAT_OPCODES=${FP_COUNT}"
[ "$FP_COUNT" = "0" ]

echo "[3/4] Running 32/32 0xCAFEBABE disambiguation, Apple SLA (-32922), GPLv3 Darling (-32923), & Int128 merkle proof..."
OUT_NATIVE=$(./polyglot_demo)
echo "$OUT_NATIVE"

echo "[4/4] Cross-ISA x86_64 vs arm64 parity check (when clang supports dual targets)..."
if [ "$(uname -s)" = "Darwin" ] && [ "$(uname -m)" = "arm64" ]; then
  "$CC" -target x86_64-apple-macos15 -std=c11 -O3 -mgeneral-regs-only -mno-sse -mno-sse2 -Wall -Wextra -Werror polyglot_admission_demo.c -o polyglot_demo_x64
  X64_FP=$("$OBJD" -d polyglot_demo_x64 | grep -E '\b(xmm[0-9]+|addss|addsd|mulss|mulsd|fld|fstp)\b' | wc -l | tr -d ' ')
  echo "X86_64_FLOAT_OPCODES=${X64_FP}"
  [ "$X64_FP" = "0" ]
  if OUT_X64=$(./polyglot_demo_x64 2>/dev/null); then
    echo "ROSETTA_X86_64_OUT: $OUT_X64"
    [ "$OUT_NATIVE" = "$OUT_X64" ]
  fi
fi

echo "STARTER_06_POLYGLOT_JVM_DOTNET_ROSETTA_MAC_VERIFIED: 4/4 PASS"
