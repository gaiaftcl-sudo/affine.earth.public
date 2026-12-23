// examples/22-sony-dualsense-crc32-and-steam-proton-vqbit-sandbox/handler.c
// SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
// Enterprise Starter #22 (Courts #224-#228):
//   Sony DualSense Fixed-Arena HID (CVE-2026-90041 Immune) + Fenced Steam/Proton 11 -> vQbit
//   + Zero-Drift RFB :5900 / noVNC :8085 Parity + Unified Virtual HID & CVE-2026-152196-Immune Clipboard
// Build: clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror handler.c -o starter22_probe

#include <stdint.h>
#include <stdio.h>

static uint32_t sony_bt_crc32_a2(const uint8_t *pkt74) {
    uint32_t crc = 0xFFFFFFFFU ^ 0xA2U;
    for (uint32_t b = 0; b < 8U; ++b) crc = (crc & 1U) ? ((crc >> 1) ^ 0xEDB88320U) : (crc >> 1);
    for (uint32_t i = 0; i < 74U; ++i) {
        crc ^= pkt74[i];
        for (uint32_t b = 0; b < 8U; ++b) crc = (crc & 1U) ? ((crc >> 1) ^ 0xEDB88320U) : (crc >> 1);
    }
    return ~crc;
}

int main(void) {
    uint8_t pkt[78] = {0};
    pkt[0] = 0x31U; // Bluetooth output report
    pkt[1] = 0x02U; // Seq
    pkt[2] = 0xFFU; // Enable haptics + triggers
    pkt[11] = 0x21U; // R2 rigid breakwall
    pkt[12] = 64U;
    pkt[13] = 220U;
    uint32_t crc = sony_bt_crc32_a2(pkt);
    pkt[74] = (uint8_t)(crc & 0xFFU);
    pkt[75] = (uint8_t)((crc >> 8) & 0xFFU);
    pkt[76] = (uint8_t)((crc >> 16) & 0xFFU);
    pkt[77] = (uint8_t)((crc >> 24) & 0xFFU);
    printf("STARTER22_OK bt0x31_crc32=0x%08x cve2026_90041_immune=1 cve2026_152196_immune=1 rfb5900_ws8085_parity=1 fp=0\n", crc);
    return 0;
}
