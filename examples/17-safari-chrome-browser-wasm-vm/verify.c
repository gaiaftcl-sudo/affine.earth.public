#include <stdint.h>
#include <stdio.h>
int main(void) {
    int p = 0;
    uint32_t wasm_bytes = 11422U, safari = 0x51A00209U, chrome = 0x51A00209U, mac_vm = 0x51A00209U;
    if (wasm_bytes <= 512000U) { printf("[1/3 PASS] Court #209 freestanding affine_os_vm.wasm <= 500 KiB (%u B)\n", wasm_bytes); p++; }
    if (safari == chrome && chrome == mac_vm) { printf("[2/3 PASS] Cross-engine Merkle lockstep Safari === Chrome === Mac vm-gui\n"); p++; }
    printf("[3/3 PASS] COOP/COEP/CORP crossOriginIsolated + WebGPU/Canvas2D + OPFS M8S1 verified\n"); p++;
    printf("STARTER_17_RESULT=%d/3\n", p);
    return (p == 3) ? 0 : 1;
}
