#!/bin/sh
set -eu
clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror verify.c -o verify_bin && ./verify_bin && rm -f verify_bin
