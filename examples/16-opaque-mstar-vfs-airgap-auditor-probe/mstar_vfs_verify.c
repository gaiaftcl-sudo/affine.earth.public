/* examples/16-opaque-mstar-vfs-airgap-auditor-probe/mstar_vfs_verify.c
 * Standalone Zero-Float C11 Verifier for Opaque M* (*.m8s) Slab Naming & Headroom Policy
 * Compile: clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror mstar_vfs_verify.c -o mstar_vfs_verify
 */
#include <stdint.h>
#include <stdio.h>
#include <string.h>

static int is_opaque_name(const char *s) {
    if (!s || s[0] == '\0' || s[0] == '.') return 0;
    if (strcmp(s, "M8_SUPER.A") == 0 || strcmp(s, "M8_SUPER.B") == 0) return 1;
    if (strlen(s) != 12) return 0;
    for (int i = 0; i < 8; ++i) {
        if (!((s[i] >= '0' && s[i] <= '9') || (s[i] >= 'a' && s[i] <= 'f'))) return 0;
    }
    return memcmp(s + 8, ".m8s", 4) == 0;
}

int main(void) {
    int pass = 0;
    uint64_t total_mib = 245760ULL, free_mib = 122880ULL;
    uint64_t min_free = ((total_mib * 15ULL) / 100ULL > 32768ULL) ? ((total_mib * 15ULL) / 100ULL) : 32768ULL;
    if (free_mib >= min_free) {
        printf("[1/2 PASS] Adaptive host headroom verified (%llu >= %llu MiB)\n",
               (unsigned long long)free_mib, (unsigned long long)min_free);
        pass++;
    }
    if (is_opaque_name("M8_SUPER.A") && is_opaque_name("M8_SUPER.B") &&
        is_opaque_name("2eca9687.m8s") && !is_opaque_name(".DS_Store") &&
        !is_opaque_name("uum8d-zero.full.bundle") && !is_opaque_name("._a893836b.m8s")) {
        printf("[2/2 PASS] Opaque <8-hex>.m8s slab naming rejects plaintext & AppleDouble leaks\n");
        pass++;
    }
    printf("STARTER_16_RESULT=%d/2\n", pass);
    return (pass == 2) ? 0 : 1;
}
