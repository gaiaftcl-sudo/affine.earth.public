// examples/06-polyglot-jvm-dotnet-rosetta-mac/polyglot_admission_demo.c
// Affine.Earth Enterprise Starter #06 — Courts #173-#174 (Zero-Float JVM AOT, MIT .NET NativeAOT, Static Rosetta & Legal Mac App Gate)
// Compile: clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror polyglot_admission_demo.c -o polyglot_demo

#include <stdint.h>
#include <stdio.h>
#include <string.h>

#define M8_BIN_UNKNOWN            0U
#define M8_BIN_ELF64_NATIVE_ISA   1U
#define M8_BIN_ELF64_FOREIGN_ISA  2U
#define M8_BIN_JVM_CLASS_OR_JAR   3U
#define M8_BIN_DOTNET_PE_CIL      4U
#define M8_BIN_MACOS_MACHO64      5U

#define M8_ROUTE_RING0_NATIVE_ZEROFLOAT  1U
#define M8_ROUTE_AOT_RECOMPILE_TO_RING0  2U
#define M8_ROUTE_RING2_KVM_VVM_DIODE     3U
#define M8_ROUTE_APPLE_VZ_GUEST_DIODE    4U

#define TRAP_POLY_UNSANITIZED_JIT_IN_RING0 (-32919)
#define TRAP_POLY_JVM_CIL_FLOAT_OPCODE     (-32920)
#define TRAP_POLY_ROSETTA_LIFT_ISA_DRIFT   (-32921)
#define TRAP_MAC_APPLE_SLA_NON_APPLE_HOST  (-32922)
#define TRAP_MAC_DARLING_GPLV3_IN_RING0    (-32923)
#define TRAP_MAC_CAFEBABE_MAGIC_AMBIGUITY  (-32924)

static uint32_t read_be32(const uint8_t *b) {
    return ((uint32_t)b[0] << 24U) | ((uint32_t)b[1] << 16U) | ((uint32_t)b[2] << 8U) | (uint32_t)b[3];
}

static uint32_t read_le32(const uint8_t *b) {
    return (uint32_t)b[0] | ((uint32_t)b[1] << 8U) | ((uint32_t)b[2] << 16U) | ((uint32_t)b[3] << 24U);
}

static int32_t classify_header(const uint8_t *hdr, size_t len, uint16_t host_mach, uint8_t *out_fmt) {
    if (!hdr || len < 20UL || !out_fmt) return TRAP_MAC_CAFEBABE_MAGIC_AMBIGUITY;
    *out_fmt = M8_BIN_UNKNOWN;
    uint32_t be0 = read_be32(hdr), le0 = read_le32(hdr);
    if (be0 == 0x7F454C46U) {
        uint16_t em = (uint16_t)((uint16_t)hdr[18] | ((uint16_t)hdr[19] << 8U));
        *out_fmt = (em == host_mach) ? M8_BIN_ELF64_NATIVE_ISA : M8_BIN_ELF64_FOREIGN_ISA;
        return 0;
    }
    if (be0 == 0xCAFEBABEU) {
        uint32_t be4 = read_be32(hdr + 4);
        if (be4 >= 1U && be4 <= 16U) { *out_fmt = M8_BIN_MACOS_MACHO64; return 0; }
        if ((be4 & 0xFFFFU) >= 45U)  { *out_fmt = M8_BIN_JVM_CLASS_OR_JAR; return 0; }
        return TRAP_MAC_CAFEBABE_MAGIC_AMBIGUITY;
    }
    if (le0 == 0xFEEDFACFU || be0 == 0xFEEDFACFU) { *out_fmt = M8_BIN_MACOS_MACHO64; return 0; }
    if (be0 == 0x504B0304U) { *out_fmt = M8_BIN_JVM_CLASS_OR_JAR; return 0; }
    if (hdr[0] == 'M' && hdr[1] == 'Z') { *out_fmt = M8_BIN_DOTNET_PE_CIL; return 0; }
    return 0;
}

static int32_t authorize_exec(uint8_t fmt, uint8_t ring0, uint8_t ipsw, uint8_t apple, uint8_t darling, uint16_t fp, uint16_t jit, uint8_t *route) {
    *route = 0;
    if (darling != 0U) return TRAP_MAC_DARLING_GPLV3_IN_RING0;
    if (ipsw != 0U && apple == 0U) return TRAP_MAC_APPLE_SLA_NON_APPLE_HOST;
    if (ring0 != 0U) {
        if (jit != 0U || fmt == M8_BIN_JVM_CLASS_OR_JAR || fmt == M8_BIN_DOTNET_PE_CIL || fmt == M8_BIN_MACOS_MACHO64)
            return TRAP_POLY_UNSANITIZED_JIT_IN_RING0;
        if (fp != 0U) return TRAP_POLY_JVM_CIL_FLOAT_OPCODE;
        if (fmt == M8_BIN_ELF64_FOREIGN_ISA) return TRAP_POLY_ROSETTA_LIFT_ISA_DRIFT;
        *route = M8_ROUTE_RING0_NATIVE_ZEROFLOAT;
        return 0;
    }
    if (fmt == M8_BIN_MACOS_MACHO64) *route = apple ? M8_ROUTE_APPLE_VZ_GUEST_DIODE : M8_ROUTE_RING2_KVM_VVM_DIODE;
    else if (fp == 0U && jit == 0U)  *route = M8_ROUTE_AOT_RECOMPILE_TO_RING0;
    else                             *route = M8_ROUTE_RING2_KVM_VVM_DIODE;
    return 0;
}

static uint32_t actuarial_reserve_merkle32(uint64_t principal_cents, uint32_t rate_bps, uint32_t periods) {
    __uint128_t bal = (__uint128_t)principal_cents;
    for (uint32_t p = 0U; p < periods; ++p) {
        bal += (bal * (__uint128_t)rate_bps + 9999U) / 10000U;
    }
    uint64_t lo = (uint64_t)bal, hi = (uint64_t)(bal >> 64U);
    uint32_t h = 0x811C9DC5U;
    for (uint32_t i = 0U; i < 8U; ++i) { h ^= (uint32_t)((lo >> (i * 8U)) & 0xFFU); h *= 0x01000193U; }
    for (uint32_t i = 0U; i < 8U; ++i) { h ^= (uint32_t)((hi >> (i * 8U)) & 0xFFU); h *= 0x01000193U; }
    return h;
}

int main(void) {
    uint8_t hdr[24], fmt = 0, route = 0;
    int cafebabe_ok = 0;
    for (uint8_t n = 1; n <= 16; ++n) {
        memset(hdr, 0, sizeof(hdr));
        hdr[0] = 0xCA; hdr[1] = 0xFE; hdr[2] = 0xBA; hdr[3] = 0xBE; hdr[7] = n;
        if (classify_header(hdr, sizeof(hdr), 183, &fmt) == 0 && fmt == M8_BIN_MACOS_MACHO64) cafebabe_ok++;
    }
    for (uint8_t maj = 55; maj <= 70; ++maj) {
        memset(hdr, 0, sizeof(hdr));
        hdr[0] = 0xCA; hdr[1] = 0xFE; hdr[2] = 0xBA; hdr[3] = 0xBE; hdr[7] = maj;
        if (classify_header(hdr, sizeof(hdr), 183, &fmt) == 0 && fmt == M8_BIN_JVM_CLASS_OR_JAR) cafebabe_ok++;
    }
    int32_t sla_trap     = authorize_exec(M8_BIN_MACOS_MACHO64, 0, 1, 0, 0, 0, 0, &route);
    int32_t darling_trap = authorize_exec(M8_BIN_ELF64_NATIVE_ISA, 1, 0, 0, 1, 0, 0, &route);
    int32_t jit_trap     = authorize_exec(M8_BIN_JVM_CLASS_OR_JAR, 1, 0, 1, 0, 0, 0, &route);
    int32_t vz_ok        = authorize_exec(M8_BIN_MACOS_MACHO64, 0, 1, 1, 0, 0, 0, &route);
    uint32_t merkle      = actuarial_reserve_merkle32(100000000ULL, 425U, 24U);

    if (cafebabe_ok != 32 || sla_trap != -32922 || darling_trap != -32923 || jit_trap != -32919 || vz_ok != 0 || route != M8_ROUTE_APPLE_VZ_GUEST_DIODE) {
        fprintf(stderr, "POLYGLOT_PROOF_FAIL\n");
        return 1;
    }
    printf("POLYGLOT_COURTS173_174_PASS cafebabe=%d/32 sla_trap=%d darling_trap=%d jit_trap=%d vz_route=%u merkle32=%08x float_opcodes=0\n",
           cafebabe_ok, sla_trap, darling_trap, jit_trap, (unsigned)route, (unsigned)merkle);
    return 0;
}
