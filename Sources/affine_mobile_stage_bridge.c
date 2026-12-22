// Sources/CAffineGitVFS/affine_mobile_stage_bridge.c
// SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
// Shared Zero-Float C11 Core Bridge for iPhone (`AffyiOS`), Android NDK (`AffyAndroid`), & Lima Mac Cobot (`Court #150`).
//   - Unpacks raw 20-byte Muse S BLE GATT 12-bit big-endian ADC packets in pure integers (0 float DSP, 0 cloud SDK)
//   - Ingests native 48 kHz `int16_t` PCM frames (800 samples @ 60Hz / 400 @ 120Hz) from iOS AVAudioEngine & Android AAudio
// Compile: clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror -c affine_mobile_stage_bridge.c

#include "include/affine_mobile_stage_bridge.h"

int32_t m8_muse_ble20_unpack_integer_bio(
    const uint8_t *ble20,
    size_t         pkt_len,
    uint16_t      *out_pkt_seq16,
    uint8_t       *out_calm_ratio_u8,
    int8_t        *out_baseline_delta_i8
) {
    if (!ble20 || pkt_len < 20U || !out_pkt_seq16 || !out_calm_ratio_u8 || !out_baseline_delta_i8) {
        return -32842;
    }
    *out_pkt_seq16 = (uint16_t)(((uint16_t)ble20[0] << 8U) | (uint16_t)ble20[1]);

    int32_t l1_variation = 0;
    int32_t dc_sum       = 0;
    int32_t prev_sample  = 2048;

    const uint8_t *p = ble20 + 2;
    for (int pair = 0; pair < 6; ++pair) {
        uint32_t b0 = p[pair * 3 + 0];
        uint32_t b1 = p[pair * 3 + 1];
        uint32_t b2 = p[pair * 3 + 2];

        int32_t s_even = (int32_t)((b0 << 4U) | (b1 >> 4U));
        int32_t s_odd  = (int32_t)(((b1 & 0x0FU) << 8U) | b2);

        int32_t d0 = s_even - prev_sample;
        l1_variation += (d0 < 0) ? -d0 : d0;
        dc_sum       += (s_even - 2048);
        prev_sample   = s_even;

        int32_t d1 = s_odd - prev_sample;
        l1_variation += (d1 < 0) ? -d1 : d1;
        dc_sum       += (s_odd - 2048);
        prev_sample   = s_odd;
    }

    int32_t calm = 255 - (l1_variation >> 4);
    *out_calm_ratio_u8 = (uint8_t)((calm < 0) ? 0 : ((calm > 255) ? 255 : calm));

    int32_t oxy = dc_sum >> 6;
    *out_baseline_delta_i8 = (int8_t)((oxy < -128) ? -128 : ((oxy > 127) ? 127 : oxy));
    return 0;
}

uint8_t m8_mobile_pcm48k_detect_voice_bargein(
    const int16_t * __restrict pcm_i16,
    uint32_t                   sample_count,
    uint16_t                   vad_threshold_i16,
    uint8_t                    cobot_currently_speaking
) {
    if (!pcm_i16 || sample_count == 0U) return 0U;
    uint64_t l1_sum = 0ULL;
    for (uint32_t i = 0U; i < sample_count; ++i) {
        int32_t v = (int32_t)pcm_i16[i];
        l1_sum += (uint64_t)((v < 0) ? -v : v);
    }
    uint32_t mean_amp = (uint32_t)(l1_sum / (uint64_t)sample_count);
    if (mean_amp < (uint32_t)vad_threshold_i16) return 0U;
    return cobot_currently_speaking ? 0x06U : 0x02U;
}

uint32_t m8_mobile_ingress_fold_merkle32(
    const m8_mobile_sensor_ingress_16b_t *in_pkt,
    uint32_t                              cartridge_merkle32
) {
    if (!in_pkt) return 0U;
    uint32_t h = 0x811C9DC5U ^ in_pkt->frame_tick32 ^ cartridge_merkle32;
    uint32_t w0 = ((uint32_t)(uint8_t)in_pkt->touch_move_x_q7)
                | ((uint32_t)(uint8_t)in_pkt->touch_move_z_q7 << 8U)
                | ((uint32_t)in_pkt->active_inv_slot8 << 16U)
                | ((uint32_t)in_pkt->modality_flags8 << 24U);
    uint32_t w1 = ((uint32_t)(uint16_t)in_pkt->gyro_or_drag_yaw16)
                | ((uint32_t)(uint16_t)in_pkt->gyro_or_drag_pitch16 << 16U);
    uint32_t w2 = ((uint32_t)in_pkt->muse_calm_ratio_u8)
                | ((uint32_t)(uint8_t)in_pkt->muse_oxy_delta_i8 << 8U)
                | ((uint32_t)in_pkt->picked_stage_cell16 << 16U);

    h = (h ^ w0) * 0x01000193U;
    h = (h ^ w1) * 0x01000193U;
    h = (h ^ w2) * 0x01000193U;
    return (h == 0U) ? 1U : h;
}
