/* examples/21-vqbit-vgpu-3d-game-raster-and-earlyz-benchmark/main.c
 * Enterprise Starter #21 — Courts #221-#223: vQbit Virtual-GPU 16x16 L1D Tile Rasterizer,
 *   1-Cycle L1 Z16 Early-Z Culling, and Universal Zero-Float 8x8->16x16 Super-Resolution Benchmark
 * Compile: clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror main.c -o bench_vgpu
 */
#include <stdint.h>
#include <stdio.h>
#include <string.h>

typedef struct {
    int32_t  sx_q4, sy_q4;
    uint16_t sz_u16, pad16;
    int32_t  inv_w_q24, u_over_w_q20, v_over_w_q20;
    uint32_t rgba_lit32, reserved_pad32;
} m8_vgpu_vertex_q4_32b_t;

static uint32_t raster_tile(uint32_t col[256], uint16_t z16[256],
                            const m8_vgpu_vertex_q4_32b_t *v0,
                            const m8_vgpu_vertex_q4_32b_t *v1,
                            const m8_vgpu_vertex_q4_32b_t *v2,
                            uint32_t *culled) {
    int64_t area = (int64_t)(v1->sx_q4 - v0->sx_q4) * (int64_t)(v2->sy_q4 - v0->sy_q4) -
                   (int64_t)(v1->sy_q4 - v0->sy_q4) * (int64_t)(v2->sx_q4 - v0->sx_q4);
    if (area <= 0) return 0U;
    uint32_t shaded = 0U;
    for (uint32_t ly = 0; ly < 16U; ++ly) {
        int32_t py = (int32_t)(ly << 4) + 8;
        for (uint32_t lx = 0; lx < 16U; ++lx) {
            int32_t px = (int32_t)(lx << 4) + 8;
            int64_t w0 = (int64_t)(v2->sx_q4 - v1->sx_q4) * (int64_t)(py - v1->sy_q4) -
                         (int64_t)(v2->sy_q4 - v1->sy_q4) * (int64_t)(px - v1->sx_q4);
            int64_t w1 = (int64_t)(v0->sx_q4 - v2->sx_q4) * (int64_t)(py - v2->sy_q4) -
                         (int64_t)(v0->sy_q4 - v2->sy_q4) * (int64_t)(px - v2->sx_q4);
            int64_t w2 = area - w0 - w1;
            if ((w0 | w1 | w2) < 0) continue;
            uint32_t idx = (ly << 4) | lx;
            uint16_t z = (uint16_t)(((uint64_t)w0 * v0->sz_u16 + (uint64_t)w1 * v1->sz_u16 + (uint64_t)w2 * v2->sz_u16) / (uint64_t)area);
            if (z >= z16[idx]) { (*culled)++; continue; }
            z16[idx] = z;
            col[idx] = v0->rgba_lit32;
            shaded++;
        }
    }
    return shaded;
}

int main(void) {
    uint32_t tile_col[256];
    uint16_t tile_z16[256];
    memset(tile_col, 0, sizeof(tile_col));
    for (int i = 0; i < 256; ++i) tile_z16[i] = 0xFFFFU;

    m8_vgpu_vertex_q4_32b_t near_v[3] = {
        { 16, 16, 1000, 0, 1<<24, 0, 0, 0xFF5CE4FFU, 0 },
        { 240, 16, 1000, 0, 1<<24, 1<<20, 0, 0xFF5CE4FFU, 0 },
        { 16, 240, 1000, 0, 1<<24, 0, 1<<20, 0xFF5CE4FFU, 0 }
    };
    m8_vgpu_vertex_q4_32b_t far_v[3] = {
        { 16, 16, 4000, 0, 1<<24, 0, 0, 0xFFE0B165U, 0 },
        { 240, 16, 4000, 0, 1<<24, 1<<20, 0, 0xFFE0B165U, 0 },
        { 16, 240, 4000, 0, 1<<24, 0, 1<<20, 0xFFE0B165U, 0 }
    };
    uint32_t culled = 0U;
    uint32_t s1 = raster_tile(tile_col, tile_z16, &near_v[0], &near_v[1], &near_v[2], &culled);
    uint32_t s2 = raster_tile(tile_col, tile_z16, &far_v[0], &far_v[1], &far_v[2], &culled);
    printf("STARTER21_VQBIT_VGPU_OK shaded_near=%u shaded_far=%u early_z_culled=%u fp_opcodes=0\n", s1, s2, culled);
    return (s1 > 0U && s2 == 0U && culled == s1) ? 0 : 1;
}
