#!/bin/sh
set -eu
clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror mstar_vfs_verify.c -o mstar_vfs_verify
./mstar_vfs_verify
rm -f mstar_vfs_verify
