// Sources/CAffineGitVFS/affine_m8lf_splat_swar.c
// SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
// Zero-Float, Zero-Hold `.m8lf` 64-Byte-Aligned SoA Light-Field & Integer Gaussian Splat LLVM Rasterizer (Court #144)
// Compile: clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror -c affine_m8lf_splat_swar.c

#include "affine_m8lf_splat_swar.h"

#include <string.h>

static const uint16_t EXP2_NEG_KNOTS17[17] = {
    256U, 245U, 235U, 225U, 215U, 206U, 197U, 189U,
    181U, 173U, 166U, 159U, 152U, 146U, 140U, 134U, 128U
};

static inline uint32_t m8lf_fast_exp_neg_q8(uint32_t power_q8) {
    if (power_q8 >= M8LF_MAX_POWER_Q8) {
        return 0U;
    }
    uint32_t x_log2_q8 = (power_q8 * 369U) >> 8U;
    uint32_t int_shift = x_log2_q8 >> 8U;
    if (int_shift >= 12U) {
        return 0U;
    }
    uint32_t frac8     = x_log2_q8 & 0xFFU;
    uint32_t seg       = frac8 >> 4U;
    uint32_t rem4      = frac8 & 0x0FU;
    uint32_t y0        = EXP2_NEG_KNOTS17[seg];
    uint32_t y1        = EXP2_NEG_KNOTS17[seg + 1U];
    uint32_t interp256 = y0 - (((y0 - y1) * rem4) >> 4U);
    return interp256 >> int_shift;
}

uint32_t m8lf_fast_exp_neg_q8_eval(uint32_t power_q8) {
    return m8lf_fast_exp_neg_q8(power_q8);
}

int32_t m8lf_validate_extent_soa_alignment(const uint8_t *slab_base, size_t slab_bytes) {
    if (!slab_base || slab_bytes < sizeof(m8lf_extent_hdr_64b_t)) {
        return M8_GATE_32821_M8LF_ALIGN;
    }
    if (((uintptr_t)slab_base & (M8LF_CACHELINE_BYTES - 1UL)) != 0UL) {
        return M8_GATE_32821_M8LF_ALIGN;
    }

    const m8lf_extent_hdr_64b_t *hdr = (const m8lf_extent_hdr_64b_t *)slab_base;
    static const uint8_t EXPECTED_MAGIC[8] = { 'M','8','L','F','S','O','A','1' };
    for (size_t i = 0U; i < 8U; ++i) {
        if (hdr->magic8[i] != EXPECTED_MAGIC[i]) {
            return M8_GATE_32821_M8LF_ALIGN;
        }
    }
    if (hdr->splat_count32 == 0U) {
        return M8_GATE_32821_M8LF_ALIGN;
    }

    const uint32_t offs[5] = {
        hdr->plane_off_pos32, hdr->plane_off_rot32, hdr->plane_off_scale32,
        hdr->plane_off_sh32,  hdr->plane_off_rig32
    };
    for (int i = 0; i < 5; ++i) {
        if ((offs[i] & 63U) != 0U || (size_t)offs[i] >= slab_bytes) {
            return M8_GATE_32821_M8LF_ALIGN;
        }
    }
    return 0;
}

uint32_t m8lf_eval_sh_deg1_q8_to_bgra8(
    const int16_t sh_r4[4],
    const int16_t sh_g4[4],
    const int16_t sh_b4[4],
    int32_t       vx_q8,
    int32_t       vy_q8,
    int32_t       vz_q8
) {
    int32_t r = 128 + (((int32_t)sh_r4[0] * 72) >> 8)
              + (((-(int32_t)sh_r4[1] * vy_q8 + (int32_t)sh_r4[2] * vz_q8 - (int32_t)sh_r4[3] * vx_q8) * 125) >> 16);
    int32_t g = 128 + (((int32_t)sh_g4[0] * 72) >> 8)
              + (((-(int32_t)sh_g4[1] * vy_q8 + (int32_t)sh_g4[2] * vz_q8 - (int32_t)sh_g4[3] * vx_q8) * 125) >> 16);
    int32_t b = 128 + (((int32_t)sh_b4[0] * 72) >> 8)
              + (((-(int32_t)sh_b4[1] * vy_q8 + (int32_t)sh_b4[2] * vz_q8 - (int32_t)sh_b4[3] * vx_q8) * 125) >> 16);

    uint32_t rc = (r < 0) ? 0U : ((r > 255) ? 255U : (uint32_t)r);
    uint32_t gc = (g < 0) ? 0U : ((g > 255) ? 255U : (uint32_t)g);
    uint32_t bc = (b < 0) ? 0U : ((b > 255) ? 255U : (uint32_t)b);
    return bc | (gc << 8U) | (rc << 16U) | 0xFF000000U;
}

int32_t m8lf_radix_sort_tile_depth_keys(
    m8lf_tile_sort_key64_t * __restrict keys_inout,
    m8lf_tile_sort_key64_t * __restrict scratch_buf,
    uint32_t                            count,
    uint32_t                            num_tiles,
    uint32_t               * __restrict out_tile_beg,
    uint32_t               * __restrict out_tile_end
) {
    if (!keys_inout || !scratch_buf || !out_tile_beg || !out_tile_end) {
        return M8_GATE_32822_M8LF_SORT;
    }
    for (uint32_t t = 0U; t < num_tiles; ++t) {
        out_tile_beg[t] = 0U;
        out_tile_end[t] = 0U;
    }
    if (count == 0U) {
        return 0;
    }

    m8lf_tile_sort_key64_t *src = keys_inout;
    m8lf_tile_sort_key64_t *dst = scratch_buf;

    for (uint32_t pass = 0U; pass < 4U; ++pass) {
        uint32_t shift = 32U + (pass * 8U);
        uint32_t hist[256];
        for (uint32_t b = 0U; b < 256U; ++b) {
            hist[b] = 0U;
        }
        for (uint32_t i = 0U; i < count; ++i) {
            uint32_t bucket = (uint32_t)((src[i] >> shift) & 0xFFULL);
            hist[bucket]++;
        }
        uint32_t sum = 0U;
        for (uint32_t b = 0U; b < 256U; ++b) {
            uint32_t c = hist[b];
            hist[b] = sum;
            sum += c;
        }
        for (uint32_t i = 0U; i < count; ++i) {
            uint64_t kv     = src[i];
            uint32_t bucket = (uint32_t)((kv >> shift) & 0xFFULL);
            dst[hist[bucket]++] = kv;
        }
        m8lf_tile_sort_key64_t *tmp = src;
        src = dst;
        dst = tmp;
    }

    uint32_t prev_tile = 0xFFFFFFFFU;
    for (uint32_t i = 0U; i < count; ++i) {
        uint32_t tid = (uint32_t)(keys_inout[i] >> 48U);
        if (tid >= num_tiles) {
            return M8_GATE_32822_M8LF_SORT;
        }
        if (tid != prev_tile) {
            if (prev_tile != 0xFFFFFFFFU) {
                out_tile_end[prev_tile] = i;
            }
            out_tile_beg[tid] = i;
            prev_tile = tid;
        }
    }
    if (prev_tile != 0xFFFFFFFFU) {
        out_tile_end[prev_tile] = count;
    }
    return 0;
}

int32_t m8lf_rasterize_tile_16x16_swar(
    uint32_t                         * __restrict tile_out_bgra_16x16,
    const uint32_t                   * __restrict bg_stage_tile_16x16,
    const m8lf_projected_splat_2d_t  * __restrict splats_2d,
    const m8lf_tile_sort_key64_t     * __restrict sorted_keys,
    uint32_t                                      key_beg,
    uint32_t                                      key_end,
    int32_t                                       tile_origin_x,
    int32_t                                       tile_origin_y
) {
    if (!tile_out_bgra_16x16 || !bg_stage_tile_16x16 || !splats_2d || !sorted_keys) {
        return M8_GATE_32821_M8LF_ALIGN;
    }

    const uint64_t MASK = 0x00FF00FF00FF00FFULL;

    for (uint32_t py = 0U; py < M8LF_TILE_DIM; ++py) {
        int32_t y_screen = tile_origin_y + (int32_t)py;

        for (uint32_t px = 0U; px < M8LF_TILE_DIM; px += 2U) {
            int32_t x0 = tile_origin_x + (int32_t)px;
            int32_t x1 = x0 + 1;

            uint32_t T0 = 256U, T1 = 256U;
            uint64_t acc_lo = 0ULL;
            uint64_t acc_hi = 0ULL;

            for (uint32_t k = key_beg; k < key_end; ++k) {
                if ((T0 | T1) < 4U) {
                    break;
                }
                uint32_t s_idx = (uint32_t)(sorted_keys[k] & 0xFFFFFFFFULL);
                const m8lf_projected_splat_2d_t *sp = &splats_2d[s_idx];

                int32_t dy  = y_screen - sp->cy_px;
                int32_t dx0 = x0 - sp->cx_px;
                int32_t dx1 = x1 - sp->cx_px;

                int32_t dy_c  = sp->conic_c_q8 * dy * dy;
                int32_t dy_2b = 2 * sp->conic_b_q8 * dy;

                int32_t p0_q8 = (sp->conic_a_q8 * dx0 * dx0) + (dy_2b * dx0) + dy_c;
                int32_t p1_q8 = (sp->conic_a_q8 * dx1 * dx1) + (dy_2b * dx1) + dy_c;

                uint32_t g0 = (p0_q8 >= 0) ? m8lf_fast_exp_neg_q8((uint32_t)p0_q8) : 0U;
                uint32_t g1 = (p1_q8 >= 0) ? m8lf_fast_exp_neg_q8((uint32_t)p1_q8) : 0U;
                if ((g0 | g1) == 0U) {
                    continue;
                }

                uint32_t a0 = ((uint32_t)sp->opacity_u9 * g0) >> 8U;
                uint32_t a1 = ((uint32_t)sp->opacity_u9 * g1) >> 8U;

                uint32_t w0 = (T0 * a0) >> 8U;
                uint32_t w1 = (T1 * a1) >> 8U;

                uint64_t col32  = (uint64_t)sp->color_bgra8;
                uint64_t c_lo0  = col32 & 0x00FF00FFULL;
                uint64_t c_hi0  = (col32 >> 8U) & 0x00FF00FFULL;
                uint64_t w64_lo = (c_lo0 * (uint64_t)w0) | ((c_lo0 * (uint64_t)w1) << 32U);
                uint64_t w64_hi = (c_hi0 * (uint64_t)w0) | ((c_hi0 * (uint64_t)w1) << 32U);

                acc_lo += w64_lo;
                acc_hi += w64_hi;

                T0 = (T0 * (256U - a0)) >> 8U;
                T1 = (T1 * (256U - a1)) >> 8U;
            }

            uint32_t idx = (py * M8LF_TILE_DIM) + px;
            uint64_t bg0 = (uint64_t)bg_stage_tile_16x16[idx];
            uint64_t bg1 = (uint64_t)bg_stage_tile_16x16[idx + 1U];
            uint64_t bg0_lo = (bg0 & 0x00FF00FFULL) * (uint64_t)T0;
            uint64_t bg1_lo = (bg1 & 0x00FF00FFULL) * (uint64_t)T1;
            uint64_t bg0_hi = ((bg0 >> 8U) & 0x00FF00FFULL) * (uint64_t)T0;
            uint64_t bg1_hi = ((bg1 >> 8U) & 0x00FF00FFULL) * (uint64_t)T1;

            uint64_t fin_lo = ((acc_lo + (bg0_lo | (bg1_lo << 32U))) >> 8U) & MASK;
            uint64_t fin_hi = (acc_hi + (bg0_hi | (bg1_hi << 32U))) & ~MASK;
            uint64_t fin_pair = fin_lo | fin_hi | 0xFF000000FF000000ULL;

            tile_out_bgra_16x16[idx]      = (uint32_t)(fin_pair & 0xFFFFFFFFULL);
            tile_out_bgra_16x16[idx + 1U] = (uint32_t)(fin_pair >> 32U);
        }
    }
    return 0;
}
