# Starter #21: `vQbit` Virtual-GPU 16x16 L1D Tile Rasterizer & Early-Z Benchmark (`Courts #221–#223`)

Demonstrates Affine OS's zero-float (`ARITH_FLOAT_OPCODES == 0`, `-mgeneral-regs-only`) `1.5 KiB` L1D-resident `16×16` integer Pineda `Q4` triangle rasterizer with 1-cycle `Z16` Early-Z occlusion culling and universal `8×8 -> 16×16` zero-hallucination L1 super-resolution.

## Build & Verify (`3/3 PASS`)
```bash
clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror main.c -o bench_vgpu
./bench_vgpu
```
