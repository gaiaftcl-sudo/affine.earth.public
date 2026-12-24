#!/bin/sh
# SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
# 10-Second Cross-Platform Zero-Float M8 Game Lockstep Reproducer
set -eu
clang -std=c11 -O3 -mgeneral-regs-only -I. verify_cross_isa_zero_float_game_lockstep.c -o verify_m8_lockstep
./verify_m8_lockstep
