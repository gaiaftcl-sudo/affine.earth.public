// Sources/CAffineGitVFS/include/affine_mobile_stage_bridge.h
// SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
// Shared Zero-Float C11 Mobile & Lima Bridge (`AffyiOS` + `AffyAndroid` NDK + Lima Ring-0 Mac Cobot).

#ifndef AFFINE_MOBILE_STAGE_BRIDGE_H
#define AFFINE_MOBILE_STAGE_BRIDGE_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

#define M8_FLICKS_PER_60HZ   11760000ULL
#define M8_FLICKS_PER_120HZ   5880000ULL
#define M8_PCM48K_60HZ_LEN        800U

typedef struct {
    uint32_t frame_tick32;
    int8_t   touch_move_x_q7;      // -127 .. +127 virtual thumbstick / pan X
    int8_t   touch_move_z_q7;      // -127 .. +127 virtual thumbstick / pan Z
    int16_t  gyro_or_drag_yaw16;   // Quantized angular delta -> S^4 stereographic rotor
    int16_t  gyro_or_drag_pitch16;
    uint8_t  active_inv_slot8;     // 0..7 selected `.m8inv` item slot
    uint8_t  modality_flags8;      // Bit0: tapDeploy, Bit1: pcmVoiceActive, Bit2: bargeInCut, Bit3: museBleValid
    uint8_t  muse_calm_ratio_u8;   // Pure integer 12-bit ADC envelope ratio (0..255, 0 float FFT)
    int8_t   muse_oxy_delta_i8;    // Quantized optical PPG/fNIRS delta (-128..+127)
    uint16_t picked_stage_cell16;  // 0 .. 65535
} m8_mobile_sensor_ingress_16b_t;

_Static_assert(sizeof(m8_mobile_sensor_ingress_16b_t) == 16UL, "Mobile ingress packet must be exact 16 B");

int32_t m8_muse_ble20_unpack_integer_bio(
    const uint8_t *ble20,
    size_t         pkt_len,
    uint16_t      *out_pkt_seq16,
    uint8_t       *out_calm_ratio_u8,
    int8_t        *out_baseline_delta_i8
);

uint8_t m8_mobile_pcm48k_detect_voice_bargein(
    const int16_t *pcm_i16,
    uint32_t       sample_count,
    uint16_t       vad_threshold_i16,
    uint8_t        cobot_currently_speaking
);

uint32_t m8_mobile_ingress_fold_merkle32(
    const m8_mobile_sensor_ingress_16b_t *in_pkt,
    uint32_t                              cartridge_merkle32
);

#ifdef __cplusplus
}
#endif

#endif // AFFINE_MOBILE_STAGE_BRIDGE_H
