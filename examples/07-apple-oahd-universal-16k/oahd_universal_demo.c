// examples/07-apple-oahd-universal-16k/oahd_universal_demo.c
// Affine.Earth Enterprise Starter #07 — Court #175 (Apple-Transition Pattern `affy-oahd`, 16 KiB Alignment & XPC Diode)
// Compile: clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror oahd_universal_demo.c -o oahd_demo

#include <stdint.h>
#include <stdio.h>

#define AFFY_KIND_S4_NATIVE_RING0           1U
#define AFFY_KIND_OAHD_AOT_RING0            2U
#define AFFY_KIND_OUT_OF_PROC_VVM           3U
#define TRAP_OAHD_MIXED_FLOAT_DLOPEN_INPROC (-32925)
#define TRAP_OAHD_RUNTIME_JIT_ON_EVERY_BOOT (-32926)
#define TRAP_OAHD_PAGE_SIZE_16K_MISALIGNED  (-32927)
#define TRAP_OAHD_FPEN0_CONTEXT_BIT_UNSET   (-32928)

typedef struct {
    uint32_t source_cdhash_hi32;
    uint32_t cached_aot_merkle32;
    uint16_t elf_segment_align_kb16;
    uint8_t  available_slices_mask8;
    uint8_t  host_isa_bit8;
    uint8_t  cpu_fpen0_trap_armed8;
    uint8_t  attempted_inproc_float_dlopen8;
    uint16_t aot_lookup_micros16;
} m8_oahd_universal_exec_16b_t;

static int32_t resolve_launch(const m8_oahd_universal_exec_16b_t *req, uint8_t *out_kind) {
    if (!req || !out_kind || req->source_cdhash_hi32 == 0U) return TRAP_OAHD_RUNTIME_JIT_ON_EVERY_BOOT;
    if (req->attempted_inproc_float_dlopen8 != 0U) return TRAP_OAHD_MIXED_FLOAT_DLOPEN_INPROC;
    if (req->elf_segment_align_kb16 < 16U || (req->elf_segment_align_kb16 & 15U) != 0U) return TRAP_OAHD_PAGE_SIZE_16K_MISALIGNED;
    if ((req->available_slices_mask8 & req->host_isa_bit8) != 0U) {
        if (req->cpu_fpen0_trap_armed8 != 1U) return TRAP_OAHD_FPEN0_CONTEXT_BIT_UNSET;
        *out_kind = AFFY_KIND_S4_NATIVE_RING0;
        return 0;
    }
    if ((req->available_slices_mask8 & 0x07U) != 0U) {
        if (req->cached_aot_merkle32 == 0U) return TRAP_OAHD_RUNTIME_JIT_ON_EVERY_BOOT;
        if (req->cpu_fpen0_trap_armed8 != 1U) return TRAP_OAHD_FPEN0_CONTEXT_BIT_UNSET;
        *out_kind = AFFY_KIND_OAHD_AOT_RING0;
        return 0;
    }
    *out_kind = AFFY_KIND_OUT_OF_PROC_VVM;
    return 0;
}

int main(void) {
    uint8_t k1 = 0, k2 = 0, k3 = 0, kt = 0;
    m8_oahd_universal_exec_16b_t r1 = { 0x11223344U, 0U, 16U, 0x03U, 0x01U, 1U, 0U, 45U };
    m8_oahd_universal_exec_16b_t r2 = { 0xDEADBEEFU, 0xB7C5A5D6U, 16U, 0x02U, 0x01U, 1U, 0U, 180U };
    m8_oahd_universal_exec_16b_t r3 = { 0x55667788U, 0U, 16U, 0x08U, 0x01U, 0U, 0U, 220U };
    m8_oahd_universal_exec_16b_t t_dlopen = r1; t_dlopen.attempted_inproc_float_dlopen8 = 1U;
    m8_oahd_universal_exec_16b_t t_nocache = r2; t_nocache.cached_aot_merkle32 = 0U;
    m8_oahd_universal_exec_16b_t t_4k = r1; t_4k.elf_segment_align_kb16 = 4U;
    m8_oahd_universal_exec_16b_t t_fpen = r1; t_fpen.cpu_fpen0_trap_armed8 = 0U;

    if (resolve_launch(&r1, &k1) != 0 || k1 != AFFY_KIND_S4_NATIVE_RING0) return 1;
    if (resolve_launch(&r2, &k2) != 0 || k2 != AFFY_KIND_OAHD_AOT_RING0)  return 2;
    if (resolve_launch(&r3, &k3) != 0 || k3 != AFFY_KIND_OUT_OF_PROC_VVM) return 3;
    if (resolve_launch(&t_dlopen, &kt)  != -32925) return 4;
    if (resolve_launch(&t_nocache, &kt) != -32926) return 5;
    if (resolve_launch(&t_4k, &kt)      != -32927) return 6;
    if (resolve_launch(&t_fpen, &kt)    != -32928) return 7;

    printf("OAHD_COURT175_PASS native=%u aot_cache=%u vvm=%u traps=-32925,-32926,-32927,-32928 align_kb=16 float_opcodes=0\n",
           (unsigned)k1, (unsigned)k2, (unsigned)k3);
    return 0;
}
