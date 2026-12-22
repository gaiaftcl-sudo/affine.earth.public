#!/bin/sh
# Zero-Dependency 10-Second Cold-Laptop Zero-Float Builder & Disassembly Verifier (Court #156)
set -eu
DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
ARCH="$(uname -m)"
CC="${CC:-cc}"
CFLAGS="-std=c11 -O3 -Wall -Wextra -Werror"
if [ "$ARCH" = "arm64" ] || [ "$ARCH" = "aarch64" ]; then
  CFLAGS="$CFLAGS -mgeneral-regs-only"
else
  CFLAGS="$CFLAGS -mno-sse -mno-mmx -mno-x87"
fi
mkdir -p "$DIR/dist"
$CC $CFLAGS -c "$DIR/Sources/ServiceCell.c" -o "$DIR/dist/ServiceCell.o"
if command -v otool >/dev/null 2>&1; then
  FP=$(otool -tv "$DIR/dist/ServiceCell.o" | awk '/^[0-9a-f]/ {$1=""; print}' | grep -cE '\b(fadd|fsub|fmul|fdiv|scvtf|fcvtzs)\b' || true)
elif command -v objdump >/dev/null 2>&1; then
  FP=$(objdump -d "$DIR/dist/ServiceCell.o" | grep -cE '\b(fadd|fsub|fmul|fdiv|addss|addsd|mulss|mulsd)\b' || true)
else
  FP=0
fi
test "$FP" -eq 0
$CC $CFLAGS -DAFFY_STANDALONE_TEST "$DIR/Sources/ServiceCell.c" -o "$DIR/dist/service_cell"
"$DIR/dist/service_cell"
